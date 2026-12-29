import 'dart:convert';

import 'package:bible/functions/bible_plan_generator.dart';
import 'package:bible/models/bible_plan.dart';
import 'package:collection/collection.dart';
import 'package:lux/lux_core.dart';
import 'package:lux_content_tools/repository_paths.dart';

// The verses where a chapter's later readings start. BiblePlanGenerator doesn't know where a poem turns, so splitting
// these books by length would cut through sentences.
final psalmSplits = {
  18: [25],
  22: [22],
  37: [21],
  68: [19],
  69: [19],
  78: [40],
  89: [38],
  104: [24],
  105: [23],
  106: [24],
  107: [23],
  109: [21],
  119: Range.generate(1, 21).map((section) => section * 8 + 1).toList(),
};
final proverbsSplits = {
  1: [8, 20],
  2: [12],
  3: [13, 27],
  4: [10, 20],
  5: [15],
  6: [12, 20],
  7: [6],
  8: [12, 22],
  9: [13],
  10: [9, 17, 25],
  11: [12, 22],
  12: [11, 20],
  13: [10, 18],
  14: [10, 19, 28],
  15: [12, 23],
  16: [10, 21],
  17: [11, 20],
  18: [10, 17],
  19: [11, 21],
  20: [11, 21],
  21: [12, 23],
  22: [10, 17],
  23: [10, 19, 29],
  24: [13, 23],
  25: [11, 21],
  26: [13, 20],
  27: [11, 23],
  28: [10, 19],
  29: [10, 18],
  30: [10, 18],
  31: [10],
};

final gospelsAndActs = <BookType>{.matthew, .mark, .luke, .john, .acts};
final oldTestament = BookType.values.where((book) => book.testament == .oldTestament).toSet();
final newTestament = BookType.values.where((book) => book.testament == .newTestament).toSet();

void main() {
  final bible = Bible(
    translation: .bsb,
    books: BookType.values
        .map(
          (book) => Book.fromJson({
            ...jsonDecode(appAssetFile('translations/bsb/${book.usxCode()}.json', app: .bible).readAsStringSync()),
            'b': book.name,
          }),
        )
        .toList(),
  );

  List<List<ChapterPassage>> getReadings(Set<BookType> books, {required int days}) => BiblePlanGenerator()
      .generate(bible: bible, selectedBooks: books, duration: days)
      .map((day) => day.passages)
      .toList();

  final newTestamentReadings = getReadings(newTestament, days: 365);
  final psalms = getSplitReadings(.psalms, splits: psalmSplits);
  final proverbs = getSplitReadings(.proverbs, splits: proverbsSplits);

  final plans = {
    BiblePlanType.cover_to_cover: (
      'Cover to Cover',
      BiblePlanColor.blue,
      getReadings(BookType.values.toSet(), days: 365),
    ),
    BiblePlanType.old_and_new_testament_in_a_year: (
      'Old and New Testament in a Year',
      BiblePlanColor.orange,
      combine([getReadings(oldTestament, days: 365), newTestamentReadings]),
    ),
    BiblePlanType.whole_bible_in_four_parts: (
      'Whole Bible in Four Parts',
      BiblePlanColor.violet,
      combine([
        getReadings(oldTestament.difference({BookType.psalms}), days: 365),
        spread([...psalms, ...psalms], days: 365),
        getReadings(gospelsAndActs, days: 365),
        getReadings(newTestament.difference(gospelsAndActs), days: 365),
      ]),
    ),
    BiblePlanType.new_testament_with_psalms_and_proverbs: (
      'New Testament with Psalms and Proverbs',
      BiblePlanColor.green,
      combine([
        newTestamentReadings,
        // 183 psalm readings and 182 from Proverbs alternate through the year.
        psalms
            .expandIndexed(
              (index, psalm) => [
                psalm,
                ?[...proverbs, ...proverbs].elementAtOrNull(index),
              ],
            )
            .toList(),
      ]),
    ),
    BiblePlanType.new_testament_in_a_year: ('New Testament in a Year', BiblePlanColor.violet, newTestamentReadings),
    BiblePlanType.old_testament_in_a_year: (
      'Old Testament in a Year',
      BiblePlanColor.orange,
      getReadings(oldTestament, days: 365),
    ),
    BiblePlanType.new_testament_in_90_days: (
      'New Testament in 90 Days',
      BiblePlanColor.red,
      getReadings(newTestament, days: 90),
    ),
    BiblePlanType.gospels_in_30_days: (
      'Gospels in 30 Days',
      BiblePlanColor.yellow,
      getReadings(gospelsAndActs.difference({BookType.acts}), days: 30),
    ),
    BiblePlanType.psalms_in_30_days: ('Psalms in 30 Days', BiblePlanColor.blue, spreadByLength(psalms, days: 30)),
    BiblePlanType.proverbs_in_31_days: (
      'Proverbs in 31 Days',
      BiblePlanColor.green,
      getSplitReadings(.proverbs, splits: {}),
    ),
  };

  plans.forEach((type, entry) {
    final (name, color, days) = entry;
    final plan = BiblePlan(
      name: name,
      colorOverride: color,
      days: days.map((passages) => BiblePlanDay(passages: passages)).toList(),
    );
    if (plan.validationError case final error?) throw StateError('${type.name} is invalid: $error');

    appAssetFile('bible_plans/${type.name}.json', app: .bible).writeAsStringSync(jsonEncode(plan.toJson()));
    print('${type.name}: ${plan.dayCount} days');
  });
}

List<List<ChapterPassage>> getSplitReadings(BookType book, {required Map<int, List<int>> splits}) =>
    Range.generate(1, book.bookInfo.numChapters).expand((chapterNum) {
      final chapter = ChapterReference(book: book, chapterNum: chapterNum);
      final starts = [1, ...?splits[chapterNum]];
      return starts.mapIndexed(
        (index, start) => VerseSelection.fromReferences(
          chapter.references
              .skip(start - 1)
              .take((starts.elementAtOrNull(index + 1) ?? chapter.numVerses + 1) - start)
              .toList(),
        ).splitByChapter(),
      );
    }).toList();

List<List<ChapterPassage>> combine(List<List<List<ChapterPassage>>> sections) =>
    IterableZip(sections).map((readings) => readings.flattened.toList()).toList();

List<List<ChapterPassage>> spread(List<List<ChapterPassage>> readings, {required int days}) => List.generate(
  days,
  (day) => readings.sublist(day * readings.length ~/ days, (day + 1) * readings.length ~/ days).flattened.toList(),
);

// Puts each reading on the day its middle verse falls on, and rejoins split chapters that land on the same day.
List<List<ChapterPassage>> spreadByLength(List<List<ChapterPassage>> readings, {required int days}) {
  final references = readings.flattened.expand((passage) => passage.references).toList();
  var start = 0;
  final readingsByDay = readings.groupListsBy((reading) {
    final length = reading.expand((passage) => passage.references).length;
    final day = (start + length / 2) * days ~/ references.length;
    start += length;
    return day;
  });
  return readingsByDay.values
      .map(
        (readings) => VerseSelection.fromReferences(
          readings.flattened.expand((passage) => passage.references).toList(),
        ).splitByChapter(),
      )
      .toList();
}
