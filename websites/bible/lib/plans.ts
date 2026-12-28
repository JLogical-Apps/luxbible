import advent from '@/data/plans/advent.json';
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
  // The plan's ID in the app. Links into Lux use it because versions up to 1.13.0 don't know the slugs.
  id: string;
  // Must match BiblePlanType.slug in the app.
  slug: string;
  name: string;
  pageTitle: string;
  // Seasonal plans have no category, which keeps them off /plans while their links still work.
  category?: PlanCategory;
  color: PlanColor;
  description: string;
  tags: string[];
  // From the app's translations, so both say the same thing.
  about: string;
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
  source: {
    author: 'Mark Roberts, Lower Lights Publications',
    url: 'https://www.fivedaybiblereading.com/',
    terms:
      'All rights reserved. The schedule is free to copy and share, as long as it isn’t altered or sold.',
  },
  color: five_day_bible_reading.color as PlanColor,
  about: five_day_bible_reading.about,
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
    source: {
      author: 'Robert Murray M’Cheyne',
      terms: 'The plan is in the public domain.',
    },
    color: mcheyne.color as PlanColor,
    about: mcheyne.about,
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
    source: { author: 'Tyndale', url: 'https://www.oneyearbibleonline.com' },
    color: one_year_chronological.color as PlanColor,
    about: one_year_chronological.about,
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
    source: {
      author: 'Equipping Godly Women',
      url: 'https://equippinggodlywomen.com/faith/read-the-bible-in-a-year/',
    },
    color: equipping_godly_women_through_the_bible.color as PlanColor,
    about: equipping_godly_women_through_the_bible.about,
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
    source: {
      author: 'Crossway',
      url: 'https://www.esv.org/learn-more/reading-plans/',
    },
    color: esv_through_the_bible.color as PlanColor,
    about: esv_through_the_bible.about,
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
    source: {
      author: 'Heartlight',
      url: 'https://www.heartlight.org/devotionals/reading_plans/otandnt/',
    },
    color: heartlight_ot_and_nt.color as PlanColor,
    about: heartlight_ot_and_nt.about,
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
    source: {
      author: 'Crossway',
      url: 'https://www.esv.org/learn-more/reading-plans/',
    },
    color: esv_every_day_in_word.color as PlanColor,
    about: esv_every_day_in_word.about,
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
    source: {
      author: 'Crossway',
      url: 'https://www.esv.org/learn-more/reading-plans/',
    },
    color: esv_literary_study_bible.color as PlanColor,
    about: esv_literary_study_bible.about,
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
    source: {
      author: 'Heartlight',
      url: 'https://www.heartlight.org/devotionals/reading_plans/topics/',
    },
    color: heartlight_different_topics.color as PlanColor,
    about: heartlight_different_topics.about,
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
    source: {
      author: 'The Navigators',
      url: 'https://www.navigators.org/resource/bible-reading-plans/',
      terms:
        'Copyright © 2005 by The Navigators. All rights reserved. Adapted from the Discipleship Journal 5x5x5 Bible Reading Plan. Permission is granted to reprint unlimited copies for non-commercial use.',
    },
    color: navigators_5x5x5_nt.color as PlanColor,
    about: navigators_5x5x5_nt.about,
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
    source: {
      author: 'Heartlight',
      url: 'https://www.heartlight.org/devotionals/reading_plans/ntpp/',
    },
    color: heartlight_nt_psalms_proverbs.color as PlanColor,
    about: heartlight_nt_psalms_proverbs.about,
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
    source: {
      author: 'Crossway',
      url: 'https://www.esv.org/learn-more/reading-plans/',
    },
    color: esv_gospels_and_epistles.color as PlanColor,
    about: esv_gospels_and_epistles.about,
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
    source: {
      author: 'Crossway',
      url: 'https://www.esv.org/learn-more/reading-plans/',
    },
    color: esv_pentateuch_and_history_of_israel.color as PlanColor,
    about: esv_pentateuch_and_history_of_israel.about,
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
    source: {
      author: 'Crossway',
      url: 'https://www.esv.org/learn-more/reading-plans/',
    },
    color: esv_chronicles_and_prophets.color as PlanColor,
    about: esv_chronicles_and_prophets.about,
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
    source: {
      author: 'Crossway',
      url: 'https://www.esv.org/learn-more/reading-plans/',
    },
    color: esv_psalms_and_wisdom_literature.color as PlanColor,
    about: esv_psalms_and_wisdom_literature.about,
    days: esv_psalms_and_wisdom_literature.days,
  },
  {
    id: 'advent',
    slug: 'advent',
    name: 'Advent',
    pageTitle: 'Advent Bible Reading Plan',
    description:
      'Read toward Christmas with daily passages and study notes, following the people who waited for and welcomed Jesus.',
    tags: ['Christmas season', '27 days', 'Study notes'],
    source: { author: 'Lux' },
    color: advent.color as PlanColor,
    about:
      'Most days follow one person in the story, from Eve and Abraham to Mary, the shepherds, and the Magi. The last six days turn to the work of the Father, Son, and Holy Spirit. In Lux, each day also has study notes, a closer look at a Hebrew or Greek word, and a question to reflect on.',
    days: advent.days,
  },
];

export const listedPlans = plans.filter(({ category }) => category);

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
