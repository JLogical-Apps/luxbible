import 'package:collection/collection.dart';
import 'package:lux/lux_core.dart';
import 'package:xml/xml.dart';

Book parseOsisBook(String rawXml, {bool verseParagraphs = false, bool redLetters = false}) {
  final bookElement = XmlDocument.parse(rawXml).rootElement.findElements('div').first;

  bool isParagraphMarker(XmlElement element) => element.localName == 'milestone'
      ? (element.getAttribute('type')?.contains('x-p') ?? false) || element.getAttribute('marker') == '¶'
      : element.localName == 'div' && element.getAttribute('type') == 'x-p';

  // Surface text runs: `<w>`/`<seg>` content and the whitespace between, with
  // `<note>`, `<title>`, and other markup stripped. `<q who="Jesus">` marks red letters.
  Iterable<(String, bool)> textRuns(XmlNode node, {bool isRed = false}) => node.children.expand(
    (child) => switch (child) {
      XmlText(:final value) => [(value, isRed)],
      XmlElement(:final localName) when const {'note', 'title', 'milestone'}.has(localName) => [],
      XmlElement() when child.getAttribute('type') == 'x-variant' && child.getAttribute('subType') == 'x-2' => [],
      XmlElement() => textRuns(child, isRed: isRed || (child.localName == 'q' && child.getAttribute('who') == 'Jesus')),
      _ => [],
    },
  );

  // Whitespace collapses across run boundaries, so a space between runs is kept once.
  List<Word> verseWords(XmlElement verseElement) {
    var hasTrailingSpace = true;
    final words = textRuns(verseElement)
        .splitBetween((a, b) => a.$2 != b.$2)
        .map((runs) => (runs.map((run) => run.$1).join().replaceAll(RegExp(r'\s+'), ' '), runs.first.$2))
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
