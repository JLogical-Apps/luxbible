# Feature Specification

This file describes user-facing behavior implemented in the current working tree and intended for the upcoming release.

## Supported Platforms

- iPhone
- iPad
- Android

Lux uses a single reading area with optional study panels. Panels appear below the Bible on narrower layouts and to its right when the available width is at least 700 logical pixels.

## Languages

Lux supports English, Dutch, German, and Russian. By default, it follows the device language when that language is supported and otherwise uses English. More > Settings > Language opens the device's native app-language setting, where available. Android 13 and later opens Lux's Language screen directly; iOS opens Lux's app settings, which include its Language control.

The selected language controls Lux's interface, Bible book names, reference formatting, reading-plan metadata, study terminology, and other app-authored text. It does not translate Bible text, translation names, user-created content, imported study-resource bodies (apart from the few creeds Lux has in that language, described under [Creeds & Confessions](#creeds--confessions)), the Advent plan's study notes and reflection questions, or legal copy.

## Notifications

More > Settings > Push Notifications always includes a Verse of the Day card with the same sun icon used by the main action. Its subtitle is either No notification or the localized daily time, and its Add or Edit button opens the time picker. Editing an existing reminder includes a delete button that asks for confirmation before clearing it. The page also lists every active Bible plan in the user's plan order, including plans without reminders. Each plan retains its thumbnail and shows the same No notification or localized-time subtitle with the same Add or Edit behavior. Removing a reminder does not remove the Verse of the Day discovery answer or any Bible plan progress.

Verse of the Day is available from the main toolbar and its overflow menu. It previews the bundled passage for the current date with the selected translation, falling back to the selected Study Bible if that passage cannot be loaded. After that preview closes for the first time, Lux asks whether to add a daily reminder. It never asks again after a response or after a reminder is removed. Verse of the Day reminders use the current selected translation with that per-passage fallback. The schedule and bundled source passages work offline, while online translations use cached text when available and otherwise require a connection. Lux schedules a rolling fourteen-day set of dated local notifications so each notification contains that day's actual verse and opens that originally scheduled date when tapped.

Bible plan reminders are also scheduled as dated local notifications. Completing a plan day cancels any remaining reminder for that local date and schedules the next reminder no earlier than the following day.

Saving any reminder asks for notification permission only when needed. If app notifications are disabled, Lux directs the user to system settings and preserves all reminder settings. Android manages Verse of the Day and Bible Plan Reminders through separate channels: a disabled channel affects only its own controls and points to system notification settings, while the other reminder type remains available. Lux reconciles saved schedules after a setting change or restart without clearing saved reminder choices.

## Widgets

Lux offers a Verse of the Day home screen widget on iOS and Android. It shows the passage for the current date with the same translation and Study Bible fallback the preview and the reminders use. Tapping it opens Lux and previews that date's passage, the same destination a Verse of the Day notification opens. That preview can send the user into the reader at the passage, so a widget or notification tap is a way into the text rather than a dead end.

On iOS the widget comes in the small, medium, and large Home Screen sizes, which are also the sizes StandBy displays; the larger sizes show more of the passage and label it as the Verse of the Day. On Android it is one resizable widget, four cells by two by default, whose passage grows into whatever space it is given. There is no Lock Screen widget on either platform.

Lux precomputes a rolling fourteen days of verses whenever it is opened or resumed, so the widget changes on its own each day and keeps working offline. If Lux is not opened for longer than that, the widget asks to be opened rather than showing a stale verse. Adding, removing, and arranging the widget is handled by the system, not by a setting inside Lux. On Android each widget also has its own settings screen, offered when it is added and from the launcher's widget settings afterward, where the user picks an Auto, Light, or Dark background and its opacity from fully opaque down to fully transparent, previewed over their wallpaper. iOS has no such setting, since the system's own tinted and clear Home Screen styles cover it.

## Privacy and Analytics

Lux measures visits to its main pages and a small set of prominent actions: starting audio playback, starting a plan, completing a plan day, opening an externally supplied plan file, searching, sharing verses, opening a shared passage link, opening a plan link, opening Verse of the Day, opening the Verse of the Day widget, opening a local notification, changing toolbar configuration, opening a community link, pressing Rate Lux, requesting the native review prompt, opening What's New, and starting, completing, or skipping onboarding, including which checklist and which step was completed or skipped. These events contain no user-created content or dynamic identifiers from the app.

On Android, Lux measures the general campaign source that led to installation through Google Play Install Referrer. The website maps compact, fixed social-profile and boosted-post source codes to aggregate campaign values, reports website traffic and store navigation through Google Analytics, and passes the same values to Google Play. When a shared verse link opens the website instead of Lux, Android visitors are sent to the passage in Lux when it is installed and to Google Play otherwise. iPhone and iPad visitors see Safari's app banner, which offers to open the passage in Lux or get it, along with an App Store button, and desktop visitors see both store buttons. The store links use a fixed passage-share campaign, so installs from shared verse links are attributed on Google Play and the App Store. Wherever the website shows both store buttons on a computer, including shared verse links, it also shows a QR code to scan with a phone. The code opens `luxbible.app/get?s=qr`, which sends a phone straight to its store with a desktop QR campaign, so installs that started on a computer can be told apart from store search. These values identify a marketing source such as Facebook or TikTok, not a person or social-media account.

Lux counts distinct active days locally. After three active days, it makes a native app-review request after the user finishes viewing a study action, completes a Bible plan day, or creates an annotation, and it repeats the request at most once every 120 days. The platform decides whether to display the native prompt.

## Bible Library

### Offline Bibles

- BSB: Berean Standard Bible and the default English Bible
- MSB: Majority Standard Bible, the BSB with a New Testament translated from the Byzantine Majority Text
- CSB: Christian Standard Bible
- KJV: King James Version
- ASV: American Standard Version
- WEB: World English Bible Classic
- YLT: Young's Literal Translation
- SV: Statenvertaling in Dutch, in the 1888 edition
- OV: OpenVertaling, the Statenvertaling in modern Dutch, with section headings and Jesus's words in red in the Gospels
- NLD1939: Petrus Canisiusvertaling 1939 in Dutch
- LSG: Louis Segond 1910 in French, with section headings and Jesus's words in red
- FOB: Ostervald 1744 in French
- FMAR: Bible David Martin 1744 in French
- RVG: Reina Valera Gómez 2010 in Spanish
- ELB1905: Unrevidierte Elberfelder 1905 in German
- LUT1912: Lutherbibel 1912 in German
- SYNO: Синодальный перевод 1876 in Russian
- ULB: Tagalog Unlocked Literal Bible
- LXX: Septuagint, Rahlfs
- TR: Textus Receptus, Stephens 1550
- BYZ: Robinson-Pierpont Byzantine Textform 2005
- SR: Statistical Restoration Greek New Testament
- OSHB: Open Scriptures Hebrew Bible

### Online Bibles

- AMP: Amplified Bible
- NASB95
- NIV
- NLT
- NKJV
- NRT: Новый русский перевод 2010 in Russian
- HTB: Het Boek 2007 in Dutch
- HFA: Hoffnung für alle in German
- NTR: Noua Traducere Românească 2021 in Romanian
- TSI: Terjemahan Sederhana Indonesia in Indonesian, which doesn't include 1 and 2 Chronicles, Jeremiah, or Ezekiel

When the selected Bible doesn't include the current book, the reader shows the user's most-recent Study Bible for it with a message naming the missing book.

