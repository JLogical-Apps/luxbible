import 'package:lux/lux_core.dart';
import 'package:lux_content_tools/repository_paths.dart';
import 'package:lux_content_tools/src/parsers/usx_parser.dart';
import 'package:lux_content_tools/src/section_headings.dart';

void main() => writeBibleBooks(
  translation: 'ylt',
  app: .bible,
  books: BookType.values.map(
    (type) =>
        parseUsxBook(
          type,
          sourceFile('bibles/ylt/${type.usxCode()}.usx').readAsStringSync(),
          includeInterlinear: false,
        ).withSectionHeadingsFrom(
          parseUsxBook(
            type,
            sourceFile('bibles/bsb/${type.usxCode()}.usx').readAsStringSync(),
            includeInterlinear: false,
          ),
        ),
  ),
);
