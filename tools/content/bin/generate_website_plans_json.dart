import 'dart:convert';

import 'package:collection/collection.dart';
import 'package:lux/i18n.dart';
import 'package:lux_content_tools/repository_paths.dart';

// The included plans with a page on the website, by their ID in the app.
final planIds = appAssetDirectory(
  'bible_plans',
  app: .bible,
).listSync().map((file) => file.uri.pathSegments.last.replaceAll('.json', '')).whereNot(replacedPlanIds.contains);

// BiblePlanType.isReplaced in the app, which this script can't import without Flutter.
final replacedPlanIds = {
  'equipping_godly_women_through_the_bible',
  'esv_through_the_bible',
  'esv_every_day_in_word',
  'esv_literary_study_bible',
  'heartlight_nt_psalms_proverbs',
  'esv_gospels_and_epistles',
  'esv_pentateuch_and_history_of_israel',
  'esv_chronicles_and_prophets',
  'esv_psalms_and_wisdom_literature',
};

// BiblePlanColor in the app, which picks a plan's color from its name in the same way.
final planColors = ['red', 'orange', 'yellow', 'green', 'blue', 'violet'];

// Lux made its own plans, and the other publishers' terms allow sharing the whole schedule. The rest only get their first week.
final fullSchedulePlanIds = {
  'advent',
  'five_day_bible_reading',
  'mcheyne',
  'navigators_5x5x5_nt',
  'cover_to_cover',
  'old_and_new_testament_in_a_year',
  'whole_bible_in_four_parts',
  'new_testament_with_psalms_and_proverbs',
  'old_testament_in_a_year',
  'new_testament_in_90_days',
  'gospels_in_30_days',
  'psalms_in_30_days',
  'proverbs_in_31_days',
  'new_testament_in_a_year',
};

void main() => planIds.forEach((planId) {
  final plan =
      jsonDecode(appAssetFile('bible_plans/$planId.json', app: .bible).readAsStringSync()) as Map<String, dynamic>;
  final days = (plan['days'] as List).map((day) => {'passages': day['passages']});
  (websiteFile('data/plans/$planId.json')..createSync(recursive: true)).writeAsStringSync(
    jsonEncode({
      'color': plan['color'] ?? planColors[(plan['name'] as String).codeUnits.sum % planColors.length],
      'dailyReading': t.planDailyReading[planId],
      'coverage': t.planCoverage[planId],
      'omissions': ?t.planOmissions[planId],
      'days': (fullSchedulePlanIds.contains(planId) ? days : days.take(7)).toList(),
    }),
  );
});
