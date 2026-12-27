'use client';

import { useEffect, useState } from 'react';

import { Button } from '@/components/ui/Button';
import { site } from '@/lib/site';
import { getPreferredStore } from '@/lib/store';

// Only phones and tablets can open Lux. Browsers don't hand a link to an app from its own domain, so it's
// hidden there too.
export default function OpenInAppButton({ href }: { href: string }) {
  const [appHref, setAppHref] = useState<string>();

  useEffect(() => {
    if (!getPreferredStore(navigator)) return;
    if (window.location.origin === site.appDomain) return;
    setAppHref(`${href}${window.location.search}`);
  }, [href]);

  if (!appHref) return null;

  return (
    <Button variant="outline" asChild>
      <a href={appHref}>Open in Lux</a>
    </Button>
  );
}
