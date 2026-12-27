import five_day_bible_reading from '@/data/plans/five_day_bible_reading.json';
import mcheyne from '@/data/plans/mcheyne.json';
import one_year_chronological from '@/data/plans/one_year_chronological.json';
import equipping_godly_women_through_the_bible from '@/data/plans/equipping_godly_women_through_the_bible.json';
import esv_through_the_bible from '@/data/plans/esv_through_the_bible.json';
import heartlight_ot_and_nt from '@/data/plans/heartlight_ot_and_nt.json';
import esv_every_day_in_word from '@/data/plans/esv_every_day_in_word.json';
import esv_literary_study_bible from '@/data/plans/esv_literary_study_bible.json';
import heartlight_different_topics from '@/data/plans/heartlight_different_topics.json';
import navigators_5x5x5_nt from '@/data/plans/navigators_5x5x5_nt.json';
import heartlight_nt_psalms_proverbs from '@/data/plans/heartlight_nt_psalms_proverbs.json';
import esv_gospels_and_epistles from '@/data/plans/esv_gospels_and_epistles.json';
import esv_pentateuch_and_history_of_israel from '@/data/plans/esv_pentateuch_and_history_of_israel.json';
import esv_chronicles_and_prophets from '@/data/plans/esv_chronicles_and_prophets.json';
import esv_psalms_and_wisdom_literature from '@/data/plans/esv_psalms_and_wisdom_literature.json';
import { Campaign } from '@/lib/campaign';
import { formatPassage, parsePassage } from '@/lib/passage';
import { site } from '@/lib/site';

export type PlanCategory = 'wholeBible' | 'newTestament' | 'oldTestament';

export type PlanColor =
  | 'red'
  | 'orange'
  | 'yellow'
  | 'green'
  | 'blue'
  | 'violet';

export type Plan = {
  // The plan's ID in the app, which is the only name app links understand.
  id: string;
  slug: string;
  name: string;
  pageTitle: string;
  category: PlanCategory;
  color: PlanColor;
  description: string;
  tags: string[];
  overview: string[];
  source: { author: string; url?: string; terms?: string };
  // Only the first week when the publisher's terms don't allow sharing the whole schedule.
  days: { passages: string[] }[];
};

const fiveDayPlan: Plan = {
  id: 'five_day_bible_reading',
  slug: 'five-day-bible-reading',
  name: 'Five Day Bible Reading',
  pageTitle: 'Five Day Bible Reading Plan',
  category: 'wholeBible',
  description:
    'Read the whole Bible in a year, five days a week. Each week ends with two days to catch up, review, and reflect.',
  tags: ['Whole Bible', '52 weeks', '5 days a week'],
  overview: [
    'Most reading days have four or five chapters, and never more than seven. Over the year you read every chapter of the Bible once.',
    'The Old Testament follows a roughly chronological order, so the prophets sit near the kings they spoke to. The four Gospels are spread through the year instead of read back to back.',
  ],
  source: {
    author: 'Mark Roberts, Lower Lights Publications',
    url: 'https://www.fivedaybiblereading.com/',
    terms:
      'All rights reserved. The schedule is free to copy and share, as long as it isn’t altered or sold.',
  },
  color: five_day_bible_reading.color as PlanColor,
  days: five_day_bible_reading.days,
};