Online chapters are cached on the device after they are loaded. A cached chapter remains available without a
connection for fourteen days, after which Lux requires a connection to load it again.

### Bible Selection and Compare Management

The Bible selector shows every available Bible grouped by language, with up to five recently used Bibles at the top. The device's language comes first, followed by the other languages in alphabetical order by English name. Each Bible is listed by its full name and publisher, with its abbreviation in front.
Recent Bibles can be removed from that list without removing the translation from Lux. Below the full list, a tile
invites users to join Lux's Discord to propose a translation that isn't yet available.

The Compare settings page lets users:

- Add or remove Bibles from Compare
- Reorder Bibles in Compare
- Open Bible details
- See whether a Bible is online or offline
- See whether a Bible covers the whole Bible or only one testament
- See supported features such as study data, red letters, headings, paragraphs, and footnotes
- Review copyright information where applicable

At least one Bible must remain in Compare. Its order controls the temporary Compare sheet and the translation picker
shown when adding a Compare study panel. Both of those sheets link to Compare settings and update after changes.

For a new or uncustomized Compare list, English includes BSB followed by the other English Bibles, matching the existing
default order. Dutch includes SV, OV, the other Dutch Bibles, and then BSB. German includes HFA, ELB1905, LUT1912, and then BSB. Russian includes NRT followed by BSB. Changing
the app language updates this language-based default list only while the user has not customized Compare. It does not
change the currently selected translation.

BSB and KJV are the two study Bibles. LXX and OSHB contain the Old Testament, while TR, BYZ, and SR contain the New Testament.

## Reading Experience

### Display

Lux supports:

- Light, dark, and system appearance
- System accessibility text sizing for interface text, clamped to Lux's designed minimum size
- Selectable reading fonts, including OpenDyslexic
- Seven font size and spacing levels from Extra Tiny through Extra Huge
- Independent Greek and Hebrew font size and spacing overrides
- Red-letter display for supported translations
- Native, native plus synthetic, or no section headings
- Optional verse numbers
- Paragraph or verse-by-verse layout
- Optional footnote markers
- Annotation markers within the text or in the margin
- Psalm superscriptions and other supported section types

Bible text uses the closest Lux reading size to the system accessibility text size by default. Users can override it with one of seven independent font size and spacing levels. Lux controls the final Bible text size so its layout, selection, and annotations stay aligned.

Users can pinch Bible text with two fingers to change its font size and spacing.

Theme & Layout pins a preview of John 9:35 in BSB below its app bar. It always uses BSB so its section heading, red letters, and footnote marker can show whichever translation is selected, and it updates as the text and layout settings change. Instead of the user's own annotations, it shows a sample annotation with a note on the phrase "He found the man" so Annotations in Margin has a visible effect. The preview can't be tapped, so the sample annotation can't be opened or edited. The preview is hidden when the screen is 500 points tall or less, such as a phone in landscape, so it can't crowd out the settings.

KJV, ASV, WEB, and YLT can use section headings synthetically inserted from BSB. Footnote markers open their content without leaving the passage.

Some translations, such as HFA, combine neighboring verses into one verse bridge when the original sentence can't be split naturally. Lux shows the bridge once with a range label such as 3-4. A highlight, annotation marker, passage preview, or navigation target on any verse in the bridge applies to the whole bridge, so Romans 1:4 in HFA opens and highlights its 3-4 bridge. Tapping a bridge selects every verse in it, so copying, sharing, or annotating it uses the full range, and tapping it again deselects all of it.

### Immersive Reading

The Bible remains the primary screen. Toolbars move out of the way while scrolling down and return when scrolling up.

Users can:

- Swipe the Bible left or right to change chapters
- Tap a verse to select it
- Tap additional verses to extend a verse selection
- Long-press a word or number to select it
- Continue dragging after a long-press to select a phrase
- Copy verses or selected text, quoted with the reference and translation. Online translations always include them. For local translations they are on by default, and the choices made in the copy sheet opened by the Edit action are saved and reused for later copies
- Share a link to selected verses from the verse toolbar

Opening a shared passage link returns to the Bible page, closing any pages above it, then selects and scrolls to the linked verses.

## Navigation

Tapping the main toolbar opens the reference navigation page. Its settings button opens Navigation settings, which are also on the More page.

### Book

- Lists all Bible books in Old Testament and New Testament sections
- Shows books as a list of full names or a grid of short abbreviations, following the Navigation settings layout
- Accepts typed filtering and fuzzy matching
- Advances to Chapter when a typed book is disambiguated and followed by a space

### Chapter

- Lists the chapters available for the selected book, as a list or a grid of chapter numbers following the Navigation settings layout
- Accepts numeric filtering
- Opens the selected chapter by tap or keyboard submission
- Advances to Verse when a valid typed chapter is followed by a space

### Verse

- Lists the verses available for the selected chapter
- Accepts a verse number or verse range, such as 12-15
- Opens and selects every chosen verse by tap or keyboard submission
- Returns to chapter or book navigation when either earlier field is selected

### Translation

- Opens a selector containing every available Bible, grouped by language, with recent Bibles first
- Changes the current Bible without leaving navigation

### Recents and Bookmarks

The navigation page displays:

- Bookmarked chapters
- Up to 20 other recent reading positions, starting with the five most recent and a Show More link for the rest

Recent positions can be removed individually. Recents can be hidden in Navigation settings without clearing the history.

### Keyboard

By default the keyboard opens with the book field focused. Turning off Open Keyboard in Navigation settings leaves the keyboard closed until a field is tapped, and scrolling back up does not reopen it, so books and chapters can be picked by tapping alone.

### In-Session Undo and Redo

- Swipe right on the main toolbar to go back through hard navigation.
- Swipe left on the main toolbar to go forward again.

This history includes navigation from chapter search, search results, cross-references, commentary links, dictionary links, lexicon links, reading plans, and similar passage navigation. It preserves scroll position where available and resets the redo stack after new navigation.

## Contextual Toolbars

Lux has three configurable toolbar contexts. Each toolbar has pinned shortcuts, an overflow menu, and a configurable long-press shortcut.

Toolbar presets configure all three contexts at once:

- Reader
- Note-taker
- Studier

Applying a preset replaces the current shortcuts. Users can customize each toolbar afterward.

### Main Toolbar

The main toolbar appears when no Bible selection is active. Available shortcuts are:

- Audio
- Bookmark
- Study
- Verse of the Day
- Compare
- Interlinear
- Commentary
- Cross References
- Linked Resources
- Add Study Panel
- Switch Bible
- Search
- Resources
- People
- Themes
- Dictionary
- Maps
- Videos
- Creeds & Confessions
- Lexicon
- Bible Plans
- Theme & Layout

The main overflow menu provides Audio, Bookmark, Study, Verse of the Day, Bible Plans, and More. More opens app customization, content, settings, and community links. Verse of the Day previews the bundled passage for the current date using the selected translation, falling back to the selected Study Bible if its text cannot be loaded. The preview can be moved into the main Bible.

More > Help > Report a Problem offers Discord as the recommended support channel and email support at support@luxbible.app.

### Verse Selection Toolbar

The verse toolbar appears after one or more verses are selected. Available shortcuts are:

- Study
- Compare
- Interlinear
- Commentary
- Cross References
- Linked Resources
- Annotate
- Highlight
- Share
- Copy

The verse overflow menu always provides Annotate, Study, Share, and Copy. Share sends an `app.luxbible.app` link to the selected verses through the platform share sheet.

Long-pressing an existing verse selection invokes the configured verse-selection long-press action.

