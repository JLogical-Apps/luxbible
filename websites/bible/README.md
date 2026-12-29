# Lux Bible — luxbible.app

Marketing site for the Lux Bible app. Built with **Next.js**,
**TypeScript**, and **Tailwind CSS**. No CMS — every page is composed from typed
block components in code and deployed on Vercel.

## Develop

```bash
npm install
npm run dev
```

## Build

```bash
npm run build
```

## Campaign attribution

Compact social links are mapped to Google Analytics campaign fields and
store attribution:

- `?s=fp`: Facebook profile
- `?s=ip`: Instagram profile
- `?s=id`: Instagram direct message
- `?s=ia`: Instagram boosted post
- `?s=tp`: TikTok profile
- `?s=ta`: TikTok boosted post
- `?s=yp`: YouTube profile

Boosted posts use `paid_social` as the medium and `boosted_post` as the campaign.
Direct messages use `direct_message` as the campaign.

## Design

The site follows the app's look in [`packages/style`](../../packages/style), with larger headlines and
more space. Build new pages from the shared pieces before adding styles.

- **Text:** `foreground` for titles, `foreground-soft` for body, `foreground-muted` for captions and
  labels. Don't fade text with opacity.
- **Lines:** `border-border` everywhere.
- **Corners:** `rounded-md` for buttons, `rounded-2xl` for cards and media, `rounded-full` for tags.
- **Type:** Bitter (`font-serif`) for headings and Inter for everything else, using `title-lg`, `title`,
  and `subtitle`.
- **Pieces:** `PageHeader`, `Card`, `ListRow`, `Tag`, and `Button`.

## Structure

- `app/` — routes (`page.tsx` = home, `privacy-policy/`, `resources/lxbp/`, `resources/lxn/`, `resources/lxu/`, `plans/`,
  `plans/[plan]/`).
  Pages are composed by assembling blocks.
- `components/blocks/` — content blocks (Hero pieces, FeatureShowcase, CtaButton,
  AppStoreButtons).
- `components/layout/` — `Page`, `Section`, `SiteHeader`, `SiteFooter`.
- `components/backgrounds/` — dots / grid section backgrounds.
- `components/ui/` — primitives (`Button`, `Carousel`).
- `lib/site.ts` — central config (URLs, social, store links).
- `lib/plans.ts`: the included plans that have a page, with each page's copy. `/plans/[plan]` answers
  to both the plan's app ID and its slug, and the slug is canonical.
- `data/plans/`: plan readings copied from the app by
  `tools/content/bin/generate_website_plans_json.dart`. To add a page, run it, then add an entry to
  `lib/plans.ts`. Leave out `category` to keep a seasonal plan off `/plans`. Plans only get their
  first week unless the script lists them as shareable in full, so check the publisher's terms before adding one there.
- `app/files/plans/[file]/` serves plans as `.lxbp` files built from the same data. `hasPlanFile` limits them to plans
  people may change.
- `next.config.mjs` redirects plans the app no longer lists (`BiblePlanType.isReplaced`) to the plan that took over.
  Deploy plan changes once the app version that has them is out, since each page tells readers to find the plan in Lux.
- `public/media/iphone-frame.webp` — Xcode's iPhone 15 Pro Simulator bezel for `PhoneFrame`,
  rendered with `swift scripts/render-iphone-frame.swift public/media/iphone-frame.webp` (needs
  Xcode and `cwebp`). If the screen rect it prints changes, update `PhoneFrame` to match.
- `public/media/` — screenshots, feature demo videos, logos.

## Deploy

Deployed on Vercel as a Next.js site.

The `app.luxbible.app` domain serves `/passage/<OSIS selection>` and `/plans/<plan ID>` from
this project as browser fallbacks for app links. The same routes on the main domain are regular
pages, and only the app domain sends Android visitors on
to Lux or Google Play. Assign the subdomain to this Vercel project
and serve the association files in `public/.well-known/` from it. Verify both
files are reachable over HTTPS without redirects before treating app links as live.
