import { ReactNode } from 'react';

import AppStoreButtons from '@/components/blocks/AppStoreButtons';
import DownloadQrCode from '@/components/blocks/DownloadQrCode';
import Section from '@/components/layout/Section';
import { Campaign } from '@/lib/campaign';
import { site } from '@/lib/site';

export default function DownloadSection({
  defaultCampaign,
  subtitle = site.description,
  children,
}: {
  defaultCampaign?: Campaign;
  subtitle?: ReactNode;
  children?: ReactNode;
}) {
  return (
    <Section
      id="download"
      contained
      align="responsive"
      title={
        <>
          Download Lux for <span className="gradient-heading">Free</span>
        </>
      }
      subtitle={subtitle}
    >
      <div className="flex flex-col gap-12">
        <AppStoreButtons
          appStoreUrl={site.appStoreUrl}
          appStoreProviderToken={site.appStoreProviderToken}
          googlePlayUrl={site.googlePlayUrl}
          defaultCampaign={defaultCampaign}
          qrCode={<DownloadQrCode />}
        />
        {children}
      </div>
    </Section>
  );
}