Verse selection settings offer Select Whole Highlight, which makes tapping a highlighted verse select every verse in that highlight, and Range Selection, which makes tapping a second verse select every verse between it and the first. Transparent styles draw no highlight, so Select Whole Highlight ignores them.

### Text Selection Toolbar

The text toolbar appears after a word or phrase is selected. Available shortcuts are:

- Annotate
- Highlight
- Interlinear
- Search
- Copy

The Search shortcut opens search with the selected text and immediately runs it. Text-selection Interlinear is available when reading BSB or KJV.

Long-pressing an existing text selection invokes the configured text-selection long-press action.

The text selection setting Select Whole Highlight makes long-pressing a highlighted word select the entire highlight. Like verse selection, it ignores transparent styles.

## Study Menu

The Study action groups:

- Compare
- Interlinear
- Commentary
- Cross References
- Linked Resources

These tools can be opened as temporary bottom sheets. Supported tools can also be pinned into a persistent study panel.
Temporary study sheets opened from the main Bible reader provide a pin action that closes the sheet and opens the
corresponding persistent panel. Compare offers the action for each translation, while Interlinear and Commentary
preserve the direction or resource currently selected in the sheet. When a panel is pinned from a verse selection, Lux
clears the selection and scrolls its verses into view after the panel changes the reading area. The same pin actions
are available while reading a Bible plan.

Opening a tool from the Study sheet slides it in within the same sheet, which resizes to fit, and breadcrumbs at the
top, such as Study › Commentary, lead back to it. The breadcrumbs continue into sheets opened from a tool, such as a
word in Interlinear or an article in Linked Resources or Commentary. Tools opened directly from a toolbar shortcut start
their own breadcrumbs. The back button, Android's back gesture, and on iOS a swipe from the sheet's left edge go back one
step; tapping an earlier breadcrumb goes straight back to it. Earlier sheets keep their scroll position and tab, and
tapping outside or dragging the sheet down closes all of them at once.

## Compare

Compare displays the selected chapter, verses, or passage in every configured Compare Bible, in the order configured
on the Compare settings page.

- Local and online Bibles are supported.
- Testament-limited Bibles and Bibles missing individual books show an unavailable message for passages they do not contain.
- A Compare study panel pins one selected parallel Bible beside the reading text and links their chapter scrolling.

## Interlinear

Interlinear provides a lexical breakdown based on BSB or KJV.

It can show:

- The translated word or phrase
- Its Greek or Hebrew inflection
- Transliteration
- Strong's number
- Morphology
- The original word order

Users can switch between forward and reverse interlinear direction. Tapping a Strong's entry opens its lexical details and usage.

Entry points include:

- Main toolbar for the current chapter
- Verse toolbar for selected verses
- Text toolbar for a selected word or phrase in BSB or KJV
- Interlinear study panel

When a non-study Bible is active, chapter and verse interlinear use the user's most recently selected BSB or KJV study Bible.

## Commentary

Lux bundles:

- Tyndale Study Notes (first in the default order; written for the NLT, which its description says)
- Matthew Henry
- John Calvin
- Jamieson-Fausset-Brown

Commentary can be opened for a chapter or verse selection. It also includes available book introductions, including
Tyndale's book introductions and Calvin's book-level Argument material.
At verse 1 of a book's first chapter, Tyndale shows a short "{book} at a Glance" section before its "Intro to {book}"
section, listing the book's purpose, author, date, and setting. Each has its own header.
Tyndale's verse notes can cover a verse or a passage, and a passage note is listed before the notes inside it. A note
that covers a wider passage than its heading shows keeps that passage as a short italic line above its text.
Existing users with a saved commentary list get Tyndale added at the end.
Matthew Henry includes its available chapter outlines before the verse commentary.
Commentary formatting preserves source distinctions such as headings, quotations, poetry, attribution lines, and
tables. Selecting an item in a chapter outline scrolls both the commentary and Bible directly to that passage.

Users can:

- Choose which commentaries are active
- Reorder active commentaries
- Swipe between commentaries in the temporary sheet
- Pin a specific commentary as a study panel
- Keep a Commentary study panel aligned with the top visible verse while scrolling either surface. Scrolling the
  commentary moves the Bible as soon as the next section starts pushing the pinned header up. Scrolling the Bible
  moves the commentary to the last section covering the top verse, so a passage note gives way to the verse notes
  inside it, while verse 1 still returns to the top of the commentary
- Move directly between adjacent Commentary headings from each sticky header, in both the sheet and the study panel
- Open Scripture links in commentary as passage previews
- Select and copy commentary text, across paragraphs within a section
- Open the profiles and theme notes that Tyndale's study notes refer to, such as "See 'Blessing' Theme Note", as
  articles. Going back to the Commentary sheet returns to the commentary that was selected

## Cross References

Cross-references are powered by OpenBible data.

- Available for a chapter or verse selection
- Results are combined and ranked for multi-verse selections
- Tapping a result opens a passage preview without changing the main Bible
- The preview can be moved into the main Bible when the user wants to continue there
- Cross-references can be pinned as a study panel

When an online Bible is active, cross-reference previews use the user's study Bible to avoid repeated online requests.

## Linked Resources

Linked Resources lists the resources whose passages overlap a chapter or verse selection. It currently includes
Tyndale Study Notes' people profiles and theme articles, the Tyndale Open Bible Dictionary's maps and entries,
BibleProject's videos, and the questions and sections of the creeds, confessions, and catechisms that cite the passage
as a Scripture proof.

- An article is linked when its main passage or any of its passages for further study overlaps the selection, a
  dictionary entry when any Scripture it cites does, a map when any passage it illustrates does, a video when any
  passage it explains does, and a creed question or section when any of its Scripture proofs does, including passages
  that span several chapters
- Results are grouped into People Profiles, Themes, Dictionary, Maps, Videos, and Creeds & Confessions, in the order
  set on the Linked Resources settings page, and a group without results is hidden. Each group's header stays pinned
  while its results scroll
- Within a group, items whose overlapping passage is narrowest come first, then items are ordered by title. Creeds &
  Confessions instead lists documents by year and each document's questions or sections in their own order
- Each article and dictionary entry shows its title and the start of its first paragraph, each map shows a thumbnail
  and its title, and each video shows its artwork, title, and length
- Tapping a result opens the full article, where Scripture links open passage previews. Its passages for further
  study, starting with the article's main passage, show their reference and the first two lines of their text, and
  each opens a passage preview. Like Cross References, they use the study Bible when an online Bible is active, and a
  banner names it until the user dismisses its explanation. The article's text can be selected and copied across
  paragraphs, while map cards stay tappable
- Opening a dictionary entry or related article from an article slides it in over the open article, and breadcrumbs
  at the top lead back to earlier ones. An article's related tile hides articles already open beneath it, so related
  links never cycle back
- Tapping a map opens the map viewer, and tapping a video opens the video player
- Each creed result shows the document and its citation, such as "Heidelberg Catechism Q. 1", with the question or
  the start of the section, and opens the item in a sheet with the same collapsed Scripture Proofs tile as the page.
  The sheet uses the same heading as the full page, and its header button opens the full document scrolled to that item
- A message appears when nothing is linked
- Linked Resources can be pinned as a study panel
- The sheet's menu button offers Customize Linked Resources, which opens the settings page below, and Pin as Study Panel
  wherever pinning is available

More > Customize > Linked Resources lists the six resource kinds with drag handles. Dragging one changes the order of
the groups in Linked Resources and of the matching entries in the Resources menu. The default order is the one listed
above. Resource kinds added in a later version appear at the end of a customized order.

