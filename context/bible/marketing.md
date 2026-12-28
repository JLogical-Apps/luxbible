# Marketing

How Lux Bible reaches people. Positioning, audience, and principles live in [`product.md`](product.md).
This file covers distribution: the growth thesis, what has been tried and what it taught, and which
channels are worth the effort.

Results here are qualitative on purpose. Numbers go stale and invite false precision, so read current
figures from the sources in [Where to read the numbers](#where-to-read-the-numbers) and record only
the conclusion here. Update a conclusion when the picture changes.

Specific posts, the current content plan, and paid results are kept in a local, gitignored
`marketing-notes.md` next to this file. Read it too when it exists.

## Core Thesis

Lux competes in a saturated market. Almost everyone in the audience already has a Bible app, usually
YouVersion, and uses it by default. The hard part is not awareness that Bible apps exist. It is
giving someone a concrete reason to try a different one.

Most Lux marketing is therefore about switching rather than discovery. Content that names a
frustration the reader already feels does better than content that demonstrates a feature they have
no reason to want yet.

Reach on its own is not the goal. A large view count on content that gives a stranger no reason to
switch produces nothing. Shares, saves, comments, and installs are the signals worth reading.

## Audience Segments

[`product.md`](product.md) describes who Lux is for as a product. These segments matter for
distribution because each is reached a different way.

| Segment | Why they convert | Where they are |
| --- | --- | --- |
| Frustrated mainstream app users | Already feel the problem | Short-form video, Reddit |
| Readers loyal to one translation | Lux bundles their translation offline and free | Facebook groups for that translation |
| Seminary and Bible college students | Cannot afford Logos, need interlinear and Strong's | Language professors, seminary communities |
| Pastors, youth pastors, group leaders | Redistribute to a whole group at once | Reading plan and notebook files, direct relationships |
| Non-English readers (nl, de, ru) | Far less competition than English | Store search in those languages |
| Privacy and indie software readers | No account, offline, no tracking | Hacker News, app roundups, r/androidapps |
| Home screen and aesthetics audiences | Verse of the Day widget | Widget-focused content |

## Content Formats

Posts are prepared and published with [`tools/socials`](../../tools/socials/README.md). The posts
themselves and their media are kept locally in `socials/`, which is gitignored.

| Format | Result | Status |
| --- | --- | --- |
| Personal video that takes a position | Best performing by a wide margin, with the largest follower and install gains. | Main focus. |
| Personal how-to video | Did fine, well behind a video that takes a position. | Only with a position at its center. |
| Narrated slideshow | Middling. Decent views and watch time, few shares or saves, and the topic mostly reaches people already interested in study tools. | Stopped. |
| Question reels | Views without engagement. They present a fact and give the viewer nothing to react to. | Stopped. |
| Scripture connection reels | Same as question reels. | Stopped. |
| Release carousel | Reaches existing followers only. | For meaningful releases, as retention rather than acquisition. See [Release carousels](#release-carousels). |
| Capability comparison reels | Untested. Low effort, with the same ingredients as the best performer: a point of disagreement, relevance to the viewer, and a reason to comment. | Next to test. |

The best performer took a position someone could disagree with, was about something the viewer
already owned, and gave people language for a frustration they already had. Feature demonstrations
have none of those properties.

The how-to video narrows this down. It had the same person on camera and was genuinely useful, but
it taught instead of naming a frustration, so there was nothing to disagree with or recognize in
yourself. Being on camera helps, but the position is what made the first one spread.

The idea is to name a frustration the reader already feels, not to attack another app. See
[Guardrails](#guardrails).

### Release carousels

A release carousel is for the people who already have Lux, to give them a reason to open it again. Show only the biggest changes an existing user would notice and want to try, usually two to four. Leave out anything aimed at new users, such as onboarding checklists, and niche features most users won't care about, such as sharing a plan with its progress or marking several plan days complete at once. Leave out anything still hidden in the app, such as a seasonal plan before its promotion starts. A short carousel is better than a padded one. When recent small releases had something worth showing, cover them together and put the range on the closing card, such as "Lux 1.12.1 - 1.13".

Slides follow the earlier carousels: a short title with its key phrase in yellow, one to three iPhone frames in dark mode, short handwritten callouts with arrows, and a closing card with the app icon, "Lux <version>", "Update or download Lux Bible today", the free-forever line, and the store and link-in-bio line.

Each slide has to make sense to someone who hasn't read the caption or heard about the feature:

- Say what is new in the title when the screens can't show it. "Read the whole Bible five days a week" didn't read as a new plan, and "Listen to the Bible you already read" didn't read as new audio Bibles. "A new plan to read the whole Bible in a year" and "Listen to six new audio Bibles" did. A benefit alone is enough when the screens make the change obvious, as with "Mark what matters your way".
- Name the thing being shown, such as the plan or translation, in a callout.
- Point arrows at the exact control or row, without crossing text people should read. A callout that labels a whole screen doesn't need one.
- Put a callout next to what it describes, but in open space. Wedged between rows with a tiny arrow, it looks squished. Keep each arrow to one simple curve, since an S-shaped one looks wonky.
- When something moves from one phone to another, show it arriving. Two app screens side by side didn't read as a friend receiving a link or as a new phone importing the old phone's data. A mock chat with the link's real preview did, and so did "Export from your old phone" and "Import on your new phone" with an arrow arcing from one phone to the other.
- Fill the lower part of the slide with large phones, tilted slightly and running off the edges, rather than one small phone beside text. Three work when each shows a different item. Overlap them like a hand of cards so the left edge of every screen shows, since that's where the icons and names are.
- Mirror a pair of phones: the same size and height, opposite tilts, equal space at the sides, and nearly touching at the bottom.
- To show several Bibles at once, set the demo user's `recentBibles`. The Bible picker lists up to five of them with their tags.

The background is Paper's [Warp shader](https://shaders.paper.design/warp), dark enough that the title stays readable, in a different color for each carousel and a different frame for each slide. So far: 1.9 blue, 1.10 olive, 1.11 green, 1.13 violet, 1.14 burgundy. The recent carousels are on [Instagram](https://www.instagram.com/luxbible.app/), not in `socials/posted`, so look there before designing a new one.

The caption opens with one line about the release, then a numbered list matching the slides, then "Lux is free, with no account and no ads. Update or download it from the link in bio."

Build the slides with [`tools/carousel`](../../tools/carousel/README.md), which holds the layout and shader settings. Each carousel is a file there, so start from the newest one.

Screenshots come from the store screenshot harness in [`apps/bible/tool/screenshots`](../../apps/bible/tool/screenshots/README.md). Write the scenes in a temporary test file limited to `devices: [.iphone]`, copy the PNGs out of `build/screenshots/iphone/`, and delete the test afterward. Carousel scenes are one-offs and aren't committed.

### Trial reels

Instagram trial reels go to non-followers first and stay off the profile until they're shared, by
hand or automatically when they do well. While the following is small, a regular reel already
reaches mostly non-followers, so trial reels are less about protecting followers from weak posts.
Their value is a read on cold audiences, which is who a boost reaches, and room to test hooks
without filling the grid with near-copies.

- Use them for evergreen reels that might be boosted. Post every hook variant at the same time so
  the hook is the only difference, and share only the winner. Share a trial before boosting it.
- Make variants clearly different: the first line, first frame, on-screen text, and cover. Keep the
  caption, audio, and everything after the hook the same. Near-identical uploads risk being treated
  as duplicates and teach nothing.
- Read hold past the first few seconds, average watch time, and shares and saves relative to reach.
  Likes from non-followers say little. Early distribution is noisy at current view counts, so only
  trust a large gap.
- Post time-bound reels as regular reels, since a trial delays sharing by one to three days.
- Keep multi-variant tests for boost candidates. Testing every reel would mean posting
  near-duplicates every week.

### Honest losses

Comparison content is only credible if Lux sometimes loses. The current gaps are listed under
[Current Limitations](product.md#current-limitations) in `product.md`. Sync across devices is the most
significant one and the most useful to admit openly.

## Channels

### Working

- **Short-form video** on Instagram, TikTok, Facebook, and YouTube Shorts, centered on personal
  videos. The following is still small, so reels are the only format on these platforms with
  meaningful reach to non-followers. Carousels, static posts, and stories reach existing followers
  only and are retention content, not acquisition.
- **Translation-specific Facebook groups.** A post in a group for one translation, such as "Hello
  fellow BSB readers, if you'd like to read the BSB on your phone offline and completely free, take a
  look at Lux," followed by what sets Lux apart from other Bible apps. Posts point readers to the
  Facebook profile bio rather than straight to a store. Comments have been supportive and the posts
  have driven noticeable installs. It works because it leads with something the group already cares
  about, their translation, and answers a concrete need. It only fits translations Lux bundles
  offline, the ones marked `.local` in `BibleTranslation.source`. Facebook profile traffic shows up as
  the `facebook` / `social_profile` campaign, and it converts to store clicks better than any other
  website source. This is the channel most clearly tied to installs, and it has not run out. Work
  through the groups for each bundled translation one at a time and stay to answer comments. Groups
  for non-English translations fit best where Lux also has an interface in that language, such as
  the Statenvertaling in Dutch, the Lutherbibel or Elberfelder in German, and the Synodal in Russian.
- **Instagram boosts of reels that already performed well organically.** These have sent real store
  traffic and attributed installs on both platforms. [Trial reels](#trial-reels) help choose which.
- **Store listings.** Where all high-intent search demand lands, and the highest-leverage surface
  that does not depend on follower count.
- **Marketing site.** See [`websites/bible`](../../websites/bible).
- **Discord.** The community home, not an acquisition channel. It skews toward younger and more
  technical users, so much of the churchgoer audience will not join. There is currently no
  lower-friction way to stay in touch with an interested visitor. See [Discord](#discord) for how
  the server is organized.

### Not working

- **Boosting reels that underperformed organically.** Site visits with no visible install lift.
- **TikTok boosts.** Site visits comparable to Instagram, but almost none of those visitors went on
  to a store.
- **Cold creator outreach.** The ask gave creators work to do and no reason to do it. Revisit only
  with something to give: a finished video idea, or a reading plan file they can distribute to their
  own audience.

### Next to try

Take on one or two at a time alongside personal videos, in this order.

- **Reading plan files around the church calendar.** Plans import and share as `.lxbp` files, which
  makes a plan a giftable object that carries the app with it. A church, youth group, or creator can
  distribute one to a whole group at once, which also gives creator outreach something to offer.
  Advent, Lent, and Holy Week bring predictable annual demand, and a seasonal plan pairs well with a
  store editorial nomination (see [Store Editorial](#store-editorial)). The site's plan directory
  at `/plans` gives every included plan a page to share and find through search. Advent has a page
  too, but it's seasonal, so `/plans` doesn't list it. Public domain sources include the M'Cheyne
  plan, the 1662 daily office, and public domain devotionals such as Spurgeon's *Morning and Evening*. Avoid the
  Revised Common Lectionary, which is copyrighted, and never copy plans out of another app's licensed
  catalog. Advent 2026 is the first included seasonal plan; see
  [Seasonal Campaigns](#seasonal-campaigns).
- **Community reading schedules.** Communities that read together on a shared schedule, such as
  r/biblereading or a church-wide January challenge, can hand every member the same plan. Do the
  conversion yourself and offer the finished file, since asking organizers to learn the format is
  the same mistake as cold creator outreach. Include the target end date so everyone stays on the
  same day as the group. With the organizers' permission, making the schedule an included plan
  credited to them gives it a plan link that works with or without Lux installed, which fits a
  sidebar, wiki, or bulletin far better than a file. Annual schedules are usually announced in
  December, so reach organizers in the fall. Disclose being the developer.
- **Notebook files for leaders and creators.** Notebooks share as `.lxn` files with every highlight
  and note, so a small group leader, pastor, or creator can hand a whole study's notes to a group,
  such as one notebook per sermon series. A plan with a companion notebook is a complete study kit
  and a stronger thing to offer a creator than a plan alone. Prove it with one real group first,
  since a working example persuades leaders more than a description.
- **Translation publishers.** Publishers of free translations like to show where their text is used.
  Ask the publishers behind bundled texts, such as the BSB and MSB, the WEB, the OSHB, and the ULB,
  to list Lux. Little effort for links that last.
- **Reddit.** Bible app recommendation threads are constant and high intent. Requires genuine
  participation rather than link drops.
- **Confessional communities.** The creeds and confessions with Scripture proofs fit Reformed,
  Presbyterian, and confessional Baptist communities, catechism classes, and homeschool co-ops that
  memorize catechisms. The strongest single fit is Dutch Reformed churches: the Statenvertaling, the
  Three Forms of Unity in Dutch, and a Dutch interface together. That includes the emigrant
  churches in Canada and the US, which use the KJV in English and teach the Heidelberg Catechism
  weekly. Spanish-speaking KJV-only churches using the Reina Valera Gómez and Russian-speaking
  Orthodox readers using the Synodal are similar matches between a community and a bundled text.
- **Seminary and Bible college language professors.** A free interlinear with Strong's and
  morphology is a gift to an instructor whose students cannot afford Logos. One syllabus mention
  recurs annually, and reaching professors in the fall lines up with spring syllabi. The same pitch
  fits Biblical language communities such as r/Koine, r/AncientGreek, and r/hebrew.

### Later

Ordered roughly by expected return.

- **Podcasts.** Small theology, Bible study, and church tech shows need guests, convert far better
  than short-form, and give long warm attention. Easier to book than creator sponsorships.
- **Comparison and alternative pages** on the site. The highest-intent search traffic in the niche
  ("YouVersion alternative", "free Logos alternative", Bible app comparisons). Credibility depends on
  documenting where Lux loses.
- **Non-English store search.** Lux already ships four interface languages. Competition for
  attention in Dutch, German, Russian, and Romanian is far below English.
- **The Verse of the Day widget as its own hook.** Home screen aesthetics is a large audience with no
  interest in Bible study that will install for a good-looking widget.
- **Privacy and indie software communities.** No account, fully offline, no tracking, no ads, and
  open licenses is an unusual combination that travels in those circles. Venues include Show HN,
  Product Hunt, and an AlternativeTo listing, where people search for alternatives to YouVersion. The Flutter
  community (r/FlutterDev, Flutter's showcase) is a similar audience for a polished app built by one
  developer.

## Discord

The app and the website link to the server through a single permanent invite,
`discord.gg/C4zfZDpZMB`. Changing it in the app takes a release, so it must never expire, and
anything that changes where new members land, such as onboarding, belongs in the server's settings.

| Category | Channel | Purpose |
| --- | --- | --- |
| Welcome | `start-here` | Read-only welcome, channel guide, and rules |
| | `announcements` | Updates, new features, and news |
| Reading Together | `general` | Introductions and anything that doesn't fit elsewhere |
| | `advent` | Forum for the season's plan, one post per day |
| Lux Bible | `study-workflows` | How people use Lux to study |
| | `feature-requests` | Ideas and translation requests |
| | `bug-reports` | Problems with the app |
| | `tech` | Programming, Bible software, and how Lux is built |

Channel names carry an emoji prefix in Discord, such as `👋-start-here`. Reading Together is for
talking about Scripture and Lux Bible is for talking about the app, so a future Lux Memory category
can sit beside it.

- **Rules.** New members accept the rules before they can post, and `start-here` repeats them: be
  kind across church traditions, no theological debate, keep it appropriate for younger members,
  and no spam, self-promotion, or unsolicited DMs. The no-debate rule matches Lux's theological
  neutrality in [`product.md`](product.md). Members are not told their posts may be featured, so
  ask before quoting anyone.
- **Help.** Members DM `jaboyc`. Email support is listed in the app, not the server.
- **Notifications.** The server default is Only @mentions. Opt-in roles come from an onboarding
  question that members can revisit in Channels & Roles (`<id:customize>` links there), and only
  those roles are pinged for recurring posts. `@everyone` is for one-off announcements.
- **Seasonal plans** get a forum in Reading Together. Only Lux creates posts, one per plan day with
  its passages and reflection question, and members reply. Per-day posts let late starters, who
  are on a different day than the calendar, answer the day they're reading. After the season, lock
  the forum rather than deleting it, since recaps link to it.

## Seasonal Campaigns

A seasonal plan has a fixed start date, and people choose a plan before it begins, so the
acquisition push belongs in the week or two before that date.

- **Before the season:** persuasion and invitation reels, trial tests for the boost candidates, and
  a boost on the strongest one that runs into the first days of the season. Ad prices rise around
  Black Friday, which overlaps the start of Advent.
- **During the season:** post content reels on the day the plan covers their topic. The CTA becomes
  "it's not too late," which is accurate because a plan started late is paced to finish on time.
  Weekly carousels recapping the Discord discussion give followers social proof that people are
  reading together. Ask before quoting anyone, per the testimonials guardrail.
- **Link in bio:** make the plan link the first bio link for the season, with Discord and the
  homepage below. It opens the plan in Lux when installed and the plan's web page otherwise.
  Instagram's in-app browser often doesn't hand off to the app, so the page's open-in-app link
  matters. Boosts point to the same link, never the homepage.
- **One CTA per reel, and make it the plan.** A follow doesn't get anyone into Lux, and Discord is
  too big an ask for a stranger. Point people to Discord from inside the plan and from the plan's
  page instead. "Follow for part 2" is the exception, for reels in a series.
- **Keep the CTA in the video timeless,** such as "come do it with us, link in bio." Change only the
  caption once the season starts, so a reel can keep working, or keep being boosted, across the
  start date. Make a new reel for a different angle rather than re-cutting the same video.
- **After the season:** keep the reels. They keep getting views, often resurface the next season,
  show an active profile, and are next year's baseline. Fix captions that have gone out of date,
  archive (don't delete) announcement-only posts, unpin seasonal posts, and switch the bio link
  back. Next year, remake the best reels with refreshed footage and the new plan's CTA rather than
  reposting the same video.

## Store Editorial

Apple and Google both take featuring nominations directly, and almost nobody submits. Nominate six
to eight weeks before a target moment, tied to a meaningful release rather than a bugfix. Bible apps
are featured around Christmas, Easter, and Lent.

Current strengths: design quality, four localizations, no ads or purchases or account, offline
operation, and a solo developer narrative backed by the YouVersion spotlight (see
[Recognition](#recognition)).

Known gaps that would improve the odds: deeper use of platform technologies such as App Intents and
Shortcuts, an explicit iPad story, an App Preview video on the product pages, and screen reader
support. Ratings volume and technical vitals (crash-free rate, ANRs) are also read as quality
signals.

Lead a nomination with the narrative, not the feature list.

## Recognition

Third-party recognition that backs up a pitch. Use it as supporting proof in an editorial
nomination, a curator or directory pitch, or a podcast or press ask, not as the headline of content
for strangers (see the testimonials guardrail).

- **YouVersion Platform Developer Spotlight.** Lux is
  [edition no. 01](https://platform.youversion.com/community/spotlight/lux-bible), the first app
  the series featured. The interview covers the origin (one app instead of three for reading, notes,
  and study), Study Panels, and how the Platform let a solo developer offer licensed translations in
  all four interface languages. It carries the weight of the most widely used Bible platform, and it
  shows Lux working alongside YouVersion rather than against it, which fits the first guardrail.
- **faith.tools.** Lux is listed in this curated Christian app directory, and users have found Lux
  through it. Editor's Choice is a personal pick by its sole editor, Cameron Pak, with no published
  criteria, so the way there is a direct note to him rather than anything on the listing.

## Attribution

Store links are already tagged. [`lib/campaign.ts`](../../websites/bible/lib/campaign.ts) maps a
short `?s=` source code to a campaign, sets `pt`, `ct`, and `mt` on App Store links, and sets
`referrer` with UTM parameters on Google Play links. Google Analytics receives the same campaign.

This gives aggregate per-campaign install data on both platforms with no third-party SDK, which is
enough to answer which content and which pages drive installs.

A page can set a default campaign, as each plan page does with `plan_<slug>`, and a `?s=` code in the
URL overrides it. The desktop QR code next to the store buttons uses `?s=qr` (`desktop_qr`), so a
scan replaces the page's campaign, and its installs measure how many people found Lux on a computer
and moved to their phone. Add `?s=ia` to boost links and `?s=ip` to the bio link so Instagram stays
comparable with earlier campaigns. Google Analytics still shows the landing page.

### Where to read the numbers

- **Snapshots.** [`tools/stats`](../../tools/stats/README.md) collects the raw data from every source
  below into a dated `stats/<yyyy-MM-dd>/` folder. Read the newest one before querying a source
  directly.
- **Store stats.** From `apps/bible`, run `dart run tool/release/store_stats.dart` (`--days 90`,
  `--ios`, `--android`). It prints daily store traffic and conversion for both stores: App Store
  impressions, product page views, and first-time downloads by source, storefront, and `ct`
  campaign, and Google Play visitors, acquisitions, installs, and uninstalls by traffic source,
  search term, UTM campaign, and country. The script's header covers credentials and permissions.
- **Social stats.** From `tools/socials`, run `dart run bin/stats.dart`. See its
  [README](../../tools/socials/README.md).
- **Google Analytics.** Two properties, both readable through the `analytics` MCP server: "Lux App"
  (`525420474`, in-app events and first opens) and "Lux Website" (`552974802`, sessions, and
  `store_navigation` for store link clicks). Lux App has iOS and Android events from September 3,
  2026; its earlier rows are website hits from a web stream that predates the Lux Website property
  (September 6). Android `first_open` on September 4 and 5 includes existing users re-registering
  after the analytics update, so don't read those days as installs. Every iOS install shows as
  `(direct)` in GA, so use store stats for iOS sources and campaigns. GA site search reads the
  website's `?s=` source code as a search term. Unless site search has been turned off in the web
  stream's enhanced measurement settings, `view_search_results` events are campaign visits, not
  searches.

Deferred deep linking, meaning a link that installs the app and then opens specific content, is
deterministic on Android through the Play install referrer but has no deterministic path on iOS.
The services that offer it work by device fingerprinting, which conflicts with the Private by Design
principle in [`product.md`](product.md). Prefer the `.lxbp` file as the payload, since it survives
installation on both platforms and the cold-launch path already exists. Note that the Play
`referrer` slot is already carrying UTM parameters, so any additional payload has to join that same
string.

## Guardrails

- **Do not build a brand on criticizing YouVersion.** It is a ministry, and this audience reacts
  badly to perceived bitterness toward other believers. Name frustrations rather than opponents.
  Comparing against Logos pricing is fine because it is a commercial product.
- **Do not add tracking or attribution SDKs.** The privacy commitment in [`product.md`](product.md)
  is a stronger marketing asset than any attribution gain, and breaking it quietly would be worse
  than losing the data.
- **Include the losses in any comparison.** Honest Bible app comparisons are rare because almost
  everyone who makes one is selling something. Documenting the gaps is what makes the rest
  believable.
- **Keep testimonials pointed at the reader, not at the developer.** Social proof exists to reduce a
  stranger's risk, so the story is what the person found in Scripture, not that Lux received praise.
  Repeated self-congratulation reads poorly with this audience. Crop usernames, and ask before
  reposting anything from a private message.
- **Turn praise into reviews.** A kind comment has little lasting value. The same person leaving an
  App Store review affects conversion and editorial nomination.
- **Free is the headline, not a footnote.** No ads, no subscriptions, no in-app purchases, no
  account, and full offline operation is unusual enough in this category to lead with.
