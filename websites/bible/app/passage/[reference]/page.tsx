import type { Metadata } from 'next';

import AppStoreButtons from '@/components/blocks/AppStoreButtons';
import DownloadQrCode from '@/components/blocks/DownloadQrCode';
import AndroidAppRedirect from '@/components/blocks/AndroidAppRedirect';
import Page from '@/components/layout/Page';
import { getPassageText } from '@/lib/bible';
import { passageShareCampaign } from '@/lib/campaign';
import { formatPassage } from '@/lib/passage';
import { site } from '@/lib/site';
import { truncateText } from '@/lib/utils';

type Props = { params: { reference: string } };

// An empty list makes every passage render on its first request and cache from then on.
export const generateStaticParams = () => [];

export function generateMetadata({ params }: Props): Metadata {
  const osisId = decodeURIComponent(params.reference);
  const reference = formatPassage(osisId);
  const title = reference
    ? `${reference} in Lux Bible`
    : 'Passage in Lux Bible';
  const text = getPassageText(osisId);
  const description = text
    ? truncateText(text, 200)
    : 'Open this passage in Lux Bible.';
  const url = `${site.appDomain}/passage/${encodeURIComponent(
    params.reference,
  )}`;
  return {
    title: { absolute: title },
    description,
    openGraph: { title, description, url },
    itunes: { appId: site.appStoreId, appArgument: url },
  };
}

export default function PassagePage({ params }: Props) {
  const reference = formatPassage(decodeURIComponent(params.reference));

  return (
    <Page>
      <div className="container flex flex-col items-center gap-6 py-32 text-center">
        <h1 className="title-lg">
          {reference ? `Read ${reference} in Lux Bible` : 'Read in Lux Bible'}
        </h1>
        <p className="subtitle">
          Open this passage in Lux Bible. If the app is not installed, get it
          for free.
        </p>
        <AppStoreButtons
          appStoreUrl={site.appStoreUrl}
          appStoreProviderToken={site.appStoreProviderToken}
          googlePlayUrl={site.googlePlayUrl}
          defaultCampaign={passageShareCampaign}
          qrCode={<DownloadQrCode />}
        />
        <AndroidAppRedirect
          googlePlayUrl={site.googlePlayUrl}
          defaultCampaign={passageShareCampaign}
        />
      </div>
    </Page>
  );
}
