import { IconCheck, IconX } from '@tabler/icons-react';
import { Metadata } from 'next';
import { notFound } from 'next/navigation';
import { ReactNode } from 'react';

import AndroidAppRedirect from '@/components/blocks/AndroidAppRedirect';
import DownloadCtaButton from '@/components/blocks/DownloadCtaButton';
import DownloadSection from '@/components/blocks/DownloadSection';
import OpenInAppButton from '@/components/blocks/OpenInAppButton';
import PlanSchedule from '@/components/blocks/PlanSchedule';
import PlanWeekRows from '@/components/blocks/PlanWeekRows';
import StickyDownloadBar from '@/components/blocks/StickyDownloadBar';
import Page from '@/components/layout/Page';
import PageHeader from '@/components/layout/PageHeader';
import Card from '@/components/ui/Card';
import ListRow from '@/components/ui/ListRow';
import Tag from '@/components/ui/Tag';
import {
  getPlan,
  getPlanAppUrl,
  getPlanCampaign,
  getPlanHref,
  getPlanWeeks,
  plans,
} from '@/lib/plans';
import { site } from '@/lib/site';

type Props = { params: { plan: string } };

export const dynamicParams = false;

// Shared app links use the plan's ID, so both it and the slug show the page.
export const generateStaticParams = () =>
  plans.flatMap(({ id, slug }) => [{ plan: id }, { plan: slug }]);

export function generateMetadata({ params }: Props): Metadata {
  const plan = getPlan(params.plan);
  if (!plan) return {};

  const { pageTitle: title, description } = plan;
  const url = getPlanHref(plan);
  return {
    title,
    description,
    alternates: { canonical: url },
    openGraph: { title, description, url },
    itunes: { appId: site.appStoreId, appArgument: getPlanAppUrl(plan) },
  };
}

function PlanSection({
  title,
  subtitle,
  children,
}: {
  title: string;
  subtitle?: string;
  children: ReactNode;
}) {
  return (
    <section className="mt-16 sm:mt-20">
      <h2 className="title">{title}</h2>
      {subtitle && <p className="subtitle mt-3">{subtitle}</p>}
      <div className="mt-8">{children}</div>
    </section>
  );
}

export default function PlanPage({ params }: Props) {
  const plan = getPlan(params.plan);
  if (!plan) notFound();

  const campaign = getPlanCampaign(plan);
  const weeks = getPlanWeeks(plan);
  const fits = [
    { title: 'A good fit if', items: plan.goodFor, Icon: IconCheck },
    {
      title: 'Maybe not if',
      items: plan.lessSuitedFor,
      Icon: IconX,
    },
  ];

  return (
    <Page>
      <div className="container max-w-4xl py-16 lg:py-20 xl:py-24">
        <PageHeader
          tagline="Bible Reading Plan"
          title={plan.name}
          subtitle={plan.description}
        >
          <div className="mt-6 flex flex-wrap gap-2">
            {plan.tags.map((tag) => (
              <Tag key={tag}>{tag}</Tag>
            ))}
          </div>
          <div id="hero-download" className="mt-8 flex flex-wrap gap-3">
            <DownloadCtaButton
              appStoreUrl={site.appStoreUrl}
              appStoreProviderToken={site.appStoreProviderToken}
              googlePlayUrl={site.googlePlayUrl}
              defaultCampaign={campaign}
            />
            <OpenInAppButton href={getPlanAppUrl(plan)} />
          </div>
          <p className="mt-4 text-sm text-foreground-muted">
            Free · No ads · No account
          </p>
        </PageHeader>

        <PlanSection title="Your First Week">
          <Card className="py-2">
            <PlanWeekRows week={weeks[0]} />
          </Card>
        </PlanSection>

        <PlanSection title="Is This Plan for You?">
          <div className="space-y-4 text-foreground-soft leading-7">
            {plan.overview.map((paragraph) => (
              <p key={paragraph}>{paragraph}</p>
            ))}
          </div>
          <div className="mt-8 grid gap-4 md:grid-cols-2">
            {fits.map(({ title, items, Icon }) => (
              <Card key={title}>
                <h3 className="font-serif text-lg font-bold">{title}</h3>
                <ul className="mt-4 space-y-3 text-foreground-soft">
                  {items.map((item) => (
                    <li key={item} className="flex gap-3">
                      <Icon
                        size={20}
                        className="mt-0.5 shrink-0 text-foreground-muted"
                      />
                      {item}
                    </li>
                  ))}
                </ul>
              </Card>
            ))}
          </div>
        </PlanSection>

        <PlanSection title="Start It in Lux">
          <ol>
            <ListRow
              leading="1"
              title="Download Lux"
              subtitle="It’s free on iPhone, iPad, and Android."
            />
            <ListRow
              leading="2"
              title="Find the plan"
              subtitle={`Open Bible Plans, tap +, and choose ${plan.name}.`}
            />
            <ListRow
              leading="3"
              title="Tap Start Plan"
              subtitle="Read at your own pace, or set an end date and let Lux show whether you’re on track. You can start on any day of the year."
            />
          </ol>
        </PlanSection>

        <PlanSection
          title="Full Schedule"
          subtitle="Every reading, week by week."
        >
          <PlanSchedule weeks={weeks} />
          <p className="mt-8 text-sm text-foreground-muted">
            {plan.name} is by {plan.source.author}. {plan.source.terms}{' '}
            <a
              href={plan.source.url}
              target="_blank"
              className="text-foreground-soft underline"
            >
              Visit the publisher
            </a>
          </p>
        </PlanSection>
      </div>

      <DownloadSection
        defaultCampaign={campaign}
        subtitle={`Follow ${plan.name} in Lux, free and with no ads or account.`}
      />
      <StickyDownloadBar
        title={plan.name}
        showAfterId="hero-download"
        defaultCampaign={campaign}
      />
      <AndroidAppRedirect
        googlePlayUrl={site.googlePlayUrl}
        defaultCampaign={campaign}
      />
    </Page>
  );
}
