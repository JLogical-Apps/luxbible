import type { Metadata } from 'next';

import AppStoreButtons from '@/components/blocks/AppStoreButtons';
import StoreRedirect from '@/components/blocks/StoreRedirect';
import Page from '@/components/layout/Page';
import { site } from '@/lib/site';

export const metadata: Metadata = {
  title: 'Get Lux Bible',
  robots: { index: false },
};

export default function GetPage() {
  return (
    <Page>
      <div className="container flex flex-col items-center gap-6 py-32 text-center">
        <h1 className="title-lg">Get Lux Bible</h1>
        <p className="subtitle">Free forever, with no ads and no account.</p>
        <AppStoreButtons
          appStoreUrl={site.appStoreUrl}
          appStoreProviderToken={site.appStoreProviderToken}
          googlePlayUrl={site.googlePlayUrl}
        />
        <StoreRedirect />
      </div>
    </Page>
  );
}
