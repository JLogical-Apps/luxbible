import advent from '@/data/plans/advent.json';
import five_day_bible_reading from '@/data/plans/five_day_bible_reading.json';
import mcheyne from '@/data/plans/mcheyne.json';
import one_year_chronological from '@/data/plans/one_year_chronological.json';
import heartlight_ot_and_nt from '@/data/plans/heartlight_ot_and_nt.json';
import heartlight_different_topics from '@/data/plans/heartlight_different_topics.json';
import navigators_5x5x5_nt from '@/data/plans/navigators_5x5x5_nt.json';
import cover_to_cover from '@/data/plans/cover_to_cover.json';
import old_and_new_testament_in_a_year from '@/data/plans/old_and_new_testament_in_a_year.json';
import whole_bible_in_four_parts from '@/data/plans/whole_bible_in_four_parts.json';
import new_testament_with_psalms_and_proverbs from '@/data/plans/new_testament_with_psalms_and_proverbs.json';
import new_testament_in_90_days from '@/data/plans/new_testament_in_90_days.json';
import gospels_in_30_days from '@/data/plans/gospels_in_30_days.json';
import new_testament_in_a_year from '@/data/plans/new_testament_in_a_year.json';
import old_testament_in_a_year from '@/data/plans/old_testament_in_a_year.json';
import psalms_in_30_days from '@/data/plans/psalms_in_30_days.json';
import proverbs_in_31_days from '@/data/plans/proverbs_in_31_days.json';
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

type PlanSource = {
  author: string;
  url?: string;
  terms?: string;
  termsUrl?: string;
};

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
  details: { dailyReading: string; coverage: string; omissions?: string };
  source: PlanSource;
  // Only the first week when the publisher's terms don't allow sharing the whole schedule.
  days: { passages: string[] }[];
};

const luxPublicDomainSource: PlanSource = {
  author: 'Lux',
  terms:
    'Lux has dedicated this plan to the public domain under CC0. You can copy, change, share, or sell it, with no permission or credit needed.',
  termsUrl: 'https://creativecommons.org/publicdomain/zero/1.0/',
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
  details: five_day_bible_reading,
  days: five_day_bible_reading.days,
};

