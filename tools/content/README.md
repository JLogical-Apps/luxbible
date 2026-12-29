# Lux content tools

This Dart package generates the Lux Bible runtime assets in [`apps/bible/assets/`](../../apps/bible/assets/). It reads the authoritative inputs in [`content/sources/`](../../content/sources/).

Resolve workspace dependencies from the repository root, then run generator commands from this directory. The scripts locate the repository root themselves, so their input and output paths do not depend on the shell working directory.

```sh
cd ../..
dart pub get
cd tools/content
dart run bin/generate_bsb_json.dart
```

There is one generator per asset in [`bin/`](bin/).

## Hand-curated sources

- `content/sources/commentary/tyndale/dictionary_links.json` links people profiles and theme articles to dictionary entries on the same subject.
- `content/sources/dictionary/tyndale/maps.json` has one entry per map image: its title, the Maps.xml names that use it as aliases (articles embed maps by these), a caption checked against the image, and the passages it illustrates.
- `content/sources/videos/bibleproject.json` lists BibleProject's collections and videos. It came from `bibleproject.com/en/sitemap.xml` and the `/videos/collections/<slug>/` pages, whose embedded page data holds each video's playback ID and 16:9 artwork.
- `content/sources/lux_plans/` holds the plans Lux writes itself, one Markdown file per plan. Plans that are only a schedule have no source file. `generate_lux_schedules_json.dart` builds them from the BSB's chapters, sections, and paragraphs, with hand-picked breaks for Psalms and Proverbs.
- Creed fixes go in the vendored files, and [their README](../../content/sources/creeds/README.md) lists them along with the translations' sources.

## Before regenerating

- [`lib/tyndale.dart`](lib/tyndale.dart) is shared by the commentary, article, and dictionary generators. After changing it, regenerate all three and confirm that only the assets you meant to change did.
- Run `generate_navigators_5x5x5_source.dart` before `generate_bible_plans_json.dart`, which reads its output.
- `generate_bible_plans_json.dart` and `generate_lux_schedules_json.dart` fail under plain `dart run` because `BiblePlan` imports Flutter. Call their `main` from a temporary test in `test/`, run that with `flutter test`, then delete it.
- Don't regenerate a schedule after it ships. Progress is stored by day, so changed readings would leave readers with the wrong ones marked complete.
- Rerun [`rasterize_tyndale_maps.py`](python/maps/rasterize_tyndale_maps.py) only when the map PDFs or the IDs in `maps.json` change.
- `generate_website_plans_json.dart` copies plans and their `planDailyReading`, `planCoverage`, and `planOmissions` text from the app to the marketing site, so run it after `generate_bible_plans_json.dart` or after changing that text.
- `generate_website_bsb_json.dart` writes to the marketing site, not the app. Omitted verses are empty strings so array positions match verse numbers.

## Bible sources

Generators read committed, extracted files, so assets never depend on local downloads. Raw SWORD modules and archives go under `content/sources/sword/`, which is ignored. The Python scripts' docstrings hold their setup and download steps, including a venv where they need one, since global `pip install` is blocked on Homebrew Python.

- **MSB** files are the `MSB_strongs_usx.zip` files from a [bsb2usfm release](https://github.com/BSB-publishing/bsb2usfm/releases), renamed to their book codes. MSB lacks the word positions and transliterations of a study Bible, so it's generated as a reading text.
- **WEB** is the Classic edition from eBible.org, prepared by [`prepare_web.py`](python/web/prepare_web.py). **LSG** and **YLT** also come from there, prepared by [`prepare_lsg_ylt.py`](python/ebible/prepare_lsg_ylt.py).
- **WEB** and **YLT** have no section headings of their own, so their generators insert the BSB's and leave the sources untouched. The **KJV** and **ASV** sources already contain them.
- **CSB** is licensed. Its bundle in `content/sources/bibles/csb/` and its generated JSON stay ignored, so the text reaches local release builds without being distributed through GitHub.

## Adding a bundled translation

1. Put the source under `content/sources/bibles/<name>/`, as one USX file per book or OSIS files for `generate_osis_json.dart`. Raw downloads go in `content/sources/sword/`. If the source needs a one-time conversion, add a script under `python/<name>/` whose docstring lists the setup and download steps.
2. Add a generator in `bin/`, or add the translation to `generate_osis_json.dart`. Run it and compare each verse's text in the generated JSON against the source.
3. Add the value to `BibleTranslation` in `packages/lux/lib/src/models/bible/bible_translation.dart`, inside its language group. Language groups are alphabetical by English name, and the order within a language sets the default Compare order. Fill in `title`, `fullName`, `source`, `bibleLanguage`, and whichever of `copyright`, `testament`, `expirationDate`, and the feature flags apply.
4. For a new language, add it to `BibleLanguage` alphabetically, add its name to every `packages/lux/lib/i18n/*.i18n.json` file, and map it in `BibleLanguageAppExtensions` in `apps/bible/lib/models/user/language.dart` when Lux has a matching app language.
5. Declare `assets/translations/<name>/` in `apps/bible/pubspec.yaml` and add a license entry to `apps/bible/lib/licenses.dart`.
6. Run `dart analyze` on `packages/lux`, `apps/bible`, and `tools/content`.
