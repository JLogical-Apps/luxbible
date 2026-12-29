// Plans hidden in the app, by ID and slug, with the plan that took over from each.
const replacedPlans = [
  [
    'equipping_godly_women_through_the_bible',
    'through-the-bible',
    'cover-to-cover',
  ],
  [
    'esv_through_the_bible',
    'old-and-new-testament',
    'old-and-new-testament-in-a-year',
  ],
  [
    'esv_every_day_in_word',
    'every-day-in-the-word',
    'whole-bible-in-four-parts',
  ],
  ['esv_literary_study_bible', 'literary-study', 'whole-bible-in-four-parts'],
  [
    'heartlight_nt_psalms_proverbs',
    'new-testament-psalms-proverbs',
    'new-testament-with-psalms-and-proverbs',
  ],
  [
    'esv_gospels_and_epistles',
    'gospel-and-epistles',
    'new-testament-in-a-year',
  ],
  [
    'esv_pentateuch_and_history_of_israel',
    'pentateuch-and-history-of-israel',
    'old-testament-in-a-year',
  ],
  [
    'esv_chronicles_and_prophets',
    'chronicles-and-prophets',
    'old-testament-in-a-year',
  ],
  [
    'esv_psalms_and_wisdom_literature',
    'psalms-and-wisdom-literature',
    'psalms-in-30-days',
  ],
];

/** @type {import('next').NextConfig} */
const config = {
  async redirects() {
    return [
      {
        source: '/articles/focus',
        destination: '/articles/stop-getting-distracted',
        permanent: false,
      },
      ...replacedPlans.flatMap(([id, slug, replacement]) =>
        [id, slug].map((plan) => ({
          source: `/plans/${plan}`,
          destination: `/plans/${replacement}`,
          permanent: true,
        })),
      ),
    ];
  },
};

export default config;
