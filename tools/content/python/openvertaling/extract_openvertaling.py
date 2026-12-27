#!/usr/bin/env python3
"""Stage 1 for the OpenVertaling (OV) and the Statenvertaling 1888 (SV).

Reads the per-book JSON that openvertaling.nl's download page uses
(api/endpoints/download.php?req=book&slug=<slug>&sv=1), saved in
content/sources/sword/openvertaling/, and writes per-book OSIS XML to
content/sources/bibles/ov/ and content/sources/bibles/sv/. Each verse carries
the OV text in `html` and the 1888 Statenvertaling in `sv1888`, both in the
Statenvertaling's own numbering.

OV rendering follows the site's defaults (js/ovTekst.js), except that
measures aren't converted and commentary notes, cross-references, and added-word
marks are left out:
  * JAHWEH becomes HEERE with the site's article rules, and "Heer" in section
    headings becomes "Heere", as the verse text already writes it.
  * Section headings (pericopes) become <title type="section">.
  * God's words (`god-speaks`), in both testaments, become <q who="God">.
  * Notes that give another or a literal rendering become <note>. A few have no
    marker in the text: those that quote the words they explain go at the end of
    the verse, and the others are left out because nothing says what they explain.

Versification: the Statenvertaling follows the Hebrew chapter breaks in a few
books and numbers Psalm titles as verses. SEGMENTS maps those to KJV slots;
everything else maps straight through. Psalm titles fold into the KJV verse 1.
Each <verse> carries osisID="<KJV slot>" and origin="<Statenvertaling ref>"
when they differ.

Books missing from the source folder are downloaded first; delete the folder
to refresh them. Run from the repository root with the Python that has pysword:
/opt/homebrew/bin/python3.12 tools/content/python/openvertaling/extract_openvertaling.py
"""
import html
import json
import os
import re
import time
import urllib.request
from html.parser import HTMLParser

from pysword.canons import canons

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", "..", ".."))
SOURCE_DIR = os.path.join(ROOT, "content", "sources", "sword", "openvertaling")
DOWNLOAD_URL = "https://openvertaling.nl/api/endpoints/download.php?req=book&slug={}&sv=1"
OUT_DIRS = {
    "ov": os.path.join(ROOT, "content", "sources", "bibles", "ov"),
    "sv": os.path.join(ROOT, "content", "sources", "bibles", "sv"),
}

SLUGS = (
    "genesis exodus leviticus numeri deuteronomium jozua richteren ruth 1samuel 2samuel 1koningen 2koningen "
    "1kronieken 2kronieken ezra nehemia esther job psalmen spreuken prediker hooglied jesaja jeremia klaagliederen "
    "ezechiel daniel hosea joel amos obadja jona micha nahum habakuk zefanja haggai zacharia maleachi mattheus markus "
    "lukas johannes handelingen romeinen 1korinthiers 2korinthiers galaten efeziers filippenzen kolossenzen "
    "1tessalonicensen 2tessalonicensen 1timotheus 2timotheus titus filemon hebreeen jakobus 1petrus 2petrus 1johannes "
    "2johannes 3johannes judas openbaring"
).split()
KJV_BOOKS = canons["kjv"]["ot"] + canons["kjv"]["nt"]
KJV_VERSES = {b[1]: b[3] for b in KJV_BOOKS}
OSIS = [b[1] for b in KJV_BOOKS]