## Search

Search supports words, ordered phrases, displayed numbers such as `5,233`, and Strong's numbers such as `H2452`.
Numeric formatting is matched exactly, so `5,233` and `5233` are different search terms.

### Scope

- A local active Bible is searched directly.
- When an online Bible is active, the user's most recently selected BSB or KJV study Bible is searched.
- Strong's-number searches use the study Bible.
- Search does not search multiple Bibles simultaneously.

### Filters

Search can be limited to:

- Old Testament
- New Testament
- The current book
- One or more selected books

Testament checkboxes reflect full coverage of their books. Toggling a testament adds or removes its books; partial coverage leaves it unchecked. Clearing all locations searches the entire Bible.

Word matching can use one of three modes:

- Whole Word finds only complete words and is the default.
- Start of Word finds words that begin with each search term.
- Part of Word finds words that contain each search term anywhere.

The selection applies while the Search page remains open. Opening Search again starts with Whole Word.

For phrase searches, the selected mode applies to every term while the matching words remain adjacent and in order.
Strong's-number searches remain exact and do not use word matching.

### Results

- Matching text or Strong's occurrences are emphasized.
- A matching Strong's entry appears above Strong's search results.
- Dictionary entries whose title matches the search, ignoring a qualifier such as "(Place)", appear above word-search results.
- Tapping a result opens a passage preview.
- The preview can be moved into the main Bible.
- The five most recent search queries are retained and can be removed individually.

Search can be opened from the main toolbar or prefilled from a text selection.

## Resources

The Resources action opens the Lexicon, followed by the other resources in the order set on the Linked Resources
settings page. When opened from the main toolbar's Study sheet, it shows Study › Resources breadcrumbs that lead back:

### Lexicon

- Strong's Greek and Hebrew entries
- Search by Strong's number
- Greek or Hebrew language filtering
- Definitions, derivations, related words, and available verse usage
- Select and copy a definition, biblical usage, or derivation
- Scripture navigation from word usage

### People Profiles

- Tyndale Study Notes' profiles of people in the Bible
- Alphabetical browsing
- Search where each typed word matches the start of any word in a name, in any order
- Each profile opens the same article view as Linked Resources
- A profile that has a matching dictionary entry starts with a tile linking to it, described as the full entry with
  more background and detail. A profile of several people or nations, such as Moab and Ammon, links to each entry

### Themes

- Tyndale Study Notes' theme articles
- Alphabetical browsing
- Search where each typed word matches the start of any word in a title, in any order
- Each theme opens the same article view as Linked Resources
- A theme whose subject has its own dictionary entry, such as The Fall, starts with a tile linking to it

### Dictionary

- The Tyndale Open Bible Dictionary's articles on people, places, books of the Bible, and topics
- Alphabetical browsing
- Search where each typed word matches the start of any word in a title, in any order
- Each entry opens the same article view as People Profiles and Themes, with its text boxes, charts, and maps shown inline
- An article with at least two headings, such as Paul, the Apostle, has a Contents button in its header. It lists the
  headings, with subheadings indented, marks the section currently at the top, and jumps to the chosen heading with a
  little space above it. Tyndale's own Preview outlines of an entry's sections are left out in favor of Contents
- An entry that covers the same subject as a Tyndale Study Notes profile or theme article starts with a tile linking
  to each one, described as a shorter overview with passages for further study
- Scripture links open passage previews that can navigate to the Bible, and cross-references open the linked entry

### Maps

- The Tyndale Open Bible Dictionary's 70 maps of journeys, battles, regions, and each book's key places
- Listed in Bible order by the first passage each map illustrates, with a thumbnail and title
- Search where each typed word matches the start of any word in a title, in any order
- Tapping a map opens a full-screen viewer that can be pinch-zoomed, with the map's title and caption below it
- Maps stay on a light background in dark mode

### Videos

- 264 of BibleProject's animated videos, in English only: book overviews, series such as Torah, Luke-Acts, and the
  Sermon on the Mount, visual commentaries on single passages, biblical themes, word studies, How to Read the Bible,
  and the Deuterocanon / Apocrypha. BibleProject's Streetlights remixes, which repeat other videos, are not included
- Grouped into BibleProject's collections, in BibleProject's own order, each video with its artwork, title, and length
- Search where each typed word matches the start of any word in a title, in any order
- Tapping a video opens a player that starts playing once the video loads. It uses the platform's style of video
  controls, Cupertino on iOS and Material on Android, with play/pause, a scrubber, mute, playback speed, and
  fullscreen. iOS adds buttons to skip fifteen seconds, and Android skips ten seconds on a double tap. Fullscreen turns
  the screen to landscape and keeps it awake
- Turning a phone sideways opens fullscreen. Leaving fullscreen while the phone is still sideways stays on the page,
  where the player's height is capped so the title stays in view, as it is on iPad
- Starting a video pauses the Audio Bible. Leaving the app pauses the video, and it resumes on return if it was
  playing
- Below the player are the title, BibleProject's attribution with a link to the video's page on bibleproject.com, and
  the passages the video explains. Each passage shows its reference and the first two lines of its text and opens a
  passage preview that can navigate to the Bible
- Videos stream from BibleProject and require an internet connection. A video that fails to load shows a connection
  message, and reopening the video tries again
- The Deuterocanon / Apocrypha videos and the general How to Read the Bible videos, such as Plot and Poetry, have no
  linked passages, so they appear here but never in Linked Resources

### Creeds & Confessions

- 35 public-domain creeds, confessions, and catechisms, from the early church rules of faith and ecumenical creeds
  through the Reformation confessions, the Westminster Standards, and Baptist catechisms
- A document appears in the app language when Lux has a public-domain translation from a reliable digital
  transcription, and in English otherwise. German has Ignatius' Creed and the rules of faith of Irenaeus and
  Tertullian, from the Bibliothek der Kirchenväter. Russian has the Nicene Creed and the Chalcedonian Definition, from
  the Kazan Theological Academy's translation of the council acts. The Russian Nicene Creed is the Eastern text,
  without "and the Son". Dutch has the Heidelberg Catechism, the Belgic Confession, the Canons of Dort, and the
  Apostles' Creed in their traditional wording with modern spelling, from Belijdenis.nu. A translated document keeps
  the English document's Scripture proofs, and its title, authors, text, and search follow the app language
- Grouped into Creeds, Confessions, and Catechisms, each with a one-line description of that kind of document, and each
  listed in order of its year with its year and authors
- Search where each typed word matches the start of any word in a title, in any order
- A creed opens as a single page of text
- A creed's text, or each question, article, or section of a confession or catechism, can be selected and copied
- A confession or catechism shows its full text, with a sticky header above each question, article, or section. In a
  document with chapters, such as the Westminster Confession, the chapter header stays pinned with the section header
  below it
- When the document has Scripture proofs, a collapsed Scripture Proofs tile follows each item's text. Expanding it
  lists each proof's reference and the first two lines of its text, and each opens a passage preview. Like Cross
  References, proofs use the study Bible when an online Bible is active
- A more button in the document's header opens a menu with About, which shows a dialog with its kind (with that kind's
  description), year, and authors when known, and, for a translation, its source. For confessions and catechisms, the menu also has Contents, which lists
  each chapter (or each question, article, or section when the document has no chapters), marks the one currently at
  the top, and jumps to the chosen one
- The Apostles' Creed uses its traditional wording ("he descended into hell")

Each resource, plus the Lexicon, is also available as an independent main-toolbar shortcut.

