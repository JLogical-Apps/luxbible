#!/usr/bin/env python3
"""Converts Louis Segond 1910 (LSG) and Young's Literal Translation (YLT) from
eBible.org's USFM into per-book USX in content/sources/bibles/{lsg,ylt}/.

LSG numbers Psalm titles as verses and follows the Hebrew chapter breaks in a
few books. SEGMENTS maps those to Lux's KJV slots, and each moved verse keeps
its LSG reference in an `origin` attribute. Where one LSG verse covers two KJV
verses, SPLITS names the words the second one starts with. Psalm titles become
`d` paragraphs, as in the other Bibles with native formatting.

Book introductions, cross-references, and Strong's tags are left out. The tags
are machine-assigned and often sit on the wrong verse. CORRECTIONS lists the
typos fixed, found by comparing with Wikisource's transcription of the 1910 scan.

YLT is already KJV-numbered. Its source has no paragraphs, so every verse gets
its own.

Setup:
  cd content/sources/sword
  for id in fraLSG engylt; do
    curl -O https://ebible.org/Scriptures/${id}_usfm.zip && unzip ${id}_usfm.zip -d ${id}_usfm
  done

Run from the repository root:
  python3 tools/content/python/ebible/prepare_lsg_ylt.py
"""
import json
import re
from pathlib import Path
from xml.sax.saxutils import escape

ROOT = Path(__file__).resolve().parents[4]
SOURCES = ROOT / 'content' / 'sources'
KJV_ASSETS = ROOT / 'apps' / 'bible' / 'assets' / 'translations' / 'kjv'

BOOKS = {
    'GEN': 'Gen', 'EXO': 'Exod', 'LEV': 'Lev', 'NUM': 'Num', 'DEU': 'Deut', 'JOS': 'Josh', 'JDG': 'Judg', 'RUT': 'Ruth',
    '1SA': '1Sam', '2SA': '2Sam', '1KI': '1Kgs', '2KI': '2Kgs', '1CH': '1Chr', '2CH': '2Chr', 'EZR': 'Ezra',
    'NEH': 'Neh', 'EST': 'Esth', 'JOB': 'Job', 'PSA': 'Ps', 'PRO': 'Prov', 'ECC': 'Eccl', 'SNG': 'Song', 'ISA': 'Isa',
    'JER': 'Jer', 'LAM': 'Lam', 'EZK': 'Ezek', 'DAN': 'Dan', 'HOS': 'Hos', 'JOL': 'Joel', 'AMO': 'Amos', 'OBA': 'Obad',
    'JON': 'Jonah', 'MIC': 'Mic', 'NAM': 'Nah', 'HAB': 'Hab', 'ZEP': 'Zeph', 'HAG': 'Hag', 'ZEC': 'Zech', 'MAL': 'Mal',
    'MAT': 'Matt', 'MRK': 'Mark', 'LUK': 'Luke', 'JHN': 'John', 'ACT': 'Acts', 'ROM': 'Rom', '1CO': '1Cor',
    '2CO': '2Cor', 'GAL': 'Gal', 'EPH': 'Eph', 'PHP': 'Phil', 'COL': 'Col', '1TH': '1Thess', '2TH': '2Thess',
    '1TI': '1Tim', '2TI': '2Tim', 'TIT': 'Titus', 'PHM': 'Phlm', 'HEB': 'Heb', 'JAS': 'Jas', '1PE': '1Pet',
    '2PE': '2Pet', '1JN': '1John', '2JN': '2John', '3JN': '3John', 'JUD': 'Jude', 'REV': 'Rev',
}

