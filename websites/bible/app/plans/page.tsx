import { Metadata } from 'next';
import Link from 'next/link';

import DownloadSection from '@/components/blocks/DownloadSection';
import StickyDownloadBar from '@/components/blocks/StickyDownloadBar';
import Page from '@/components/layout/Page';
import PageHeader from '@/components/layout/PageHeader';
import Card from '@/components/ui/Card';
import PlanThumbnail from '@/components/ui/PlanThumbnail';
import Tag from '@/components/ui/Tag';
import { getPlanHref, listedPlans, PlanCategory } from '@/lib/plans';

const title = 'Bible Reading Plans';
const description = `Compare ${listedPlans.length} free Bible reading plans, see what you’d read in the first week, and follow the one that fits you in Lux.`;

export const metadata: Metadata = {
  title,
  description,
  alternates: { canonical: '/plans' },
  openGraph: {
    title,
    description,
    url: '/plans',
    images: '/opengraph-image',
  },
};

const categories: { category: PlanCategory; title: string }[] = [
  { category: 'wholeBible', title: 'Whole Bible' },
  { category: 'newTestament', title: 'New Testament' },
  { category: 'oldTestament', title: 'Old Testament' },
];

export default function PlansPage() {
  return (
    <Page>
      <div className="container max-w-6xl py-16 lg:py-20 xl:py-24">
        <PageHeader
          tagline="Lux Bible"
          title="Bible Plans"
          subtitle={description}
        />
        {categories.map(({ category, title }) => (
          <section key={category} className="mt-16">
            <h2 className="title">{title}</h2>
            <div className="mt-8 grid gap-4 md:grid-cols-2 lg:grid-cols-3">
              {listedPlans
                .filter((plan) => plan.category === category)
                .map((plan) => (
                  <Card
                    key={plan.id}
                    asChild
                    className="flex gap-4 p-4 transition hover:brightness-125"
                  >
                    <Link href={getPlanHref(plan)}>
                      <PlanThumbnail plan={plan} />
                      <div className="flex min-w-0 flex-col">
                        <h3 className="font-medium text-foreground">
                          {plan.name}
                        </h3>
                        <p className="mb-3 mt-1 text-sm text-foreground-soft">
                          {plan.description}
                        </p>
                        <div className="mt-auto flex flex-wrap gap-2">
                          {plan.tags.slice(1).map((tag) => (
                            <Tag key={tag}>{tag}</Tag>
                          ))}
                        </div>
                      </div>
                    </Link>
                  </Card>
                ))}
            </div>
          </section>
        ))}
      </div>
      <DownloadSection subtitle="Every plan here is included in Lux, free and with no ads or account." />
      <StickyDownloadBar />
    </Page>
  );
}