## Study Panels

Study panels stay visible while the user reads. Most show the currently visible verses or active selection.

Compare and Commentary panels are linked reading surfaces. They show the entire current chapter and remain aligned to
the top visible verse in the main Bible. Scrolling either the Bible or a linked panel moves the other surface to the
corresponding verse. Commentary book summaries, book introductions, and chapter outlines remain at verse 1 until verse-linked
commentary reaches the top of the panel.

Available panel types are:

- Compare with a selected Bible
- Forward or reverse Interlinear
- A selected Commentary
- Cross References
- Linked Resources
- Notes from visible annotations

Choosing Compare, Interlinear, or Commentary when adding a panel slides in a picker for its Bible, direction, or
resource within the same sheet, and breadcrumbs such as Study › Study Panel › Compare lead back.

Users can:

- Open multiple panels
- Swipe between panels
- Swap an Interlinear panel's direction or a Commentary panel's resource
- Open the Linked Resources settings page from a Linked Resources panel
- Close panels individually
- Resize bottom panels
- Keep panels open across navigation and app sessions

On narrow layouts, panels dock below the Bible. On wide layouts, they appear to its right. The onboarding checklist and Audio Bible use the same swipeable panel area.

The focused Bible plan reading page shows the same study panels, sharing their list, order, selected panel, and bottom panel height with the main Bible reader. Study panels stay within the assigned passage: Compare shows only that passage in the other translation, Commentary shows only the sections that cover it (with the book's summary and introduction only when it starts at the book's first verse), and the linked panels are titled with the passage rather than its chapter. The plan's audio panel takes the Audio Bible's place in the panel area, and the onboarding checklist is not shown there. The Study Notes and Reflection Question tabs hide the panel area, including the audio panel, and it comes back with the same panels when a passage tab is selected again.

Each onboarding checklist ends with an invitation to join the Lux Discord community, where users can ask questions, share feedback, and meet other users. Completing the last checklist step scrolls the panel to the bottom.

## Audio Bible

Audio is available for BSB, KJV, NASB95, NIV, HTB, HFA, NTR, and NRT and requires an internet connection. Each Bible has one recording. The recording's copyright or public domain notice is shown below the controls, and tapping it opens the full notice.

It supports:

- Streaming the current chapter
- Play and pause
- Ten-second rewind and fast-forward
- Scrubbing within the chapter
- Verse previews while scrubbing
- Passage scrolling to the selected verse after scrubbing
- Playback speeds of 0.7x, 1x, 1.2x, 1.5x, 1.7x, and 2x
- Sleep timers
- Background playback
- System and notification playback controls
- Persisted playback preferences
- Verse-by-verse follow along with automatic scrolling and animated emphasis during playback
- Restarting the current passage when switching between audio-enabled Bibles

Verse 1 is emphasized during chapter introductions, and each later verse receives emphasis 300 milliseconds before its recorded start.

Manually scrolling the passage or selecting a verse or text pauses playback. Tapping a verse only selects it and never moves the playhead, so scrubbing is the only way to jump to a verse. Releasing the scrubber starts from the beginning of the verse it lands on, and landing in a chapter introduction starts from the beginning of the introduction. Starting playback clears the current selection. Resuming continues from exactly where playback was paused. Starting or resuming playback scrolls the passage back to the verse being read.

When the current Bible has no audio, Lux offers to switch to the user's most recently selected audio-enabled Bible.

## Annotations

Annotations can be attached to:

- One or more whole verses
- A selected word or phrase

Each annotation has:

- A highlight style
- An optional note
- An optional notebook
- An optional Bible plan day
- Its creation time

An annotation created while reading a Bible plan day, including from a passage preview opened there, is linked to that day of the user's current run of the plan. Editing an annotation keeps its existing link.

### Highlight Styles

Styles support:

- Color highlights
- Outline boxes
- Straight underlines
- Dashed underlines
- Double underlines
- Squiggly underlines
- Transparent styles, which draw nothing on the text and show only a marker
- Custom labels
- An optional icon
- Reordering

Users can create, edit, reorder, and remove styles. A style is its color, type, and icon together, so two styles can share a color and type as long as their icons differ. When changing any of those, or deleting a style, Lux lets the user decide how existing annotations should be handled. A style's preview shows its icon, or the letter A when it has none. A transparent style's preview draws its icon in the style's color.

The Create Style and Edit Style sheet has a label, a row of colors, a row of style types shown on the letter A, and an icon grid, all tinted with the chosen color. The "no icon" choice shows the note icon, since that is the marker an annotation without an icon shows in the passage. A preview above the Save button applies the style to "wept" in John 11:35 (BSB) as an annotation with a note.

In passages, an annotation with a note, or with a transparent style, shows a note icon before it, in its highlight color. An annotation whose style has an icon shows that icon instead, whether or not it has a note. When several annotations start at the same place, their icons share one marker: up to three tiny icons in a triangle, plus a "+X" badge for the rest. Tapping a marker lists every annotation there, and one without a note reads "No Note" until the user edits it to add one. While verses are selected, word and phrase annotations dim along with their marker icons, and while text is selected, verse annotations and their marker icons dim.

Annotations in Margin, under Layout in Theme & Layout, moves annotation markers out of the text into a column on its right, including for right-to-left text, level with the line each annotation starts on. Markers on the same line or on lines too close together merge into one cluster. The setting applies everywhere passages appear, including previews, the compare sheet, and study panels. Footnote markers always stay within the text.

The Annotate sheet's style row ends with Manage Styles, which opens the Highlight Styles page. If the selected style was edited or deleted there, the sheet moves the selection to the style now in its place.

The quick Highlight shortcut applies the most recently used style and notebook. A success message offers immediate editing without leaving the passage.

### Notebooks

Users can:

- Create named, colored notebooks
- Reorder notebooks
- Hide or show a notebook's annotations in the Bible, including Default's
- Browse the annotations in a notebook
- Move annotations between notebooks
- Share or download any notebook, including Default, as a portable `.lxn` file
- Import a `.lxn` file as a new notebook or merge it into an existing one

Annotations without an assigned notebook belong to the permanent Default notebook, which shows a lock beside its name and is always listed, even when the user has no other notebooks. When deleting a notebook, its annotations can be deleted or retained in Default. Default's menu offers Hide or Show, Share, and Download, while other notebooks add Edit and Delete.

A `.lxn` file holds the notebook's name, color, ID, every annotation's selection, style, and note, and labels for the highlight styles those annotations use. The Share and Download descriptions say that notes are included. Default exports under its name in the exporter's language and without an ID. Exports leave out annotation times and plan days.

Users import a `.lxn` file by opening it from another app, sharing it to Lux, or choosing Import Notebook from the menu at the top of Your Notebooks, its only item. The first sheet previews the file's notebook name, color, and annotation count, then lists New Notebook followed by every existing notebook and Default. When the file's ID matches an existing notebook, that notebook is selected; otherwise New Notebook is selected. The button reads Preview X Changes, where a new notebook, each new highlight style, and each new annotation count as one change, and it is disabled as No New Changes when there is nothing to add. An annotation is new unless one with the same selection, style, and note already exists in any notebook. A highlight style is new when a new annotation uses it and the user doesn't have it. The preview sheet, reached with a back button and breadcrumbs, shows the notebook tagged New or Base, any New Highlight Styles, and the incoming annotations under Annotations or New Annotations in canonical order. Import adds them and confirms with a message. Merging never changes the existing notebook's name or color. Imported annotations are dated to the import, and a new notebook keeps the file's ID unless another notebook already uses it. An invalid file fails as a whole with a short message.