# ((lsg_chapter, first_verse, last_verse), (kjv_chapter, first_kjv_verse))
SEGMENTS = {
    'EXO': [((7, 26, 29), (8, 1)), ((8, 1, 28), (8, 5))],
    'LEV': [((5, 20, 26), (6, 1)), ((6, 1, 23), (6, 8))],
    'NUM': [((30, 1, 1), (29, 40)), ((30, 2, 17), (30, 1))],
    '1SA': [((20, 43, 43), (20, 42)), ((24, 1, 1), (23, 29)), ((24, 2, 23), (24, 1))],
    '1KI': [((22, 44, 54), (22, 43))],
    '2CH': [((13, 23, 23), (14, 1)), ((14, 1, 14), (14, 2))],
    'JOB': [((39, 1, 3), (38, 39)), ((39, 4, 33), (39, 1)), ((39, 34, 38), (40, 1)), ((40, 1, 19), (40, 6)),
            ((40, 20, 28), (41, 1)), ((41, 1, 25), (41, 10))],
    'ECC': [((4, 17, 17), (5, 1)), ((5, 1, 19), (5, 2)), ((12, 1, 2), (11, 9)), ((12, 3, 16), (12, 1))],
    'SNG': [((7, 1, 1), (6, 13)), ((7, 2, 14), (7, 1))],
    'ISA': [((8, 23, 23), (9, 1)), ((9, 1, 20), (9, 2)), ((64, 1, 11), (64, 2))],
    'EZK': [((21, 1, 5), (20, 45)), ((21, 6, 37), (21, 1))],
    'HOS': [((2, 1, 2), (1, 10)), ((2, 3, 25), (2, 1)), ((12, 1, 1), (11, 12)), ((12, 2, 15), (12, 1))],
    'JON': [((2, 1, 1), (1, 17)), ((2, 2, 11), (2, 1))],
    'MIC': [((4, 14, 14), (5, 1)), ((5, 1, 14), (5, 2))],
    'NAM': [((2, 1, 1), (1, 15)), ((2, 2, 14), (2, 1))],
    'MRK': [((9, 44, 44), (9, 43)), ((9, 46, 46), (9, 45)), ((9, 51, 51), (9, 50)), ((10, 53, 53), (10, 52))],
    '2CO': [((13, 13, 13), (13, 14))],
    '3JN': [((1, 15, 15), (1, 14))],
    'REV': [((12, 18, 18), (13, 1))],
}
SPLITS = {
    ('JOB', 34, 36): ('Car il ajoute', (34, 37)),
    ('PSA', 13, 6): ('Je chante à l’Éternel', (13, 6)),
    ('ISA', 63, 19): ('Oh! Si tu', (64, 1)),
    ('ACT', 19, 40): ('Après ces paroles', (19, 41)),
    ('2CO', 13, 12): ('Tous les saints', (13, 13)),
}
# KJV verses the LSG's Greek text leaves out.
OMITTED = {('MRK', 9, 44), ('MRK', 9, 46)}

# How many of a psalm's opening verses are only its title.
TITLE_VERSES = {
    **{psalm: 1 for psalm in (
        3, 4, 5, 6, 7, 8, 9, 12, 13, 18, 19, 20, 21, 22, 30, 31, 34, 36, 38, 39, 40, 41, 42, 44, 45, 46, 47, 48, 49, 53,
        55, 56, 57, 58, 59, 61, 62, 63, 64, 65, 67, 68, 69, 70, 75, 76, 77, 80, 81, 83, 84, 85, 88, 89, 92, 102, 108,
        140, 142,
    )},
    **{psalm: 2 for psalm in (51, 52, 54, 60)},
}
# These titles are on the first line of verse 1 without the usual blank line after them.
TITLES_WITHOUT_BREAK = {72, 73, 87}

CORRECTIONS = {
    'GEN': [('Vat’en de ton pays', 'Va-t’en de ton pays'), ('audelà du Jourdain', 'au delà du Jourdain')],
    'NUM': [('vous tomberiez par l’épée', 'vous tomberez par l’épée')],
    'PSA': [('Cantique des degrés,', 'Cantique des degrés.')],
    'ISA': [('Epouvantés et confus', 'Épouvantés et confus')],
    'JER': [('fille de l’Egypte', 'fille de l’Égypte')],
    'EZK': [('cela n’aua lieu', 'cela n’aura lieu')],
}

DROPPED_LINES = re.compile(r'^\\(?:id|h|toc\d|mt\d|i[a-z]+\d?|r|mr|t[rhc]\d?)\b.*$', re.M)
TOKEN = re.compile(r'\\c (\d+)|\\v (\d+) ?|\\(ms\d|s\d)\b ?(.*)|\\(p|q1|m|pi1|b)\b ?|\\(\+?(?:wj|qs))(\*| )|([^\\]+)')