# Statenvertaling -> KJV where the chapter or verse breaks part.
# ((sv_chapter, first_verse, last_verse), (kjv_chapter, first_kjv_verse)); a range
# whose KJV side is a single verse ("fold") maps every source verse onto it.
SEGMENTS = {
    "Exod": [((5, 24, 24), (6, 1)), ((6, 1, 29), (6, 2))],
    "1Sam": [((20, 43, 43), (20, 42)), ((24, 1, 1), (23, 29)), ((24, 2, 23), (24, 1))],
    "1Kgs": [((22, 44, 44), (22, 43)), ((22, 45, 54), (22, 44))],
    "Neh": [((8, 1, 1), (7, 73)), ((8, 2, 19), (8, 1))],
    "Job": [((39, 1, 3), (38, 39)), ((39, 4, 33), (39, 1)), ((39, 34, 38), (40, 1)),
            ((40, 1, 19), (40, 6)), ((40, 20, 28), (41, 1)), ((41, 1, 25), (41, 10))],
    "Eccl": [((4, 17, 17), (5, 1)), ((5, 1, 19), (5, 2))],
    "Isa": [((8, 23, 23), (9, 1)), ((9, 1, 20), (9, 2))],
    "Dan": [((6, 1, 1), (5, 31)), ((6, 2, 29), (6, 1))],
    "Hos": [((1, 12, 12), (2, 1)), ((2, 1, 22), (2, 2)), ((12, 1, 1), (11, 12)), ((12, 2, 15), (12, 1)),
            ((14, 1, 1), (13, 16)), ((14, 2, 10), (14, 1))],
    "Mic": [((4, 14, 14), (5, 1)), ((5, 1, 14), (5, 2))],
    "Hag": [((2, 1, 1), (1, 15)), ((2, 2, 24), (2, 1))],
    "John": [((1, 39, 39), (1, 38)), ((1, 40, 52), (1, 39))],
    "Rom": [((7, 26, 26), (7, 25))],
    "2Cor": [((13, 13, 13), (13, 14))],
    "3John": [((1, 15, 15), (1, 14))],
    "Rev": [((12, 18, 18), (13, 1))],
}
FOLDS = {("1Sam", 20, 43), ("1Kgs", 22, 44), ("John", 1, 39), ("Rom", 7, 26)}

# "Of, ...", "Hebreeuws: ...", optionally after the words being explained ("de beek Kidron: Anders, ...").
TRANSLATION_NOTE = re.compile(
    r"^(?P<quote>[^:.;]{1,40}: ?)?(?:Of[ :,]|Anders\b|Hebreeuws\b|Hebr\.|Grieks\b|Gr\.)")


def resolve(osis, ch, v, psalm_offsets):
    if osis == "Ps":
        offset = psalm_offsets.get(ch, 0)
        return ch, max(1, v - offset)
    for (sc, lo, hi), (kc, kv) in SEGMENTS.get(osis, []):
        if sc == ch and lo <= v <= hi:
            return kc, kv if (osis, sc, lo) in FOLDS else kv + v - lo
    return ch, v


# Port of js/ovTekst.js `metLidwoord` with the HEERE defaults. Order matters.
NAAM, LEGERMACHTEN, TITEL = "HEERE", "der heirscharen", "Heere"
GOD_NAME_RULES = [
    (r"\bHEERE?\b", NAAM, 0),
    (r"\bGod JAHWEH\b", f"de {NAAM} God", 0),
    (r"\b([Oo]) JAHWEH van de legermachten\b", rf"\1 {NAAM} {LEGERMACHTEN}", 0),
    (r"\bJAHWEH van de legermachten\b", f"de {NAAM} {LEGERMACHTEN}", 0),
    (r"\b(op|van|aan|voor|tot|door|in|met|bij|over|onder|naast|achter|jegens|uit|na|sinds) JAHWEH\b",
     rf"\1 de {NAAM}", re.IGNORECASE),
    (r"\b([Oo]) JAHWEH\b", rf"\1 {NAAM}", 0),
    (r"\bJAHWEH God!", f"{NAAM} God!", 0),
    (r"\bJAHWEH!", f"{NAAM}!", 0),
    (r"(^|[.!?]\s+)JAHWEH\b", rf"\1De {NAAM}", 0),
    (r"\bJAHWEH\b", f"de {NAAM}", 0),
    (rf"\bde de {NAAM}\b", f"de {NAAM}", 0),
    (rf"\bDe de {NAAM}\b", f"De {NAAM}", 0),
    (rf"(^|[.!?]\s+)Adonai de {NAAM}\b", rf"\1De {TITEL} {NAAM}", 0),
    (rf"\b([Oo]) Adonai (?:de )?{NAAM}\b", rf"\1 {TITEL} {NAAM}", 0),
    (rf"\bAdonai de {NAAM}\b", f"de {TITEL} {NAAM}", 0),
    (rf"\bAdonai {NAAM}\b", f"{TITEL} {NAAM}", 0),
]