export const plans: Plan[] = [
  fiveDayPlan,
  {
    id: 'mcheyne',
    slug: 'mcheyne',
    name: "M'Cheyne",
    pageTitle: "M'Cheyne Bible Reading Plan",
    category: 'wholeBible',
    description:
      'Four chapters a day from four parts of the Bible. In a year you read the Old Testament once, and the New Testament and Psalms twice.',
    tags: ['Whole Bible', '365 days', '4 readings a day'],
    overview: [
      'Robert Murray M’Cheyne, a Scottish minister, made this plan for his church in 1842, and people have been reading it ever since.',
      'Each day has four readings from different books. Day 1 opens Genesis, Ezra, Matthew, and Acts together, so you’re always in several parts of the story at once.',
    ],
    source: {
      author: 'Robert Murray M’Cheyne',
      terms: 'The plan is in the public domain.',
    },
    color: mcheyne.color as PlanColor,
    days: mcheyne.days,
  },
  {
    id: 'one_year_chronological',
    slug: 'one-year-chronological',
    name: 'One Year Chronological',
    pageTitle: 'One Year Chronological Bible Reading Plan',
    category: 'wholeBible',
    description:
      'Read the whole Bible in a year, arranged in the order the events happened.',
    tags: ['Whole Bible', '365 days', 'Chronological'],
    overview: [
      'Books are split up and placed where they fit in the story. Many psalms appear near the events in David’s life, and the prophets are read alongside the kings of their time.',
      'The four Gospels are woven together, so you read their accounts of the same events side by side. The New Testament begins in the last hundred days.',
    ],
    source: { author: 'Tyndale', url: 'https://www.oneyearbibleonline.com' },
    color: one_year_chronological.color as PlanColor,
    days: one_year_chronological.days,
  },
  {
    id: 'equipping_godly_women_through_the_bible',
    slug: 'through-the-bible',
    name: 'Through the Bible',
    pageTitle: 'Through the Bible in a Year Reading Plan',
    category: 'wholeBible',
    description:
      'Read straight through the whole Bible in a year, from Genesis to Revelation.',
    tags: ['Whole Bible', '365 days', 'Cover to cover'],
    overview: [
      'This is the simplest way through: start at Genesis 1 and keep going. You read about three chapters a day and finish each book before beginning the next.',
      'You reach Matthew on day 284, so the last twelve weeks or so are all New Testament.',
    ],
    source: {
      author: 'Equipping Godly Women',
      url: 'https://equippinggodlywomen.com/faith/read-the-bible-in-a-year/',
    },
    color: equipping_godly_women_through_the_bible.color as PlanColor,
    days: equipping_godly_women_through_the_bible.days,
  },
  {
    id: 'esv_through_the_bible',
    slug: 'old-and-new-testament',
    name: 'Old and New Testament',
    pageTitle: 'Old and New Testament Bible Reading Plan',
    category: 'wholeBible',
    description:
      'Read the whole Bible in a year, with the Old and New Testaments side by side.',
    tags: ['Whole Bible', '365 days', 'Both testaments'],
    overview: [
      'Most days pair a few Old Testament chapters with a shorter New Testament reading. Day 1 is Genesis 1-2 and Matthew 1.',
      'You read every chapter once, so it covers the same ground as reading cover to cover without waiting until fall for the Gospels.',
    ],
    source: {
      author: 'Crossway',
      url: 'https://www.esv.org/learn-more/reading-plans/',
    },
    color: esv_through_the_bible.color as PlanColor,
    days: esv_through_the_bible.days,
  },
  {
    id: 'heartlight_ot_and_nt',
    slug: 'historically-blended',
    name: 'Historically Blended',
    pageTitle: 'Historically Blended Bible Reading Plan',
    category: 'wholeBible',
    description:
      'Read through the Old and New Testaments together in a year, with books placed near the events and times they belong to.',
    tags: ['Every book', '365 days', 'Both testaments'],
    overview: [
      'You read from both testaments through most of the year. Within each one, books sit near related history: Paul’s letters begin while you’re in Acts, and Jonah and Amos come up during 2 Kings.',
      'It’s a middle ground between a cover-to-cover plan and a fully chronological one, since most books stay in one piece.',
    ],
    source: {
      author: 'Heartlight',
      url: 'https://www.heartlight.org/devotionals/reading_plans/otandnt/',
    },
    color: heartlight_ot_and_nt.color as PlanColor,
    days: heartlight_ot_and_nt.days,
  },
  {
    id: 'esv_every_day_in_word',
    slug: 'every-day-in-the-word',
    name: 'Every Day In the Word',
    pageTitle: 'Every Day in the Word Bible Reading Plan',
    category: 'wholeBible',
    description:
      'Four readings a day: Old Testament, New Testament, a psalm, and a few verses of Proverbs.',
    tags: ['Whole Bible', '365 days', '4 readings a day'],
    overview: [
      'The Psalms and Proverbs are part of the routine from the first day to the last. Proverbs comes in small pieces, often just a few verses, and you read through the Psalms twice.',
      'The Old and New Testament readings move along beside them, covering the rest of the Bible once.',
    ],
    source: {
      author: 'Crossway',
      url: 'https://www.esv.org/learn-more/reading-plans/',
    },
    color: esv_every_day_in_word.color as PlanColor,
    days: esv_every_day_in_word.days,
  },
  {
    id: 'esv_literary_study_bible',
    slug: 'literary-study',
    name: 'Literary Study',
    pageTitle: 'Literary Study Bible Reading Plan',
    category: 'wholeBible',
    description:
      'Read the whole Bible in a year through four daily readings, each from a different kind of writing.',
    tags: ['Whole Bible', '365 days', '4 readings a day'],
    overview: [
      'Each day brings together four tracks: the Law and Israel’s history, Chronicles and the Prophets, Psalms and wisdom, and the Gospels and letters.',
      'Four books are read twice over the year: Psalms, Isaiah, Luke, and Romans.',
    ],
    source: {
      author: 'Crossway',
      url: 'https://www.esv.org/learn-more/reading-plans/',
    },
    color: esv_literary_study_bible.color as PlanColor,
    days: esv_literary_study_bible.days,
  },
  {
    id: 'heartlight_different_topics',
    slug: 'different-topics',
    name: 'Different Topics',
    pageTitle: 'Different Topics Bible Reading Plan',
    category: 'wholeBible',
    description:
      'Each day of the week has its own part of the Bible, from the Law to the letters, over a year.',
    tags: ['Every book', '365 days', 'Changes daily'],
    overview: [
      'The plan runs on a seven-day rotation. The first week goes from Genesis to Joshua, Psalms, Job, Isaiah, Matthew, and Romans, and the next week picks each one up where it left off.',
      'You read from every book over the year. The length changes with the day, so a few chapters of prophecy might be followed by two short psalms. The schedule stops at Deuteronomy 24, so the last ten chapters of that book aren’t included.',
    ],
    source: {
      author: 'Heartlight',
      url: 'https://www.heartlight.org/devotionals/reading_plans/topics/',
    },
    color: heartlight_different_topics.color as PlanColor,
    days: heartlight_different_topics.days,
  },
  {
    id: 'navigators_5x5x5_nt',
    slug: '5x5x5-new-testament',
    name: '5x5x5 New Testament',
    pageTitle: '5x5x5 New Testament Reading Plan',
    category: 'newTestament',
    description:
      'Read the New Testament in a year, one chapter a day, five days a week.',
    tags: ['New Testament', '52 weeks', '1 chapter a day'],
    overview: [
      'There are 260 chapters in the New Testament, and this plan gives each one its own day. It starts with Mark, then Acts, and spreads the other Gospels through the year.',
      'Every week ends with two days for catching up or going back to something that stood out.',
    ],
    source: {
      author: 'The Navigators',
      url: 'https://www.navigators.org/resource/bible-reading-plans/',
      terms:
        'Copyright © 2005 by The Navigators. All rights reserved. Adapted from the Discipleship Journal 5x5x5 Bible Reading Plan. Permission is granted to reprint unlimited copies for non-commercial use.',
    },
    color: navigators_5x5x5_nt.color as PlanColor,
    days: navigators_5x5x5_nt.days,
  },
  {
    id: 'heartlight_nt_psalms_proverbs',
    slug: 'new-testament-psalms-proverbs',
    name: 'New Testament, Psalms & Proverbs',
    pageTitle: 'New Testament, Psalms, and Proverbs Reading Plan',
    category: 'newTestament',
    description:
      'Read the New Testament in a year, with Psalms and Proverbs mixed in each week.',
    tags: ['New Testament and wisdom', '365 days', 'Short readings'],
    overview: [
      'Most days are a single chapter. The New Testament carries through the year, with psalms and a chapter of Proverbs breaking it up along the way.',
      'It starts with a psalm reading, then Luke and Acts, so you begin with the life of Jesus and the early church.',
    ],
    source: {
      author: 'Heartlight',
      url: 'https://www.heartlight.org/devotionals/reading_plans/ntpp/',
    },
    color: heartlight_nt_psalms_proverbs.color as PlanColor,
    days: heartlight_nt_psalms_proverbs.days,
  },
  {
    id: 'esv_gospels_and_epistles',
    slug: 'gospel-and-epistles',
    name: 'Gospel and Epistles',
    pageTitle: 'Gospel and Epistles Reading Plan',
    category: 'newTestament',
    description:
      'Spend a year in the New Testament with short daily readings from the Gospels, Acts, the letters, and Revelation.',
    tags: ['New Testament', '365 days', 'Short readings'],
    overview: [
      'Chapters are often split into smaller passages, so most days take only a few minutes. You read Luke and Romans twice and every other New Testament book once.',
      'It opens with about five weeks in Luke, continues into Acts, and ends the year in Revelation.',
    ],
    source: {
      author: 'Crossway',
      url: 'https://www.esv.org/learn-more/reading-plans/',
    },
    color: esv_gospels_and_epistles.color as PlanColor,
    days: esv_gospels_and_epistles.days,
  },
  {
    id: 'esv_pentateuch_and_history_of_israel',
    slug: 'pentateuch-and-history-of-israel',
    name: 'Pentateuch and History of Israel',
    pageTitle: 'Pentateuch and History of Israel Reading Plan',
    category: 'oldTestament',
    description:
      'Follow Israel’s story in a year, from creation through the kings and into exile.',
    tags: ['Old Testament', '365 days', 'About a chapter a day'],
    overview: [
      'You read Genesis through 2 Kings in order, at about a chapter a day. The year closes with Job.',
      'That pace leaves time for the parts people often rush, like the laws in Leviticus and the accounts of Israel’s kings.',
    ],
    source: {
      author: 'Crossway',
      url: 'https://www.esv.org/learn-more/reading-plans/',
    },
    color: esv_pentateuch_and_history_of_israel.color as PlanColor,
    days: esv_pentateuch_and_history_of_israel.days,
  },
  {
    id: 'esv_chronicles_and_prophets',
    slug: 'chronicles-and-prophets',
    name: 'Chronicles and Prophets',
    pageTitle: 'Chronicles and Prophets Reading Plan',
    category: 'oldTestament',
    description:
      'Spend a year with the Old Testament prophets, starting with the history behind them.',
    tags: ['Old Testament', '365 days', 'About a chapter a day'],
    overview: [
      'The year begins with Chronicles, Ezra, Nehemiah, and Esther. Once you know the kings and the exile, you move into the Prophets.',
      'You read all of the Prophets, with Isaiah twice: once as you begin them and again to close the year.',
    ],
    source: {
      author: 'Crossway',
      url: 'https://www.esv.org/learn-more/reading-plans/',
    },
    color: esv_chronicles_and_prophets.color as PlanColor,
    days: esv_chronicles_and_prophets.days,
  },
  {
    id: 'esv_psalms_and_wisdom_literature',
    slug: 'psalms-and-wisdom-literature',
    name: 'Psalms and Wisdom Literature',
    pageTitle: 'Psalms and Wisdom Literature Reading Plan',
    category: 'oldTestament',
    description:
      'A year of short daily readings in Psalms, Proverbs, Ecclesiastes, and the Song of Solomon.',
    tags: ['Old Testament', '365 days', 'Very short readings'],
    overview: [
      'Most days are one psalm or a short passage. You read the Psalms twice, with Proverbs, Ecclesiastes, and the Song of Solomon in between. Job isn’t part of this plan.',
      'It’s the lightest plan here, which makes it easy to pair with prayer, journaling, or another plan.',
    ],
    source: {
      author: 'Crossway',
      url: 'https://www.esv.org/learn-more/reading-plans/',
    },
    color: esv_psalms_and_wisdom_literature.color as PlanColor,
    days: esv_psalms_and_wisdom_literature.days,
  },
];