def read_usfm(source, book):
    [path] = (SOURCES / 'sword' / f'{source}_usfm').glob(f'*-{book}{source}.usfm')
    usfm = path.read_text(encoding='utf-8-sig')
    usfm = re.sub(r'\\x .*?\\x\*', '', usfm)
    usfm = re.sub(r'\\\+?w ([^|\\]*)(?:\|[^\\]*)?\\\+?w\*', r'\1', usfm)
    usfm = re.sub(r'\\it ([^\\]*)\\it\*', r'\1', usfm)
    return DROPPED_LINES.sub('', usfm[usfm.index('\\c 1'):])


def resolve(book, chapter, verse):
    if book == 'PSA':
        return chapter, verse - TITLE_VERSES.get(chapter, 0)
    for (source_chapter, first, last), (kjv_chapter, kjv_first) in SEGMENTS.get(book, []):
        if source_chapter == chapter and first <= verse <= last:
            return kjv_chapter, kjv_first + verse - first
    return chapter, verse


class UsxWriter:
    """Collects paragraphs, moving them to a new chapter when a verse resolves to one."""

    def __init__(self, book):
        self.book = book
        self.chapters = {}
        self.chapter = None
        self.style = 'p'
        self.content = []
        self.headings = []
        self.verse = None

    def flush(self):
        text = re.sub(r'\s+', ' ', ''.join(self.content)).strip()
        text = re.sub(r'(<verse [^>]*/>) ', r'\1', text)
        if text:
            self.chapters[self.chapter].append(f'<para style="{self.style}">{text}</para>')
        self.content = []

    def start_paragraph(self, style):
        self.flush()
        self.style = style

    def start_verse(self, target, origin):
        if target == self.verse:
            self.content.append(' ')
            return
        chapter, verse = target
        if chapter != self.chapter:
            self.flush()
            self.chapter = chapter
            self.chapters[chapter] = []
        self.write_headings()
        attribute = '' if origin == target else f' origin="{BOOKS[self.book]}.{origin[0]}.{origin[1]}"'
        self.content.append(f'<verse style="v" number="{verse}"{attribute} />')
        self.verse = target

    def write_headings(self):
        if self.headings:
            self.flush()
            self.chapters[self.chapter] += self.headings
            self.headings = []

    def add_title(self, chapter, text):
        self.flush()
        self.chapter = chapter
        self.chapters.setdefault(chapter, [])
        self.write_headings()
        self.chapters[chapter].append(f'<para style="d">{escape(text)}</para>')

    def save(self, directory):
        self.flush()
        body = '\n'.join(
            f'  <chapter style="c" number="{chapter}" />\n' + '\n'.join(f'  {line}' for line in lines)
            for chapter, lines in self.chapters.items()
        )
        directory.mkdir(parents=True, exist_ok=True)
        (directory / f'{self.book}.usx').write_text(
            f'<?xml version="1.0" encoding="utf-8"?>\n<usx version="3.0"><book style="id" code="{self.book}" />\n{body}\n</usx>\n',
            encoding='utf-8',
        )


def extract_psalm_titles(usfm):
    """Moves each psalm's title out of its verses and into a `\\title` line."""
    def convert(match):
        psalm, body = int(match[1]), match[2]
        first = body.index('\\v 1 ')
        if title_verses := TITLE_VERSES.get(psalm):
            end = body.index(f'\\v {title_verses + 1} ')
            # The marker opening the first real verse's paragraph stays with it.
            end = body.rindex('\\q1', 0, end)
            next_text = body[end:]
        elif psalm in TITLES_WITHOUT_BREAK:
            end = body.index('\\q1', first)
            next_text = '\\q1 \\v 1 ' + body[end + len('\\q1'):]
        else:
            verse_end = body.index('\\v 2 ')
            end = body.find('\\b', first, verse_end)
            if end == -1 or body[first:end].startswith('\\v 1 Louez l’Éternel'):
                return match[0]
            after = re.match(r'\\b\s*\\q1', body[end:])
            next_text = '\\q1 \\v 1 ' + body[end + after.end():]
        title = ' '.join(re.sub(r'\\(?:v \d+|[a-z]+\d?)', ' ', body[first:end]).split())
        opening = re.sub(r'\\q1\s*$', '', body[:first])
        return f'\\c {psalm}\n{opening}\\title {title}\n{next_text}'

    return re.sub(r'\\c (\d+)\s*\n(.*?)(?=\\c \d|\Z)', convert, usfm, flags=re.S)


