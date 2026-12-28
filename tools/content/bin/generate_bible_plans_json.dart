import 'dart:convert';

import 'package:bible/models/bible_plan.dart';
import 'package:collection/collection.dart';
import 'package:lux/lux_core.dart';
import 'package:lux_content_tools/repository_paths.dart';

// Published readings that skip a passage through an apparent typo, by the number of the day they're on.
final corrections = {
  BiblePlanType.one_year_chronological: {
    160: {'2Chronicles 14:9-15': '2Chronicles 14:9-15:19'},
  },
  BiblePlanType.heartlight_ot_and_nt: {
    262: {'Ephesians 5:17-23': 'Ephesians 5:17-33'},
    351: {'Psalm 90': 'Psalm 91'},
  },
};

void main() {
  for (final type in BiblePlanType.values.whereNot((type) => type.isCuratedByLux)) {
    final raw = jsonDecode(sourceFile('reading_plans/${type.name}.json').readAsStringSync()) as Map<String, dynamic>;
    appAssetFile('bible_plans/${type.name}.json', app: .bible).writeAsStringSync(
      jsonEncode(
        BiblePlan(
          name: type == .esv_literary_study_bible ? 'Literary Study' : (raw['name'] as String).trim(),
          days: (raw['data2'] as List).mapIndexed((dayIndex, day) {
            final selections = (day as List)
                .cast<String>()
                .map((passage) => corrections[type]?[dayIndex + 1]?[passage] ?? passage)
                .map(
                  (passage) => VerseSelection.parse(
                    passage,
                    bookToName: {
                      .psalms: 'Psalms',
                      .songOfSolomon: 'Song of Songs',
                      .thessalonians1: '1 Thes',
                      .thessalonians2: '2 Thes',
                      .john1: '1 Joh',
                      .john2: '2 Joh',
                      .john3: '3 Joh',
                      .jude: 'Jud',
                    },
                  ),
                )
                .map(
                  // Plans write a whole one-chapter book as "Jude 1", which parses as its first verse.
                  (selection) => switch (selection.references) {
                    [final verse] when verse.book.isSingleChapter && verse.verseNum == 1 =>
                      verse.toChapterReference().toVerseSelection(),
                    _ => selection,
                  },
                )
                .toList();
            return BiblePlanDay(
              // The publisher asks for its readings to stay in the printed order.
              passages: type == .five_day_bible_reading
                  ? selections.expand((selection) => selection.splitByChapter()).toList()
                  : VerseSelection.fromReferences(
                      selections.expand((selection) => selection.references).toList(),
                    ).splitByChapter(),
            );
          }).toList(),
        ).toJson(),
      ),
    );
  }
}
