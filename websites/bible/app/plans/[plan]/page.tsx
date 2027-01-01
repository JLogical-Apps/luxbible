import { Metadata } from 'next';
import Link from 'next/link';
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
import PlanThumbnail from '@/components/ui/PlanThumbnail';
import {
  getPlan,
  getPlanAppUrl,
  getPlanCampaign,
  getPlanFileHref,
  getPlanHref,
  getPlanWeeks,
  hasFullSchedule,
  hasPlanFile,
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

  return (
    <Page>
      <div className="container max-w-4xl py-16 lg:py-20 xl:py-24">
        <PageHeader
          leading={<PlanThumbnail plan={plan} size="lg" />}
          tagline={
            <>
              <Link href="/plans">Bible Plans</Link>
              <span className="font-normal text-foreground-muted">
                {' '}
                / {plan.name}
              </span>
            </>
          }
          title={plan.name}
          caption={plan.tags.join(' · ')}
          subtitle={plan.description}
        >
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

        <PlanSection title="About This Plan">
          <ul>
            <ListRow
              title="Daily Reading Structure"
              subtitle={plan.details.dailyReading}
            />
            <ListRow title="What’s Covered" subtitle={plan.details.coverage} />
            {plan.details.omissions && (
              <ListRow
                title="What’s Not Covered"
                subtitle={plan.details.omissions}
              />
            )}
          </ul>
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

        {hasFullSchedule(plan) && (
          <PlanSection
            title="Full Schedule"
            subtitle="Every reading, week by week."
          >
            <PlanSchedule weeks={weeks} />
            {hasPlanFile(plan) && (
              <p className="mt-6 text-sm text-foreground-muted">
                This plan is in the public domain. Want to change it or share it
                with a group?{' '}
                <a
                  href={getPlanFileHref(plan)}
                  className="text-foreground-soft underline"
                >
                  Download it as a .lxbp file
                </a>
                , edit it with any text editor or AI, and import it into Lux.{' '}
                <Link
                  href="/resources/lxbp"
                  className="text-foreground-soft underline"
                >
                  How the format works
                </Link>
              </p>
            )}
          </PlanSection>
        )}

        <p className="mt-8 text-sm text-foreground-muted">
          {plan.name} is by {plan.source.author}. {plan.source.terms}{' '}
          {plan.source.termsUrl && (
            <a
              href={plan.source.termsUrl}
              target="_blank"
              className="text-foreground-soft underline"
            >
              Read the CC0 terms
            </a>
          )}
          {plan.source.url && (
            <a
              href={plan.source.url}
              target="_blank"
              className="text-foreground-soft underline"
            >
              Visit the publisher
            </a>
          )}
        </p>
      </div>

      <DownloadSection
        defaultCampaign={campaign}
        subtitle={`Follow ${plan.name} in Lux, free and with no ads or account.`}
      />
      <StickyDownloadBar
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
