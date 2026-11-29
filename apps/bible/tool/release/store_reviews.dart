import 'dart:convert';
import 'dart:io';

import 'package:collection/collection.dart';
import 'package:lux/lux_core.dart';

import 'release_utils.dart';
import 'store_stats.dart';

/// Prints every App Store and Google Play review as JSON.
///
/// Usage:
///   dart run tool/release/store_reviews.dart
///
/// Uses the same credentials as store_stats.dart. Google Play reviews come from the monthly CSVs that Play Console
/// exports to PLAY_REPORTS_BUCKET, which have no reviewer names.
Future<void> main() async {
  final env = loadReleaseEnv();
  final (appStore, googlePlay) = await (getAppStoreReviews(env), getPlayReviews(env)).wait;
  stdout.write(jsonEncode({'appStore': appStore, 'googlePlay': googlePlay}));
}

const appStoreReviewFields = ['rating', 'title', 'body', 'reviewerNickname', 'createdDate', 'territory'];

Future<List<Map<String, dynamic>>> getAppStoreReviews(Map<String, String> env) => useAppStoreConnect(
  env,
  (api, appId) async => (await api.getAll(
    '/v1/apps/$appId/customerReviews?sort=-createdDate&limit=200',
  )).map((review) => (review['attributes'] as Map<String, dynamic>).pick(appStoreReviewFields)).toList(),
);

const playReviewColumns = {
  'date': 'review submit date and time',
  'rating': 'star rating',
  'language': 'reviewer language',
  'title': 'review title',
  'text': 'review text',
  'reply': 'developer reply text',
  'link': 'review link',
};

Future<List<Map<String, String>>> getPlayReviews(Map<String, String> env) =>
    usePlayStorage(env, (storage, bucket) async {
      final prefix = 'reviews/reviews_${env.require('ANDROID_PACKAGE_NAME')}_';
      final objects = await storage.objects.list(bucket, prefix: prefix);
      final paths = (objects.items ?? []).map((object) => object.name!).sorted().reversed;
      final tables = await Future.wait(paths.map((path) => downloadPlayReport(storage, bucket, path)));
      return tables
          .mapIndexed(
            (index, rows) => requireColumns(rows, playReviewColumns.values.toList(), report: paths.elementAt(index)),
          )
          .flattened
          .map((row) => playReviewColumns.map((key, column) => MapEntry(key, row[column]!)))
          .sortedByDescending((review) => review['date']!)
          .toList();
    });

extension on Map<String, dynamic> {
  Map<String, dynamic> pick(List<String> keys) => Map.fromEntries(keys.map((key) => MapEntry(key, this[key])));
}