def convert_lsg(book):
    usfm = read_usfm('fraLSG', book)
    for wrong, right in CORRECTIONS.get(book, []):
        if usfm.count(wrong) != 1:
            raise ValueError(f'{book}: expected "{wrong}" once')
        usfm = usfm.replace(wrong, right)
    if book == 'PSA':
        usfm = extract_psalm_titles(usfm)

    writer = UsxWriter(book)
    chapter, split, red = 0, None, False
    position = 0
    while position < len(usfm):
        if title := re.compile(r'\\title (.*)').match(usfm, position):
            writer.add_title(chapter, title[1])
            position = title.end()
            continue
        token = TOKEN.match(usfm, position)
        if not token:
            raise ValueError(f'{book} {chapter}: unexpected markup {usfm[position:position + 40]!r}')
        position = token.end()
        new_chapter, verse, heading_style, heading, paragraph, character, closing, text = token.groups()
        if new_chapter:
            chapter = int(new_chapter)
        elif verse:
            origin = chapter, int(verse)
            writer.start_verse(resolve(book, *origin), origin)
            split = SPLITS.get((book, *origin))
        elif heading_style:
            # "Ch. 1 à 15:21 ..." is a cross-reference line marked as a heading.
            if not heading.startswith('Ch. '):
                writer.headings.append(f'<para style="{heading_style}">{escape(heading.strip())}</para>')
        elif paragraph == 'b':
            writer.start_paragraph('p')
            lines = writer.chapters.get(writer.chapter, [])
            if lines and not lines[-1].startswith(('<para style="d"', '<para style="b"')):
                lines.append('<para style="b" />')
        elif paragraph:
            writer.start_paragraph(paragraph)
        elif character:
            is_red = character.endswith('wj')
            if is_red:
                red = closing != '*'
            else:
                writer.content.append('</char>' if closing == '*' else '<char style="qs">')
        elif text:
            before, after = text, None
            if split and split[0] in text:
                before, after = text.split(split[0])
                after = split[0] + after
            wrap = lambda value: f'<char style="wj">{escape(value)}</char>' if red and value.strip() else escape(value)
            writer.content.append(wrap(before))
            if after:
                writer.start_verse(split[1], origin)
                writer.content.append(wrap(after))
                split = None
    if split:
        raise ValueError(f'{book}: split text not found: {split}')
    writer.save(SOURCES / 'bibles' / 'lsg')
    return writer


def convert_ylt(book):
    writer = UsxWriter(book)
    chapter = 0
    for new_chapter, verse, text in re.findall(r'\\c (\d+)|\\v (\d+) ([^\\]*)', read_usfm('engylt', book)):
        if new_chapter:
            chapter = int(new_chapter)
            continue
        writer.start_paragraph('p')
        writer.start_verse((chapter, int(verse)), (chapter, int(verse)))
        writer.content.append(escape(text))
    writer.save(SOURCES / 'bibles' / 'ylt')
    return writer


def get_kjv_slots(book):
    chapters = json.loads((KJV_ASSETS / f'{book}.json').read_text(encoding='utf-8'))['c']
    return {
        (index, verse['n'])
        for index, chapter in enumerate(chapters, 1)
        for paragraph in chapter['p']
        for verse in paragraph.get('v', [])
    }


def check_slots(name, writer, omitted=frozenset()):
    slots = [
        (chapter, int(verse))
        for chapter, lines in writer.chapters.items()
        for verse in re.findall(r'<verse style="v" number="(\d+)"', '\n'.join(lines))
    ]
    expected = get_kjv_slots(writer.book) - {(chapter, verse) for book, chapter, verse in omitted if book == writer.book}
    if slots != sorted(expected):
        raise ValueError(f'{name} {writer.book}: verses differ from KJV: {sorted(set(slots) ^ expected)}')


if __name__ == '__main__':
    for usx_book in BOOKS:
        check_slots('LSG', convert_lsg(usx_book), OMITTED)
        check_slots('YLT', convert_ylt(usx_book))
    print(f'Wrote {len(BOOKS)} books each for LSG and YLT')