RENDERED_NAMES = {"JAHWEH": NAAM, "HEERE": NAAM, "HEER": NAAM, "Adonai": TITEL}


def move_offset(offset, match, replacement):
    """Where a note marker at `offset` inside a rewritten name phrase ends up within `replacement`."""
    before = match.group()[:offset]
    if replacement.startswith(before):
        return offset
    name = next((n for n in RENDERED_NAMES if before.endswith(n)), None)
    return replacement.index(RENDERED_NAMES[name]) + len(RENDERED_NAMES[name]) if name else len(replacement)


def render_names_with_offsets(text, offsets):
    for pattern, replacement, flags in GOD_NAME_RULES:
        matches = [(m, m.expand(replacement)) for m in re.finditer(pattern, text, flags=flags)]

        def moved(offset):
            shift = 0
            for match, new in matches:
                if offset <= match.start():
                    break
                if offset < match.end():
                    return match.start() + shift + move_offset(offset - match.start(), match, new)
                shift += len(new) - len(match.group())
            return offset + shift

        offsets = [moved(offset) for offset in offsets]
        text = re.sub(pattern, replacement, text, flags=flags)
    return text, offsets


def render_names(text, is_heading_or_note=False):
    if is_heading_or_note:
        text = re.sub(r"\bHeer\b", TITEL, text)
    return render_names_with_offsets(text, [])[0]


class VerseHtml(HTMLParser):
    """Splits a verse's HTML into (text, is_god) runs and records where each note marker sits."""

    def __init__(self):
        super().__init__(convert_charrefs=True)
        self.runs = []
        self.markers = {}
        self.stack = []
        self.skip_depth = 0

    def handle_starttag(self, tag, attrs):
        attrs = dict(attrs)
        if tag == "sup" and "data-note" in attrs:
            # Offsets count the separator that ov_body puts between runs.
            self.markers[attrs["data-note"]] = sum(len(text) for text, _ in self.runs) + max(0, len(self.runs) - 1)
        if tag == "sup" or self.skip_depth:
            self.skip_depth += 1
            return
        self.stack.append("god-speaks" in (attrs.get("class") or ""))

    def handle_endtag(self, tag):
        if self.skip_depth:
            self.skip_depth -= 1
            return
        if self.stack:
            self.stack.pop()

    def handle_data(self, data):
        if self.skip_depth:
            return
        is_god = any(self.stack)
        if self.runs and self.runs[-1][1] == is_god:
            self.runs[-1] = (self.runs[-1][0] + data, is_god)
        else:
            self.runs.append((data, is_god))


def note_xml(note):
    # Some notes repeat their own marker number in the text.
    text = re.sub(rf"^{re.escape(note['marker'])} ", "", note["text"])
    text = re.sub(r"\s+", " ", render_names(text, is_heading_or_note=True)).strip()
    return f"<note>{html.escape(text, quote=False)}</note>"


def ov_body(verse):
    parser = VerseHtml()
    parser.feed(verse["html"])
    parser.close()
    # Names are rendered over the joined text so the article rules see across runs.
    separator = "\u0001"
    joined = separator.join(text for text, _ in parser.runs)

    placed, omitted = [], []
    for note in verse["notes"]:
        match = TRANSLATION_NOTE.match(note["text"])
        if note["kind"] != "explanatory" or not match:
            continue
        offset = parser.markers.get(note["marker"], len(joined) if match["quote"] else None)
        if offset is None:
            omitted.append(note)
        else:
            placed.append((offset, note_xml(note)))

    joined, offsets = render_names_with_offsets(joined, [offset for offset, _ in placed])
    notes = list(zip(offsets, (xml for _, xml in placed)))
    texts = joined.split(separator)
    assert len(texts) == len(parser.runs), "name rules must not touch run boundaries"

    body, start = "", 0
    for text, (_, is_god) in zip(texts, parser.runs):
        end = start + len(text)
        run, cursor = "", start
        for offset, xml in sorted((n for n in notes if start <= n[0] <= end), key=lambda n: n[0]):
            run += html.escape(joined[cursor:offset], quote=False) + xml
            cursor = offset
        run += html.escape(joined[cursor:end], quote=False)
        body += f'<q who="God">{run}</q>' if is_god else run
        start = end + 1
    return body.strip(), len(placed), len(omitted)


