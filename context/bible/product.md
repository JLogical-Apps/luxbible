# Product

## Overview

Lux Bible is a modern Bible reading and study app for iPhone, iPad, and Android. It combines serious study tools with an interface designed to remain approachable, fast, and visually calm.

Lux is intended for people who want more study depth than a mainstream reading app without the complexity of academic Bible software. Its experience supports three overlapping ways of using Scripture:

- Reading with minimal distraction
- Capturing highlights, annotations, and notes
- Studying translations, original languages, cross-references, commentaries, and lexical resources

The name Lux is inspired by:

> "Your word is a lamp to my feet and a light to my path."

## Audience

Lux is primarily designed for digitally fluent Bible readers and churchgoers, with a particular appeal to younger adults because of its aesthetics, interaction model, and power-user features.

Age is not a product boundary. The more meaningful audience traits are:

- Comfortable learning efficient gestures and keyboard-driven navigation
- Interested in a modern alternative to traditional Bible software
- Wants tools that adapt to reading, note-taking, or deeper study
- Values offline access, privacy, and an uncluttered experience

The three core user profiles are Reader, Note-taker, and Studier. These profiles also appear as toolbar presets in the app.

## Positioning

Lux aims to be:

- More study-capable and customizable than YouVersion
- More intuitive and less overwhelming than Logos
- More modern and easier to navigate than Blue Letter Bible
- Powerful enough for serious study and clean enough for everyday reading

Lux is broadly theologically neutral at the product level. Lux does not affirm or promote a particular doctrine, denomination, interpretive framework, or statement of faith. Included historical resources can reflect their authors' own traditions and viewpoints.

## Product Principles

### Scripture First

The Bible text remains the center of the experience. Toolbars and study surfaces stay out of the way until needed, and previews avoid unnecessarily interrupting the user's current passage.

### Depth Without Clutter

Original-language data, commentary, cross-references, comparison, search, and reference works should be available without making ordinary reading feel like academic software.

### Adaptable to the Reader

Contextual toolbars, presets, display controls, highlight styles, notebooks, and study panels let users shape Lux around how they read and study.

### Offline First

Core study datasets and bundled Bibles work without a connection. Features that depend on licensed online translations or streamed audio are clearly treated as online features.

### Private by Design

Lux requires no account and stores user-created content locally. It uses privacy-restricted, aggregate analytics and crash reporting to understand feature usage and app reliability. It does not use telemetry for advertising, personalization, or cross-app tracking.

### Free

Lux is free and committed to staying that way:

- No ads
- No subscriptions
- No in-app purchases

### Editorial Neutrality

Lux provides texts and study resources without asserting that users must adopt a particular theological conclusion. The app can include resources from identifiable historical traditions while remaining neutral in its own editorial voice.

## Intended Behavior

These choices can look like bugs or gaps but are deliberate.

- Search covers one Bible at a time. With an online Bible active, it searches the user's Study Bible, and Strong's
  searches always do. Displayed numbers match exactly, so `5,233` and `5233` are different searches.
- Cross-reference, article, and creed proof previews use the Study Bible when an online Bible is active, to avoid
  repeated requests.
- Changing the app language never changes the selected translation, or a Compare list the user has customized.
- Tapping a verse during audio selects it and pauses, but never moves the playhead. Scrubbing is the only way to jump.
- Marking plan days complete in bulk, or importing progress, doesn't count as today's reading. It doesn't suppress
  reminders or trigger prompts.
- Today's reading never puts a paced plan behind before the day ends.
- Each start of a plan is a separate run, so a restarted plan has no linked annotations. Earlier ones stay on the
  Annotations page.
- Lux asks about a daily Verse of the Day reminder once, ever, and about a plan reminder once per run.
- Merging a notebook file never changes the existing notebook's name or color, and an invalid file fails as a whole.
- Importing data replaces everything instead of merging, and can't be undone. The file has no version field, so Lux
  rejects a file it can't read in full and suggests updating both devices.
- Shared plans leave out reflection answers, reminders, and completion times. Shared notebooks leave out annotation times
  and plan days.
- While reading a plan day, the toolbar's long-press shortcut and history swipes are off, and Bookmark and Bible Plans
  only explain that they aren't available.
- The Theme & Layout preview always shows BSB with a sample annotation, so every setting has a visible effect.
- The Advent banner keeps its scene at night until Christmas Day so the sunrise isn't given away.

## Current Limitations

- No accounts, cross-device sync, or cloud backup
- No full-text search of annotation notes
- No complete history page
- No bookmark folders or tags
- No offline audio or video downloads
- No Lock Screen widget
- Custom plan drafts aren't saved, and saved custom plans can't be edited

## Design Identity

The visual identity centers on:

- An open-book logo with light radiating outward
- A modern, technology-forward aesthetic
- Clean typography
- Light and dark themes
- Immersive reading with minimal persistent chrome
- Bottom sheets for quick interactions and persistent panels for sustained study

The interface takes inspiration from modern systems such as Uber Base while maintaining its own identity.

## Distribution

Lux was officially released on June 1, 2026, and is publicly distributed on:

- Apple App Store for iPhone and iPad
- Google Play for Android

Mac and Apple Vision availability inherited from Apple's compatibility system is not treated as an intentionally supported platform.

## Community

- Discord is the primary discussion and feedback channel. Its structure is in [`marketing.md`](marketing.md#discord).
- Instagram, TikTok, Facebook, and YouTube are used for tips, videos, and product updates.

Lux does not currently have structured in-app feedback collection, a public roadmap, or a public changelog. The in-app What's New shows highlights of the latest notable release only.

## Website

[`luxbible.app`](https://www.luxbible.app) is the marketing site for Lux. Its purpose is to:

- Explain the reading, writing, and study experience
- Demonstrate the design through screenshots and short videos
- Share what readers say in their App Store and Google Play reviews
- Publish practical articles about Bible reading, study methods, and Lux workflows
- Link to the App Store and Google Play
- Invite users to the Discord community

A public roadmap and changelog are possible future additions, not current commitments.
