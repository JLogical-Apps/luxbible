# Product

## Overview

Lux Memory is a focused Scripture memorization app intended to help Christians learn passages accurately and retain them over time. It is planned as a separate app from Lux Bible so that reading and study can remain distinct from the daily rhythm of learning and review.

Lux Memory belongs to the Lux product family:

- Lux Bible is where people read, annotate, and study Scripture.
- Lux Memory is where people intentionally learn and retain Scripture.
- Each app should remain useful on its own while offering meaningful integration with the other.

The working product name is **Lux Memory**. The brand should inherit Lux's calm, modern, serious approach without requiring both apps or making memorization feel like an additional Bible feature.

## Purpose

Many Christians want to memorize Scripture but struggle to choose passages, build a sustainable habit, know how to practice, and continue reviewing what they once learned. Existing tools can feel visually dated, overly gamified, unfocused, or dependent on paid features.

Lux Memory should make Scripture memorization approachable without trivializing it. Its primary measure of success is durable recall, not time spent in the app, points earned, or a streak preserved.

## Audience

Lux Memory is primarily for Christians who want a focused practice for remembering Scripture, including:

- People beginning Scripture memorization for the first time
- People returning after previous attempts faded
- Existing Lux Bible readers who want to memorize passages they encounter while reading or studying
- People memorizing individual verses, topical collections, chapters, or whole books
- Families and friends who may eventually want to encourage one another

The app can appeal particularly to digitally fluent younger adults through its design, but age is not a product boundary.

## Positioning

Lux Memory aims to be:

- More focused and visually calm than heavily gamified habit apps
- More approachable and modern than traditional Scripture memory tools
- More serious about long-term retention than apps centered on passive exposure or simple recognition games
- Free and useful without an account
- Closely connected to biblical context and study without becoming a second Bible app

It is not intended to be a devotional platform, social network, general Christian content app, or replacement for reading Scripture in context.

## Product Principles

### Scripture First

The passage remains the center of the experience. Progress systems, activities, reminders, and visual metaphors should support attention to Scripture rather than compete with it.

### Recall Over Engagement

Lux Memory should optimize for accurate, durable recall rather than maximizing sessions, notifications, streaks, or time in the app. Assisted activities can prepare users, but meaningful progress should depend on recalling Scripture with decreasing help across time.

### Understanding Before Repetition

Memorization should remain connected to context and meaning. Lux Memory should encourage people to understand the passage they are learning and make it easy to study the surrounding Scripture in Lux Bible.

### Sustainable Practice

Daily sessions should respect the amount of time a person intends to give. The app should protect previously learned passages, introduce new material at a sustainable pace, and help users recover without shame when review work accumulates.

### Encouragement Without Pressure

Progress should feel rewarding without turning spiritual discipline into competition or guilt. Missed days should not destroy visible progress, and social accountability should remain mutual, private, and optional.

### Private and Offline First

Core memorization should work without an account and keep user activity on the device. Any future account, synchronization, or social feature should be optional and collect only the information required for the feature the user enables.

### Free

Every memorization feature should remain free. Lux Memory should have no ads, subscriptions, or paid upgrades. Optional financial support may be explored separately without affecting access or progress.

### Editorial Transparency

Users should be able to choose their own passages. Curated topical or doctrinal collections should identify their source rather than presenting one tradition's selection as Lux's neutral editorial conclusion.

### Independently Complete, Better Together

Lux Memory should not require Lux Bible. Integrations should make passage selection, study, and navigation more convenient without making either app incomplete on its own.

## Design Direction

Lux Memory should share Lux's typography, restraint, quality, and light-inspired identity while having a warmer personality suited to practice and growth.

A quiet garden metaphor is being explored:

- Passages can be represented as growing in the user's memory.
- Progress may use language such as Planted, Sprouting, Taking Root, and Flourishing.
- Passages ready for review may Need Tending.
- Intentionally paused passages may be Dormant.

The metaphor should remain understandable, optional in emphasis, and subordinate to literal progress information. Plants should not die or visibly deteriorate because someone missed a day. Visual growth should reflect meaningful recall rather than opening the app or completing easy activities.

## Community Direction

Lux Memory should initially share Lux's existing social presence and Discord community, with product-specific content and channels as needed.

Future accountability may allow friends or family to share selected goals and completion milestones. This should begin with private, invite-only relationships and limited encouragement rather than public rankings or unrestricted messaging.

## Technical Direction

An app shell exists in `apps/memory`. The memorization architecture is still open. These are the current direction and constraints:

- **Offline and account-free.** Core memorization never requires a connection or a login.
- **Derived progress.** Practice history is an append-only log. Memory strength, review readiness, and garden states are derived from it, while explicit choices such as pausing a passage are stored.
- **Content revisions.** Changing a passage's wording, range, or translation may need a new revision, because earlier exact recall doesn't carry over.
- **Separate apps.** Lux Bible and Lux Memory communicate through explicit user actions and platform links, never shared private storage. Every integration has to work when the other app isn't installed.
- **Licensing.** A translation's license for Lux Bible doesn't cover bundling, transferring, storing, practicing, or playing it as audio in Lux Memory.
- **No telemetry-driven scheduling.** Personalization runs on the device. Research to improve the scheduler would be separate, explicit, and opt-in.
- **Accounts, if they ever come.** An optional Lux Account wouldn't upload notes, reading history, or attempts automatically. Social activity around Scripture can reveal religious belief, so visibility, retention, deletion, child access, and moderation need legal and product review first.

### Scheduling

Users choose a daily practice duration. The app builds a tentative session from due review, active learning, and optional new material, then replans after every activity. It should:

- Protect previously learned material before introducing new passages
- Keep one difficult passage from consuming the whole session
- Stop introducing new material when maintenance exceeds the available time
- Estimate duration from passage length, activity type, and locally observed speed
- Treat the garden as a presentation of memory evidence, never as an input to scheduling

## Roadmap

These are ideas, not commitments. Remove one once it's implemented.

- **Core experience:** short onboarding that sets a daily duration, a Today view that fits the available time, a library of active, maintaining, saved, and paused passages, and a Discover view for people who need help choosing
- **Adding Scripture:** sending a selection from Lux Bible, a reviewed import from a Lux Bible notebook, source-attributed collections, whole chapters or books, collections shared by others, and custom text where licensing requires it. Adding a passage shouldn't always activate it immediately.
- **Practice:** reading in context, listening and reading aloud, learning phrase by phrase, progressive word removal, full typing or writing, oral recitation with self-checking, reference recall in both directions, verse transitions, whole-passage recitation, and practice for trouble spots. Assisted activities support learning, but long-term progress depends on recall with decreasing help.
- **Extended passages:** phrase and verse chunks, transitions between them, cumulative recitation, random starting points, and correcting small wording changes that creep in over time
- **Lux Bible links:** memorizing a selection from Lux Bible, and opening a memorized passage there to study it
- **Accountability:** private partners or circles, shared plans and goals, user-controlled visibility, and predefined encouragement without open messaging. Child accounts, family administration, and public groups need additional legal and product work.
- **Support:** optional tips that unlock nothing. It must be clear that payments to JLogical LLC aren't tax-deductible charitable contributions, and platform payment rules apply.

## Open Questions

- How prominent should the garden metaphor be?
- Which activities does the first useful release need?
- Which review model best serves exact recall over years?
- How should long passages and transitions be scheduled?
- Which translations can legally be included or transferred from Lux Bible?
- How should curated collections stay useful while being open about their editorial choices?
- When should accounts, synchronization, and accountability arrive?
- How can scheduler improvements be validated without routine behavioral analytics?
