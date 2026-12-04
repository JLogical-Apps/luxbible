'use client';

import { useEffect } from 'react';

import { trackStoreNavigation } from '@/lib/analytics';
import { getCampaign, getStoreUrl } from '@/lib/campaign';
import { site } from '@/lib/site';
import { getPreferredStore } from '@/lib/store';

// Waits briefly for the store_navigation event to send, since leaving first would drop it. Visitors on a
// computer stay on the page and use its store buttons instead.
export default function StoreRedirect() {
  useEffect(() => {
    const store = getPreferredStore(navigator);
    if (!store) return;

    const campaign = getCampaign(window.location.search);
    const href =
      store === 'app-store'
        ? getStoreUrl({
            href: site.appStoreUrl,
            store,
            campaign,
            appleProviderToken: site.appStoreProviderToken,
          })
        : getStoreUrl({ href: site.googlePlayUrl, store, campaign });

    let isRedirected = false;
    const redirect = () => {
      if (isRedirected) return;
      isRedirected = true;
      window.location.replace(href);
    };

    trackStoreNavigation(store, campaign, redirect);
    const timeout = setTimeout(redirect, 1500);
    return () => clearTimeout(timeout);
  }, []);

  return null;
}