def download_missing():
    os.makedirs(SOURCE_DIR, exist_ok=True)
    for slug in SLUGS:
        path = os.path.join(SOURCE_DIR, f"{slug}.json")
        if os.path.exists(path):
            continue
        request = urllib.request.Request(DOWNLOAD_URL.format(slug), headers={"User-Agent": "Lux content pipeline"})
        with urllib.request.urlopen(request) as response:
            body = response.read()
        if json.loads(body).get("result") != "1":
            raise ValueError(f"Download failed for {slug}")
        with open(path, "wb") as fh:
            fh.write(body)
        time.sleep(1)


def main():
    download_missing()
    collected = {"ov": {}, "sv": {}}
    remapped = placed_notes = omitted_notes = 0
    for slug, osis in zip(SLUGS, OSIS):
        with open(os.path.join(SOURCE_DIR, f"{slug}.json"), encoding="utf-8") as fh:
            book = json.load(fh)["book"]
        kjv = KJV_VERSES[osis]
        psalm_offsets = (
            {c["n"]: len(c["verses"]) - kjv[c["n"] - 1] for c in book["chapters"]} if osis == "Ps" else {}
        )
        for chapter in book["chapters"]:
            ch = chapter["n"]
            headings = {}
            for p in chapter.get("pericopes", []):
                headings.setdefault(p["verse"], []).append(render_names(p["title"], is_heading_or_note=True))
            for verse in chapter["verses"]:
                v = verse["n"]
                kc, kv = resolve(osis, ch, v, psalm_offsets)
                if not (1 <= kc <= len(kjv) and 1 <= kv <= kjv[kc - 1]):
                    raise ValueError(f"{osis} {ch}:{v} maps outside KJV to {kc}:{kv}")
                origin = (ch, v) if (kc, kv) != (ch, v) else None
                remapped += origin is not None
                titles = "".join(
                    f'<title type="section">{html.escape(t, quote=False)}</title>' for t in headings.get(v, [])
                )
                body, placed, omitted = ov_body(verse)
                placed_notes += placed
                omitted_notes += omitted
                rows = {
                    "ov": titles + body,
                    "sv": html.escape(re.sub(r"\s+", " ", verse.get("sv1888") or "").strip(), quote=False),
                }
                for name, body in rows.items():
                    collected[name].setdefault(osis, []).append((kc, kv, origin, body))

    for name, books in collected.items():
        out_dir = OUT_DIRS[name]
        os.makedirs(out_dir, exist_ok=True)
        for f in os.listdir(out_dir):
            os.remove(os.path.join(out_dir, f))
        for osis, rows in books.items():
            lines = ['<?xml version="1.0" encoding="UTF-8"?>', f'<osis><div type="book" osisID="{osis}">']
            # Stable sort: verses sharing a KJV slot keep their source order.
            for kc, kv, origin, body in sorted(rows, key=lambda r: (r[0], r[1])):
                attrs = f'osisID="{osis}.{kc}.{kv}"'
                if origin:
                    attrs += f' origin="{osis}.{origin[0]}.{origin[1]}"'
                lines.append(f"<verse {attrs}>{body}</verse>")
            lines.append("</div></osis>")
            with open(os.path.join(out_dir, f"{osis}.xml"), "w", encoding="utf-8") as fh:
                fh.write("\n".join(lines) + "\n")

    print(f"ov: {placed_notes} footnotes, {omitted_notes} translation notes without a marker left out")
    for name, books in collected.items():
        filled = {(o, kc, kv) for o, rows in books.items() for kc, kv, _, _ in rows}
        empty = [f"{o} {c}:{v}" for o in OSIS for c, n in enumerate(KJV_VERSES[o], 1) for v in range(1, n + 1)
                 if (o, c, v) not in filled]
        print(f"{name}: {sum(len(r) for r in books.values())} verses, {remapped} remapped, "
              f"{len(empty)} empty KJV slots: {', '.join(empty)}")


if __name__ == "__main__":
    main()