export const hasFullSchedule = ({ days }: Plan) => days.length > 7;

export const getPlan = (idOrSlug: string) =>
  plans.find(({ id, slug }) => id === idOrSlug || slug === idOrSlug);

export const getPlanHref = ({ slug }: Plan) => `/plans/${slug}`;

export const getPlanAppUrl = ({ id }: Plan) => `${site.appDomain}/plans/${id}`;

export const getPlanCampaign = ({ slug }: Plan): Campaign => ({
  source: 'lux_bible',
  medium: 'website',
  name: `plan_${slug.replaceAll('-', '_')}`,
  // Apple limits how long a campaign token can be.
  appleToken: `plan-${slug}`.slice(0, 30),
});

// Joins back-to-back whole chapters, e.g. `Gen.1`, `Gen.2`, `Ps.19` is `Genesis 1-2 · Psalm 19`.
export const formatReadings = (passages: string[]) =>
  passages
    .reduce<string[][]>((groups, passage) => {
      const group = groups.at(-1);
      return group && isNextChapter(group[group.length - 1], passage)
        ? [...groups.slice(0, -1), [...group, passage]]
        : [...groups, [passage]];
    }, [])
    .map(
      (group) =>
        formatPassage(
          group.length === 1 ? group[0] : `${group[0]}-${group.at(-1)}`,
        )?.replaceAll(' ', '\u00a0'),
    )
    .join(' · ');

const isNextChapter = (previous: string, next: string) => {
  const [first, second] = [previous, next].map(
    (passage) => parsePassage(passage)?.[0],
  );
  return (
    !!first &&
    !!second &&
    [first, second].every(({ start, end }) => !end && !start.verse) &&
    first.start.book === second.start.book &&
    first.start.chapter + 1 === second.start.chapter
  );
};

export type PlanWeek = {
  number: number;
  days: { number: number; readings: string }[];
};

export const getPlanWeeks = ({ days }: Plan): PlanWeek[] =>
  Array.from({ length: Math.ceil(days.length / 7) }, (_, week) => ({
    number: week + 1,
    days: days.slice(week * 7, (week + 1) * 7).map(({ passages }, day) => ({
      number: week * 7 + day + 1,
      readings: formatReadings(passages),
    })),
  }));
