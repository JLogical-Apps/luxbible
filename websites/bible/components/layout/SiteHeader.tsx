import Link from 'next/link';

import { site } from '@/lib/site';

export default function SiteHeader() {
  return (
    <header className="sticky top-0 z-50 w-full border-b border-border bg-background/95 backdrop-blur supports-[backdrop-filter]:bg-background/60">
      <div className="container flex h-14 max-w-screen-2xl items-center justify-between">
        <Link href="/" className="flex items-center no-underline">
          {/* eslint-disable-next-line @next/next/no-img-element */}
          <img
            src="/media/lux-logo.svg"
            alt={`${site.name} logo`}
            className="rounded-[24%]"
            style={{ width: 'auto', height: '40px' }}
          />
        </Link>
        <nav aria-label="Main navigation" className="flex items-center gap-6">
          <Link href="/plans" className="text-sm font-semibold">
            Bible Plans
          </Link>
          <Link href="/articles" className="text-sm font-semibold">
            Articles
          </Link>
        </nav>
      </div>
    </header>
  );
}
