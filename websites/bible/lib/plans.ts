import fiveDayBibleReading from '@/data/plans/five_day_bible_reading.json';
import { Campaign } from '@/lib/campaign';
import { formatPassage, parsePassage } from '@/lib/passage';
import { site } from '@/lib/site';

export type Plan = {
  // The plan's ID in the app, which is the only name app links understand.
  id: string;
  slug: string;
  name: string;
  pageTitle: string;
  description: string;
  tags: string[];
  overview: string[];
  goodFor: string[];
  lessSuitedFor: string[];
  source: { author: string; url: string; terms: string };
  days: { passages: string[] }[];
};

export const fiveDayPlan: Plan = {
  id: 'five_day_bible_reading',
  slug: 'five-day-bible-reading',
  name: 'Five Day Bible Reading',
  pageTitle: 'Five Day Bible Reading Plan',
  description:
    'Read the whole Bible in a year, five days a week. Each week ends with two days to catch up, review, and reflect.',
  tags: ['Whole Bible', '52 weeks', '5 days a week'],
  overview: [
    'Most reading days have four or five chapters, and never more than seven. Over the year you read every chapter of the Bible once.',
    'The Old Testament follows a roughly chronological order, so the prophets sit near the kings they spoke to. The four Gospels are spread through the year instead of read back to back.',
  ],
  goodFor: [
    'You’ve fallen behind on a daily plan and want room to catch up',
    'You want to follow the Old Testament story in order',
    'You’d like New Testament reading all year, not only at the end',
  ],
  lessSuitedFor: [
    'You want something to read all seven days',
    'You’re looking for a short reading of a chapter or so',
  ],
  source: {
    author: 'Mark Roberts, Lower Lights Publications',
    url: 'https://www.fivedaybiblereading.com/',
    terms:
      'All rights reserved. The schedule is free to copy and share, as long as it isn’t altered or sold.',
  },
  days: fiveDayBibleReading.days,
};

export const plans = [fiveDayPlan];

export const getPlan = (idOrSlug: string) =>
  plans.find(({ id, slug }) => id === idOrSlug || slug === idOrSlug);

export const getPlanHref = ({ slug }: Plan) => `/plans/${slug}`;

export const getPlanAppUrl = ({ id }: Plan) => `${site.appDomain}/plans/${id}`;

export const getPlanCampaign = ({ slug }: Plan): Campaign => ({
  source: 'lux_bible',
  medium: 'website',
  name: `plan_${slug.replaceAll('-', '_')}`,
  appleToken: `plan-${slug}`,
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
