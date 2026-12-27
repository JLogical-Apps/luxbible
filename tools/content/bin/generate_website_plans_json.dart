import 'dart:convert';

import 'package:collection/collection.dart';
import 'package:lux/i18n.dart';
import 'package:lux_content_tools/repository_paths.dart';

// The included plans with a page on the website, by their ID in the app.
final planIds = appAssetDirectory(
  'bible_plans',
  app: .bible,
).listSync().map((file) => file.uri.pathSegments.last.replaceAll('.json', '')).where((planId) => planId != 'advent');

// BiblePlanColor in the app, which picks a plan's color from its name in the same way.
final planColors = ['red', 'orange', 'yellow', 'green', 'blue', 'violet'];

// Only these publishers' terms allow sharing the whole schedule. The others only get their first week.
final fullSchedulePlanIds = {'five_day_bible_reading', 'mcheyne', 'navigators_5x5x5_nt'};

// The app's plans read a one-chapter book like "Jude 1" as only its first verse.
final oneChapterBookFirstVerse = RegExp(r'^(Obad|Phlm|2John|3John|Jude)\.1\.1$');

void main() => planIds.forEach((planId) {
  final plan =
      jsonDecode(appAssetFile('bible_plans/$planId.json', app: .bible).readAsStringSync()) as Map<String, dynamic>;
  final days = (plan['days'] as List).map(
    (day) => {
      'passages': (day['passages'] as List)
          .cast<String>()
          .map((passage) => passage.replaceFirstMapped(oneChapterBookFirstVerse, (match) => '${match[1]}.1'))
          .toList(),
    },
  );
  (websiteFile('data/plans/$planId.json')..createSync(recursive: true)).writeAsStringSync(
    jsonEncode({
      'color': plan['color'] ?? planColors[(plan['name'] as String).codeUnits.sum % planColors.length],
      'about': t.planAbout[planId]!.replaceAll("'", '’'),
      'days': (fullSchedulePlanIds.contains(planId) ? days : days.take(7)).toList(),
    }),
  );
});
