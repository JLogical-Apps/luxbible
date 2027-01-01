# Technical Constraints

Only what the code can't tell you: external limits, compatibility promises, and decisions with their reasons. Read the
code for how something works. A reason that belongs to one line of code goes in a comment there instead.

## Platforms

- iPhone, iPad, and Android are the only supported targets. Mac and Apple Vision availability comes from Apple's
  compatibility system and isn't supported.
- iPhone Duo's outer display keeps the status bar down the trailing edge, so horizontal safe-area insets matter as much
  as vertical ones. Keep scrolling rows, tab bars, and dock buttons inside them while backgrounds span the full width.

## Licensing and External Services

- **CSB** is licensed until August 24, 2028. Its source bundle and generated assets are gitignored and must never reach
  GitHub, so they exist only on machines that build releases.
- **BibleProject** allows free apps without ads or purchases to embed or stream its videos, but not to download, store,
  or edit them. It requires a prominent attribution with a link to bibleproject.com near the video.
- **Creeds.json** lists some documents as copyrighted. Those are left out; see
  [`content/sources/creeds/README.md`](../../content/sources/creeds/README.md).
- **YouVersion** returns 404 for books a translation lacks, which is why `BibleTranslation.missingBooks` exists. It has no
  KJV audio, so BSB and KJV audio is hosted at `audio.luxbible.app`.
- **API.Bible** requests go through the `scripture.luxbible.app` proxy, attested with Firebase App Check.
- **App links** need `assetlinks.json` to use the Google Play app-signing certificate fingerprint, not the upload key's.
  Every new link path also has to be added to `apple-app-site-association` and deployed before the app that uses it.
- **The iOS widget's app group**, `group.app.luxbible.app`, must also exist in the Apple Developer account for a signed
  build to succeed.

The license registry in the app is authoritative for attribution and redistribution terms.

## Compatibility

User data lives only on the device, so a decoding mistake loses it for good.

- If `user.json` fails to decode, Lux starts over with a new user and overwrites it. New fields need defaults, enum
  collections need `KnownEnumList` or `KnownEnumSet`, and serialized names must stay as they are even when the Dart name
  changes, such as `planProgressByType`.
- `.lxbp` and `.lxn` are published formats that people write by hand, with AI, and in other tools. They have no version
  field, and older versions of Lux ignore keys they don't know, so changes must be additive.
- Their reference pages are [`/resources/lxbp`](../../websites/bible/app/resources/lxbp/page.tsx) and
  [`/resources/lxn`](../../websites/bible/app/resources/lxn/page.tsx). Change them together with the format.
- `.lxu` holds an export of all user data. It mirrors Lux's models and can change with them, so
  [`/resources/lxu`](../../websites/bible/app/resources/lxu/page.tsx) explains the file to readers without a full spec.
  Annotations carry IDs so sync can later tell that data imported on two devices is the same.
- Android document providers can hand over a Lux file with a generic type and a `.bin` name, so imports validate the
  contents and never the filename.
- Tyndale commentary and any resource type added later are appended to an existing user's saved order.

## Privacy

- Analytics carries no user content and nothing that identifies a passage, search, plan, or record. Event names and
  screen paths are fixed, and only onboarding events have parameters. No Analytics or Crashlytics user IDs are set.
- Advertising identifiers and ad consent signals stay disabled on both platforms. Google Play's Install Referrer is kept
  on purpose, since it attributes installs to a campaign without identifying a person.
- Reminders are local notifications. Lux has no push service and no server-side user content.
- Plan files carry notes written by anyone, so web links in them deliberately do nothing.
- Create with AI only copies a prompt. Lux never calls an AI service.

## Content

- Bundled texts match their source exactly, typos included. Translated creeds come only from public-domain texts that a
  reliable digital edition already proofread, never from OCR.
- Lux uses KJV versification everywhere. A source with another numbering keeps its own reference in `origin`, and
  verses that share a Lux reference are combined when read. The scripts in `tools/content/python/` hold each mapping.
- SV and OV come from OpenVertaling rather than CrossWire's DutSVV module, which misplaced Psalm titles and several
  chapters.
- OV shows everything its source marks as God's words in red, in both testaments, while other Bibles only mark Jesus's
  words. Its footnotes are only the marginal notes that give another or a literal rendering, because all 59,000 would
  bury the text.
- The video catalog, map passages, and links between Tyndale articles and dictionary entries are curated by hand in
  `content/sources/`. BibleProject's Streetlights remixes are left out because they repeat other videos, and its
  localized versions are left out for now.
- The Tyndale dictionary's pictures are missing because the open release only has their captions.
- Lux's own plan schedules come from its own rules, never from adjusting a publisher's plan, so they can be shared in
  full. They're dedicated to the public domain under CC0, which can't be revoked, and so are Advent's study notes and
  reflection questions. The plans they replaced are hidden, but stay bundled because progress is stored against a
  plan's ID and days.
- The Advent plan's 27 days only fit 2026. Another year needs its own plan and season.
