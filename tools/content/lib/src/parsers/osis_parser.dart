import 'dart:math';

import 'package:collection/collection.dart';
import 'package:lux/lux_core.dart';
import 'package:utils_core/utils_core.dart';
import 'package:xml/xml.dart';

Book parseOsisBook(String rawXml, {bool verseParagraphs = false, bool redLetters = false, bool footnotes = false}) {
  final bookElement = XmlDocument.parse(rawXml).rootElement.findElements('div').first;

  bool isParagraphMarker(XmlElement element) => element.localName == 'milestone'
      ? (element.getAttribute('type')?.contains('x-p') ?? false) || element.getAttribute('marker') == '¶'
      : element.localName == 'div' && element.getAttribute('type') == 'x-p';

  // Surface text runs: `<w>`/`<seg>` content and the whitespace between, with `<title>` and other
  // markup stripped. `<q who="Jesus">` and `<q who="God">` mark red letters.
  Iterable<({String text, bool isRed, XmlElement? note})> textRuns(XmlNode node, {bool isRed = false}) =>
      node.children.expand(
        (child) => switch (child) {
          XmlText(:final value) => [(text: value, isRed: isRed, note: null)],
          XmlElement(localName: 'note') => [(text: '', isRed: isRed, note: child)],
          XmlElement(:final localName) when const {'title', 'milestone'}.has(localName) => [],
          XmlElement() when child.getAttribute('type') == 'x-variant' && child.getAttribute('subType') == 'x-2' => [],
          XmlElement() => textRuns(
            child,
            isRed: switch ((child.localName, child.getAttribute('who'))) {
              ('q', 'Jesus' || 'God') => true,
              _ => isRed,
            },
          ),
          _ => [],
        },
      );

  String collapseWhitespace(String text) => text.replaceAll(RegExp(r'\s+'), ' ');

  // Whitespace collapses across run boundaries, so a space between runs is kept once.
  List<Word> verseWords(XmlElement verseElement) {
    var hasTrailingSpace = true;
    final words = textRuns(verseElement)
        .splitBetween((a, b) => a.isRed != b.isRed)
        .map((runs) => (collapseWhitespace(runs.map((run) => run.text).join()), runs.first.isRed))
        .fold(<Word>[], (words, run) {
          final text = hasTrailingSpace ? run.$1.trimLeft() : run.$1;
          if (text.isNotEmpty) hasTrailingSpace = text.endsWith(' ');
          return text.isEmpty ? words : [...words, Word(text: text, redLetters: run.$2)];
        });
    return words
        .mapIndexed((index, word) => index == words.length - 1 ? word.copyWith(text: word.text!.trimRight()) : word)
        .where((word) => word.text!.isNotEmpty)
        .toList();
  }

  String verseText(XmlElement verseElement) => verseWords(verseElement).map((word) => word.text).join();

  List<Footnote> verseFootnotes(XmlElement verseElement) {
    final runs = textRuns(verseElement).toList();
    final textLength = verseText(verseElement).length;
    return runs
        .mapIndexed(
          (index, run) => switch (run.note) {
            final note? => Footnote(
              offset: min(
                collapseWhitespace(runs.take(index).map((run) => run.text).join()).trimLeft().length,
                textLength,
              ),
              text: Markdown.fromPlainText(note.innerText),
            ),
            null => null,
          },
        )
        .nonNulls
        .toList();
  }

  return Book(
    bookType: BookType.fromOsisId(bookElement.getAttribute('osisID')!),
    chapters: bookElement
        .findElements('verse')
        .groupListsBy((verse) => int.parse(verse.getAttribute('osisID')!.split('.')[1]))
        .values
        .map((verseElements) {
          var current = <Verse>[];
          return Chapter(
            paragraphs: verseElements.fold(<Paragraph>[], (paragraphs, verseElement) {
              void flush() {
                if (current.isNotEmpty) {
                  paragraphs.add(VersesParagraph(type: .p, verses: current));
                  current = [];
                }
              }

              // A section heading or paragraph marker starts a new block.
              for (final title in verseElement.descendants.whereType<XmlElement>().where(
                (e) => e.localName == 'title' && e.getAttribute('type') != null,
              )) {
                flush();
                paragraphs.add(SectionParagraph(type: .s1, text: title.innerText.trim()));
              }
              if (verseElement.descendants.whereType<XmlElement>().any(isParagraphMarker)) flush();

              final text = verseText(verseElement);
              if (text.isNotEmpty) {
                final id = verseElement.getAttribute('osisID')!.split('.');
                final origin = verseElement.getAttribute('origin');
                current.add(
                  Verse(
                    verseNum: int.parse(id[2]),
                    words: redLetters ? verseWords(verseElement) : [Word(text: text)],
                    originalVerse: origin == null ? null : Reference.fromOsisId(origin),
                    footnotes: footnotes ? verseFootnotes(verseElement).nullIfEmpty?.toList() : null,
                  ),
                );
                if (verseParagraphs) flush();
              }
              if (verseElement == verseElements.last) flush();

              return paragraphs;
            }),
          );
        })
        .toList(),
  );
}
