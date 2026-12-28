import { Metadata } from 'next';

import StickyDownloadBar from '@/components/blocks/StickyDownloadBar';
import Page from '@/components/layout/Page';
import PageHeader from '@/components/layout/PageHeader';
import Prose from '@/components/layout/Prose';
import { site } from '@/lib/site';

const description =
  'What a .lxu file is, what it holds, and how to use one to back up your Lux Bible data or move it to another device.';

export const metadata: Metadata = {
  title: 'The .lxu User Data Format',
  description,
  openGraph: {
    title: 'The .lxu User Data Format',
    description,
    url: `${site.domain}/resources/lxu`,
    type: 'article',
    images: '/opengraph-image',
  },
};

const structureExample = `{
  "user": {
    "annotations": [],
    "notebooks": [],
    "bookmarkById": {},
    "planProgressByType": {},
    ...
  },
  "customPlans": {},
  "planHistory": {}
}`;

export default function LxuFormatPage() {
  return (
    <Page>
      <div className="container max-w-4xl py-16 lg:py-20 xl:py-24">
        <PageHeader
          tagline="Resources"
          title="The .lxu User Data Format"
          subtitle={
            <>
              A <code>.lxu</code> file is a copy of everything you&apos;ve made
              and set up in Lux. Export one to keep as a backup or to move to
              another device.
            </>
          }
          className="mx-auto"
        />

        <div className="mx-auto mt-12 max-w-3xl">
          <Prose>
            <h2>What&apos;s inside</h2>

            <ul>
              <li>
                Your annotations, including notes, along with your notebooks and
                highlight styles
              </li>
              <li>Your bookmarks</li>
              <li>
                Bible plans you&apos;ve created, your progress and reflection
                answers in every plan, and your plan history
              </li>
              <li>Your recent chapters and searches</li>
              <li>
                Your settings, such as translations, theme, toolbars, and
                reminders
              </li>
            </ul>

            <p>
              The file isn&apos;t encrypted, so anyone who has it can read your
              notes. Keep it somewhere private.
            </p>

            <h2>Exporting your data</h2>

            <p>
              In Lux, open More and choose Export Data under Your Data. You can
              share the file to another app or device, or download it. The
              export is a copy from that moment, so later changes aren&apos;t
              added to it.
            </p>

            <h2 id="importing">Importing into Lux</h2>

            <p>
              Open the <code>.lxu</code> file with Lux, or open More and choose
              Import Data under Your Data. Lux shows what will be deleted and
              what will be imported before anything changes.
            </p>

            <ul>
              <li>
                <strong>Importing replaces everything.</strong> The data already
                on that device is deleted, not merged, and this can&apos;t be
                undone. Export it first if you might want it back.
              </li>
              <li>
                Update Lux on both devices first. A file from a newer version
                may not import into an older one.
              </li>
              <li>
                If Lux can&apos;t read the whole file, it doesn&apos;t import
                any of it, and your current data stays as it was.
              </li>
            </ul>

            <p>
              To add a single notebook or plan without replacing anything, share
              it as a <a href="/resources/lxn">.lxn notebook</a> or a{' '}
              <a href="/resources/lxbp">.lxbp plan</a> instead.
            </p>

            <h2>File structure</h2>

            <p>A file is plain JSON with three top-level fields:</p>

            <ul>
              <li>
                <code>user</code>: annotations, notebooks, bookmarks, plan
                progress, and settings.
              </li>
              <li>
                <code>customPlans</code>: the plans you&apos;ve created, by ID.
              </li>
              <li>
                <code>planHistory</code>: plans you&apos;ve finished or stopped,
                by ID.
              </li>
            </ul>

            <pre>
              <code>{structureExample}</code>
            </pre>

            <p>
              You&apos;re welcome to read your own data from it. The details
              follow how Lux stores things and can change between versions, so
              this page isn&apos;t a full spec, and we don&apos;t recommend
              writing or editing these files. To make something for Lux by hand,
              with AI, or in another tool, use <a href="/resources/lxn">.lxn</a>{' '}
              or <a href="/resources/lxbp">.lxbp</a>.
            </p>
          </Prose>
        </div>
      </div>
      <StickyDownloadBar />
    </Page>
  );
}