### Annotation Management

The Annotations page supports:

- Sorting by most recent or canonical location
- Filtering by notebook
- Filtering by highlight style
- Filtering to annotations with or without notes
- Filtering by testament or one or more books
- Editing and deleting annotations
- Opening an annotation in a passage preview
- Moving the preview into the main Bible

Annotation notes are visible from the Bible and can be edited directly. Note text is not currently searchable.

## Bookmarks

Users can:

- Bookmark chapters
- Give bookmarks a custom name and color
- Open bookmarks from navigation
- Reorder bookmarks
- Edit or delete bookmarks

A bookmark can follow the user's reading position as they move between adjacent chapters. Bookmark folders and tags are not available.

## Bible Reading Plans

Lux includes multiple reading plans from several sources and supports locally stored custom plans.
The Through the Bible plan reads from Genesis to Revelation in canonical order. The Old and New Testament plan follows both testaments together in canonical order, while Historically Blended places related books and passages near their historical settings.

### Advent

Advent is a seasonal plan curated by Lux for Advent 2026. It follows liturgical Advent, from the first Sunday of Advent through Christmas Day (Nov 29 to Dec 25, 2026, 27 days), following the people who waited for, welcomed, or responded to the promised Savior. The final six days study the work of the Father, Son, and Holy Spirit, ending with reflection on the Spirit’s work today. It is listed with the other included plans all year starting Nov 15, 2026, when it's first promoted. Before then it's hidden from Start A Bible Plan so the release can ship quietly, but its plan link still opens it. Its source is shown as Lux. Its list item and plan details carry a tag next to the title with the date Advent starts, or the date it ends once Advent has begun. After Christmas 2026 the plan stays listed without the tag. Because Advent's length changes every year, a later season would need its own plan.

Each day has English Study Notes and a Reflection Question. These are ordinary `.lxbp` day fields, so any plan can have them and they behave the same way. Sharing or downloading Advent includes them, though a shared copy imports as a custom plan without the night scene, banner, or season tag. On the plan card, the day's title heads its list, followed by its passages, Study Notes, and Reflection Question, each with a checkbox. The day is complete once all of them are. In the reading page they're tabs after the passages, and Next moves through them in order.

The Study Notes tab shows the day's title and notes, with text that scales with the Bible text size setting. Go Deeper links to a verse from the assigned reading and explains a Hebrew or Greek word in context. Tapping the word opens that exact word from the BSB with its inflected form, morphology, and Strong's entry, whichever study Bible is selected. The sheet's concordance, and any related entries opened from it, also use the BSB. Keep Exploring links to optional resources where available: public-domain creeds, confessions, and catechism questions, selected bundled commentaries, dictionary entries, people profiles, themes, and BibleProject videos. Scripture links open passage previews, commentary and confession links open the cited section, and video links open the video's page in Lux, which streams and needs a connection. Like a passage, the notes are completed when leaving the tab once their end has appeared on screen.

The Reflection Question tab shows each of the day's questions above its own text field, with a note under the last field that answers are saved only on the device, in the singular when there is one question. Advent has one question a day, but a plan file can give a day several. Answers save as they're typed and stay with the plan's run. Typing in any field completes the reflection, and clearing the text afterward leaves it complete. While the keyboard is open, the tab's content and toolbar sit above it, and switching to another tab closes the keyboard. While Advent is underway (Nov 29 to Dec 25, 2026), a tile below the questions invites the reader to see how others are answering on Discord. Before or after the season, and in custom plans, including imported copies of Advent, the tile doesn't appear. The toolbar's Next or Done button completes the reflection. With every field empty, that skips it, as does checking it off on the plan card or tapping its selected tab. The first skip in a run asks whether to skip all reflection questions, with Skip All and Just This One. Skipping all hides the Reflection Question from every day of that run and completes any day that was only waiting on it. Reflection Questions in the plan's menu has a switch that turns them on or off without closing the menu. Turning them back on leaves already completed days complete.

The plan's thumbnail and card show a night scene over hills dotted with olive groves, with four candles. Completing the first reading of each week (days 1, 8, 15, and 22) lights another candle. Each completed day pans the view to the right and warms the sky toward dawn. A large Lux star hangs over the right of the scene, and near the end the silhouette of a stable comes into view beneath it. On the final day the sun rises behind the stable and its light hides the star. Sun rays fade in over the last week or so. The scene sits behind the card's title and progress bar, and the day tabs sit on its dark ground, in both light and dark themes. On the card, the thumbnail shows only the candles, since the scene is already behind it, and the view eases to the new day over a few seconds when the plans page is showing again. Stars twinkle, flames flicker, clouds drift and bob, and the sun's rays turn slowly. The motion stops when the system's reduce-motion setting is on.

From two weeks before Advent begins until Christmas Day, while the plan isn't already being followed, Advent's row at the top of the Start A Bible Plan list becomes a slim banner with the night scene behind its candles, title, and a countdown. It follows the filters like any other plan. Before Advent it shows unlit candles and the days until Advent begins. During Advent it lights one candle per Advent Sunday and counts the days until Christmas, while keeping the scene at night so the sunrise isn't revealed. On Christmas Day it shows the sunrise. Tapping it opens the same plan details as the plan's list item.

A plan link, such as `https://app.luxbible.app/plans/advent`, opens an included plan in Lux. It closes any open pages and goes to Bible Plans. If the plan isn't already being followed, it continues to Start A Bible Plan with that plan's details open, ready to start. The Advent in-app event on the App Store uses this link. Without Lux, the same address shows the plan's page on the website, with store links.

Users can:

- Filter available plans by Included or Custom source
- Filter plans by Old Testament, New Testament, whole-Bible, or mixed scope
- Review a plan's description, source, duration, and daily readings
- Manually create a named custom plan with one of six colors
- Choose one or more Bible books and a duration from 1 through 365 days to generate a balanced plan
- Narrow the book list by typing a book, testament, or whole-Bible name above the current selection summary
- Describe a plan, copy a compatible prompt into their own AI, and import the file or file contents it creates
- Import a portable `.lxbp` plan from a file or pasted file contents, then edit its name and selected color before reviewing it
- Open or share a `.lxbp` file from another app into Lux to begin importing it at the name and color step, followed by review. If a plan creation flow is already open, the opened file replaces it instead of stacking a second flow on top
- Add, reorder, move, or remove exact passages across as many as 365 reading and reflection days
- Open a passage preview by tapping a passage in the review step before creating a plan
- Remove a day's Study Notes or Reflection Question in the review step. They're listed after the day's passages and can't be opened there, and a day with a title shows it beneath its Day N heading
- Share or download included and custom plan definitions as portable `.lxbp` files, optionally with an active plan's progress and target end date
- Import a `.lxbp` file's progress to continue from it, or start fresh
- Delete inactive custom plans after confirmation
- Follow more than one plan at a time
- Choose a Relaxed or Paced pace for each run of a plan
- Review whether a Paced plan is on track, behind, or ahead, and catch up when behind
- Reorder active plans
- Open any previous or current day
- Review the annotations made while reading a day from a Review Day Annotations button below its passages, which opens them in a sheet
- Review every annotation from a plan run, grouped by day, from View All Plan Annotations in the plan's menu when the run has any
- Mark individual passages or review days complete
- Listen through a day's passages with automatic verse following and progress completion
- Adjust reading-plan audio speed or skip backward and forward by ten seconds
- Track progress for each plan
- Mark every day through the selected day complete and later days incomplete
- Set, edit, or delete a daily local notification reminder for each active plan
- Stop a plan, which moves its progress to the plan's history
- Finish a completed plan, which also moves it to the plan's history
- Review, resume, or delete past runs of a plan from its History