export const plans: Plan[] = [
  {
    id: 'cover_to_cover',
    slug: 'cover-to-cover',
    name: 'Cover to Cover',
    pageTitle: 'Cover to Cover Bible Reading Plan',
    category: 'wholeBible',
    description: 'Read the whole Bible in a year, from Genesis to Revelation.',
    tags: ['Whole Bible', '365 days', 'One book at a time'],
    source: luxPublicDomainSource,
    color: cover_to_cover.color as PlanColor,
    details: cover_to_cover,
    days: cover_to_cover.days,
  },
  {
    id: 'old_and_new_testament_in_a_year',
    slug: 'old-and-new-testament-in-a-year',
    name: 'Old and New Testament in a Year',
    pageTitle: 'Old and New Testament in a Year Reading Plan',
    category: 'wholeBible',
    description:
      'Read the whole Bible in a year, with a reading from each Testament every day.',
    tags: ['Whole Bible', '365 days', '2 readings a day'],
    source: luxPublicDomainSource,
    color: old_and_new_testament_in_a_year.color as PlanColor,
    details: old_and_new_testament_in_a_year,
    days: old_and_new_testament_in_a_year.days,
  },
  {
    id: 'whole_bible_in_four_parts',
    slug: 'whole-bible-in-four-parts',
    name: 'Whole Bible in Four Parts',
    pageTitle: 'Whole Bible in Four Parts Reading Plan',
    category: 'wholeBible',
    description:
      'Read the whole Bible in a year, with four readings a day from the Old Testament, Psalms, the Gospels and Acts, and the letters and Revelation.',
    tags: ['Whole Bible', '365 days', '4 readings a day'],
    source: luxPublicDomainSource,
    color: whole_bible_in_four_parts.color as PlanColor,
    details: whole_bible_in_four_parts,
    days: whole_bible_in_four_parts.days,
  },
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
    details: mcheyne,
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
    details: one_year_chronological,
    days: one_year_chronological.days,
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
    details: heartlight_ot_and_nt,
    days: heartlight_ot_and_nt.days,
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
    details: heartlight_different_topics,
    days: heartlight_different_topics.days,
  },
  {
    id: 'new_testament_with_psalms_and_proverbs',
    slug: 'new-testament-with-psalms-and-proverbs',
    name: 'New Testament with Psalms and Proverbs',
    pageTitle: 'New Testament with Psalms and Proverbs Reading Plan',
    category: 'newTestament',
    description:
      'Read the New Testament in a year, with a psalm or part of Proverbs each day.',
    tags: ['New Testament and wisdom', '365 days', 'Short readings'],
    source: luxPublicDomainSource,
    color: new_testament_with_psalms_and_proverbs.color as PlanColor,
    details: new_testament_with_psalms_and_proverbs,
    days: new_testament_with_psalms_and_proverbs.days,
  },
  {
    id: 'new_testament_in_a_year',
    slug: 'new-testament-in-a-year',
    name: 'New Testament in a Year',
    pageTitle: 'New Testament in a Year Reading Plan',
    category: 'newTestament',
    description:
      'Read the New Testament in a year, from Matthew to Revelation.',
    tags: ['New Testament', '365 days', '1 chapter or less a day'],
    source: luxPublicDomainSource,
    color: new_testament_in_a_year.color as PlanColor,
    details: new_testament_in_a_year,
    days: new_testament_in_a_year.days,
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
    details: navigators_5x5x5_nt,
    days: navigators_5x5x5_nt.days,
  },
  {
    id: 'new_testament_in_90_days',
    slug: 'new-testament-in-90-days',
    name: 'New Testament in 90 Days',
    pageTitle: 'New Testament in 90 Days Reading Plan',
    category: 'newTestament',
    description: 'Read the whole New Testament in about three months.',
    tags: ['New Testament', '90 days', 'About 3 chapters a day'],
    source: luxPublicDomainSource,
    color: new_testament_in_90_days.color as PlanColor,
    details: new_testament_in_90_days,
    days: new_testament_in_90_days.days,
  },
  {
    id: 'gospels_in_30_days',
    slug: 'gospels-in-30-days',
    name: 'Gospels in 30 Days',
    pageTitle: 'Gospels in 30 Days Reading Plan',
    category: 'newTestament',
    description: 'Read Matthew, Mark, Luke, and John in a month.',
    tags: ['New Testament', '30 days', 'About 3 chapters a day'],
    source: luxPublicDomainSource,
    color: gospels_in_30_days.color as PlanColor,
    details: gospels_in_30_days,
    days: gospels_in_30_days.days,
  },
  {
    id: 'old_testament_in_a_year',
    slug: 'old-testament-in-a-year',
    name: 'Old Testament in a Year',
    pageTitle: 'Old Testament in a Year Reading Plan',
    category: 'oldTestament',
    description: 'Read the Old Testament in a year, from Genesis to Malachi.',
    tags: ['Old Testament', '365 days', '2-3 chapters a day'],
    source: luxPublicDomainSource,
    color: old_testament_in_a_year.color as PlanColor,
    details: old_testament_in_a_year,
    days: old_testament_in_a_year.days,
  },
  {
    id: 'psalms_in_30_days',
    slug: 'psalms-in-30-days',
    name: 'Psalms in 30 Days',
    pageTitle: 'Psalms in 30 Days Reading Plan',
    category: 'oldTestament',
    description: 'Read all 150 psalms in a month.',
    tags: ['Old Testament', '30 days', 'About 5 psalms a day'],
    source: luxPublicDomainSource,
    color: psalms_in_30_days.color as PlanColor,
    details: psalms_in_30_days,
    days: psalms_in_30_days.days,
  },
  {
    id: 'proverbs_in_31_days',
    slug: 'proverbs-in-31-days',
    name: 'Proverbs in 31 Days',
    pageTitle: 'Proverbs in 31 Days Reading Plan',
    category: 'oldTestament',
    description: 'Read a chapter of Proverbs each day for a month.',
    tags: ['Old Testament', '31 days', '1 chapter a day'],
    source: luxPublicDomainSource,
    color: proverbs_in_31_days.color as PlanColor,
    details: proverbs_in_31_days,
    days: proverbs_in_31_days.days,
  },
  {
    id: 'advent',
    slug: 'advent',
    name: 'Advent',
    pageTitle: 'Advent Bible Reading Plan',
    description:
      'Read toward Christmas with daily passages and study notes, following the people who waited for and welcomed Jesus.',
    tags: ['Christmas season', '27 days', 'Study notes'],
    source: luxPublicDomainSource,
    color: advent.color as PlanColor,
    details: advent,
    days: advent.days,
  },
];

export const listedPlans = plans.filter(({ category }) => category);

export const hasFullSchedule = ({ days }: Plan) => days.length > 7;

// People can edit these files, so they're only for plans that Lux made or that are in the public domain. Advent's page
// data leaves out its study notes, so a file made from it would be incomplete.
export const hasPlanFile = ({ id, category, source }: Plan) =>
  id === 'mcheyne' || (source.author === 'Lux' && !!category);

export const getPlanFileHref = ({ slug }: Plan) => `/files/plans/${slug}.lxbp`;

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