Book-and-duration plans preserve canonical order and include every canonical verse reference for the selected books exactly once. Workload balancing and natural boundaries come from the BSB data. When its numbering omits a verse that another translation can contain, the missing reference stays with the preceding available verse in that chapter. The initial duration scales with the selected books' chapter count, from at least one day through 365 days for the whole Bible. Daily workloads are balanced by verse count, preferring chapter, section, and meaningful paragraph boundaries within the balance window. Each generated passage stays within one chapter, nonadjacent selected books remain separate, and durations longer than the selected verse count end with Review & Reflect days.

Custom-plan names must contain non-whitespace text and be exactly unique, including case and surrounding whitespace, among included and custom plan names when leaving the naming step. New manual plans start with a unique numbered My Bible Plan suggestion. Generated plans suggest localized names based on one, two, many, or all selected books and use special year wording for 365 days. Manual and generated drafts receive a randomly selected color. Imported names use the same `(2)`, `(3)` fallback when needed and remain editable. Imported colors remain editable, imported files without a color receive the existing name-based fallback as their selected color, and every imported plan receives a new local ID when it is created. Canceling the native picker preserves the current import, while a later failed import disables Continue until a valid file is chosen. Creating a plan saves and starts it immediately without prompting for a reminder. Reminder discovery becomes eligible only after a plan day is completed.

When a file opened from another app is invalid or cannot be read, Lux shows the import step with an error so the user can choose another file or paste contents. The operating system controls whether Lux is offered as the default app for downloaded `.lxbp` files.

The `.lxbp` format is the plan's direct portable definition with its name, optional color, and ordered passage lists for each day. Each day can also have an optional title, study notes written in a small subset of Markdown (paragraphs, `#` headings, `>` quotes, bold, italics, and links), and one or more reflection questions, which show on the card and reading page as described for [Advent](#advent). A day can leave out passages and have only study notes and/or reflection questions. Its reading page then has only those tabs and no study panels, since there are no verses to study. A day with none of these is a Review & Reflect day, a single checkbox, and so is a reflection-only day while reflections are skipped. Empty text counts as absent. Links in study notes open passages, commentaries, Strong's words, and Lux's bundled resources; any other link does nothing. Web links aren't supported, so a shared plan can't send readers to outside sites. Days without passages are retained as empty passage lists. Exports contain no local ID, reminders, annotations, history, or Bible text. Included plans export with their localized display name. A passage that spans more than one chapter, which an imported or AI-written file can contain, is read as one passage per chapter, and progress already recorded on it carries over to each piece. Exporting that plan writes the split passages.

Sharing or downloading an active plan from its menu on Bible Plans closes the menu and opens a sheet with Include Progress and Include Target End Date switches, both off. Include Progress appears when at least one day or passage is complete, and its subtitle counts the completed days. Include Target End Date appears only for a Paced plan and shows its target date. The sheet's main button repeats the chosen action. When neither switch applies, including from Start A Bible Plan, sharing and downloading proceed directly. Advent's export always includes Christmas Day 2026 as its target end date until that day, so Include Target End Date appears for an Advent run only when it's paced to a different date, and turning it off keeps Christmas. Progress is written as completed days and the completed passages, study notes, and reflection questions of unfinished days, without completion times. Reflection answers aren't written.

Importing a file with progress adds a step after Name & Color asking where to start. Continue Progress is selected by default, says how many days are already complete, and warns that the plan can't be edited. Its button is Create & Start, which skips Review Plan and opens the pace sheet. Start Fresh says the plan can be reviewed and edited first, and continues to Review Plan as usual. Imported progress never counts as today's reading, so it doesn't suppress today's reminder or trigger reminder discovery, and the natural end date counts the remaining days from today. A file's target end date makes the pace sheet default to Paced with that date, even when it has already passed, whether or not its progress is used. The creation flow's `.lxbp` mentions and the copied AI prompt both reference the published format page at `https://www.luxbible.app/resources/lxbp`.

Create with AI does not send content to an AI service. Lux copies a prompt containing the user's description, the portable file schema, supported OSIS book identifiers, valid reference examples, colors, and plan validation rules. The prompt explains that a reading day can contain multiple passages, describes the optional day title, study notes, and reflection questions for requests that ask for them, along with the supported Markdown and link targets, asks for every requested day to be filled, and permits splitting chapters into smaller ranges for manageable, balanced readings. The user runs the prompt in their own AI, then imports a resulting `.lxbp` file or pastes its contents through the same validated import flow. Import remains unavailable until the current prompt has been copied. AI scheduling uses numbered days rather than calendar dates. For weekday requests, Day 1 represents Monday and every seventh day represents Sunday regardless of the plan's eventual start date.

Creation drafts exist only while the creation flow remains open. Persistent drafts and editing saved custom plans are future work.

When loading saved state, Lux ignores progress for unavailable plan definitions. A reading page with an unavailable definition retains a safe back action.

Starting a plan from Start A Bible Plan asks for its pace in a sheet stacked above the plan details, with Relaxed selected by default. Advent instead defaults to Paced with Christmas Day 2026 as the target end date when it's started before Christmas Day 2026, and to Relaxed from then on. Creating a custom plan asks the same question in the same sheet after Create & Start on Review Plan. The plan is created and started only when the reader confirms a pace, so canceling the sheet leaves them on Review Plan. Pace belongs to a single run, so starting a plan again, including a custom plan, asks again. Relaxed plans have no schedule. The pace sheet lists both options as radio list items. A Target End Date calendar always appears below the options and is dimmed and disabled until Paced is chosen. Readers move between months by swiping horizontally or with the month arrows. It keeps a fixed six-week height so the sheet doesn't jump between months, and has weekday headings that start on the app language's first day of the week (Sunday in English, Monday in Dutch and Russian), today outlined, and dates outside the allowed range disabled. It defaults to the date the plan would naturally end reading one day per calendar day, and the reader can choose any later or earlier date. Review & Reflect days count as plan days.

A Paced plan's status compares its target end date with its natural end date, the date the reader would finish reading one plan day per calendar day from today, or from tomorrow when a day was already completed today. The difference in days is how far ahead or behind the plan is. A year plan with a target of tomorrow is 363 days behind, while a two-day plan with a target a month away is about 29 days ahead. Today's reading never counts against the reader before the day ends, and an overdue plan counts how many days late it would finish. A Paced plan's card on Bible Plans shows On track, a number of days behind, or a number of days ahead under its progress bar. Completed plans and Relaxed plans show no status. Each active plan's menu begins with Pace, whose subtitle reads Relaxed or Paced to end followed by the date, and opens the pace sheet to change it. When a plan is behind, a Catch Up button appears below Review Day Annotations and opens the pace sheet with Paced selected and the natural end date from today, which puts the plan back on track when saved. Plan history keeps each run's pace, and resuming restores it.

An active plan's menu on Bible Plans offers Complete Through Day N for the day tab currently selected on its card. It asks for confirmation, then marks that day and every earlier day complete and every later day incomplete, including clearing passages read on later days. The confirmation mentions that later progress will be cleared only when there is some. The item is hidden when the plan is already in that state. Like imported progress, these days don't count as today's reading, so they don't suppress today's reminder, change the natural end date's start, trigger reminder discovery or the review prompt, or log a completed plan day. Completing through the last day completes the plan, which then offers Finish as usual.

Daily passages open in a focused reading flow that retains access to normal Bible selection and study behavior.
At the bottom, the reading page shows the main toolbar with the user's pinned shortcuts and overflow menu. On a Study Notes or Reflection Question tab it shows only the Next or Done button and the tab's name. It shows the current passage and its Bible, and it hides and reappears on scroll following the same Pin to Bottom setting. A small circle button before the passage shows a next arrow, or a check when no other tab is incomplete. Tapping it acts as Next or Done: it completes the current tab, then moves to the next incomplete tab or closes the page. On a Reflection Question with no answer, it skips the reflection. Tapping anywhere else on the toolbar outside its buttons opens the Bible picker to switch translations. The toolbar's long-press shortcut and history swipes are disabled. The overflow menu leaves out Verse of the Day, Bookmark, and Bible Plans. Pinned as shortcuts, Verse of the Day works as usual, while Bible Plans and Bookmark explain in a dialog that they aren't available while reading a plan day, and Bookmark always shows as unfilled there instead of the current bookmark's color. Study, its quick-study actions, and pinned Compare, Interlinear, Commentary, Cross References, and Linked Resources shortcuts act on the current passage rather than its whole chapter, and the overflow menu describes Study and Audio in terms of the passage. Annotations, search, and other actions behave as in the main reader, with results that navigate to a passage returning to the main Bible.
The chapter-preview action reads "Read In Context" when the assigned passage already covers the full chapter and "Read Entire Chapter" otherwise.
Each tab shows whether it is complete. Moving to another tab completes the passage being left only if its final paragraph has appeared on screen, which includes passages short enough to fit on screen. Tapping the selected tab toggles it between complete and incomplete, and a tab toggled this way is not completed automatically when leaving it. Next and Done always complete the current tab.
The toolbar's Audio action plays and pauses reading-plan audio. Reading-plan audio starts at the first assigned verse, stops at the final assigned verse, marks the passage complete, and continues to the next incomplete tab. It stops after every passage for the day is complete, and moving to a Study Notes or Reflection Question tab pauses it. Manual scrolling or selecting text pauses playback. A passage whose active Bible does not support audio prompts the user to switch Bibles.
While a reading-plan audio session is active, its full playback controls appear in an Audio Bible panel titled with the assigned passage, alongside any study panels. Closing the panel stops the session. Its scrubber is limited to the assigned passage rather than the whole chapter.

Daily plan reminders follow the device's local time and include the plan name plus every incomplete passage, Study Notes, or Reflection Question from the earliest incomplete day. Review days use the localized Review & Reflect label. Completing any plan day suppresses that plan's remaining reminder for the current local calendar day, including when a later day is completed out of order. If no day has been completed today, the reminder uses today's occurrence when its time is still ahead and tomorrow's occurrence after that time has passed. Lux asks for notification permission only when a reminder is saved. If permission is disabled, Lux can open the system settings and completes the attempted save when permission is enabled before returning. A confirmation appears after every successful save. Reminders can appear while Lux is open. Tapping a reminder opens the earliest incomplete tab in its plan, with Bible and Bible Plans remaining behind it in the page history. A Review & Reflect day opens Bible Plans instead. If the plan is no longer active or is complete, the reminder opens Bible Plans safely.

After a user completes a plan day for the first time, Lux asks whether they want a daily reminder if they have not already answered or configured one for that plan. The prompt appears when the Bible Plans page is visible again, including after reading or listening on the focused reading page. Declining or canceling reminder setup resolves the prompt for that plan. Stopping and restarting a plan resets this eligibility with its fresh progress.

Each start of a plan is a separate run. Annotations stay linked to the run in which they were made, so restarting a stopped or finished plan begins with no linked annotations, while earlier annotations remain on the Annotations page.

Stopping or finishing a plan moves its run into that plan's history. Stopping asks for a neutral confirmation that explains the plan can be resumed later from its history in Start A Bible Plan. When a plan has history, History appears in its menu in Start A Bible Plan and, while the plan is active, in its menu on Bible Plans. The History page shows every past run of the plan as a card, newest first, with the date it was stopped or finished. Each card opens on its last completed day, or Day 1 when none were completed, and still offers Review Day Annotations, but its passages do not open and its checkboxes cannot be changed. Opening an annotation from history previews it, and navigating from the preview goes to the main Bible. A card's menu offers Resume for stopped runs, View All Plan Annotations when the run has annotations, and Delete. Resuming restores the run's progress, reminder, and linked annotations to Bible Plans. A plan can only have one active run, so resuming while another run of the plan is active asks whether to replace it, and the replaced run moves to history. Deleting a run from history asks for confirmation and keeps its annotations on the Annotations page. Start A Bible Plan marks a plan Completed while its history contains a run with every day complete, so deleting that run removes the tag. Deleting a custom plan also deletes its history. Runs that were stopped or finished before plan history existed are not in history.

## More

More is organized around:

### Customize

- Theme & Layout
- Bibles
- Commentaries
- Linked Resources

### Toolbars

- Toolbar Presets
- Main Toolbar
- Verse Selection
- Text Selection

### Your Content

- Annotations
- Notebooks
- Highlight Styles
- Bookmarks

### Settings

- Push Notifications
- Language

### Community

- Discord
- Follow Lux on Instagram, TikTok, Facebook, or YouTube

### Support Lux

- Rate Lux through the App Store or Play Store
- Share the Lux website through the platform share sheet

### Help

- Start Get Started or the Advanced Tutorial
- Reset contextual tutorials

### About

- What's New for the latest notable release, marked with a blue dot until opened
- App version
- Open-source and content licenses

## Get Started and Tutorials

New users open straight into the reader with no checklist showing. A blue dot on the main toolbar's More button leads to a Get Started action at the top of the More sheet, which also has a blue dot. Tapping it opens the Get Started checklist in the panel area and clears both dots. Get Started teaches:

- Cross-references
- Verse annotations
- Word search
- Switching Bibles
- Chapter navigation
- Bible reading plans

On the user's third active day, the same blue dots point to an Advanced Tutorial checklist that teaches:

- Swiping on the toolbar to go back
- Swiping between chapters
- Study panels
- Toolbar customization

Users who installed Lux before this change don't get either blue dot. Each action leaves the More sheet once started. Both checklists can be skipped, and either can be started again from More > Help, where a blue dot also marks one that hasn't been started yet. Starting a checklist resets its progress and replaces any checklist in progress. Separate contextual tutorial banners can also be reset.

## What's New

After an update with a notable release, a blue dot on the main toolbar's More button leads to a What's New action at the top of the More sheet, above any pending checklist, which also has a blue dot. It opens a sheet listing a few highlights of that release, where a highlight with more to read opens its web page, followed by two equal invitations: leave a review on the App Store or Play Store, or share feedback and ideas on Discord. There is no question before them, and the review button opens the store listing rather than the native review prompt. Opening the sheet clears the dots and removes the action from the More sheet. What's New stays available from More > About.

The highlights and their release version are curated by hand in `WhatsNewHighlight`, so bug-fix updates that don't change it show nothing. New installs start with the current release marked as seen. Only the latest release's highlights are kept.

## Current Product Limitations

- No accounts
- No cross-device sync or cloud backup
- No export of all user data at once. Notebooks and plans export individually, but bookmarks, settings, and plan history don't export
- No full-text search of annotation notes
- No complete history page
- No bookmark folders or tags
- No offline audio downloads
