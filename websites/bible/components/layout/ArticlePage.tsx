import { ReactNode } from 'react';

import DownloadSection from '@/components/blocks/DownloadSection';
import StickyDownloadBar from '@/components/blocks/StickyDownloadBar';
import ArticleTableOfContents from '@/components/layout/ArticleTableOfContents';
import type { ArticleTableOfContentsItem } from '@/components/layout/ArticleTableOfContents';
import Page from '@/components/layout/Page';
import PageHeader from '@/components/layout/PageHeader';
import Prose from '@/components/layout/Prose';
import { Article } from '@/lib/articles';

export default function ArticlePage({
  article,
  children,
  tableOfContents = [],
}: {
  article: Article;
  children: ReactNode;
  tableOfContents?: ArticleTableOfContentsItem[];
}) {
  return (
    <Page>
      <article className="container max-w-4xl py-16 lg:py-20 xl:py-24">
        <PageHeader
          tagline={article.category}
          title={article.title}
          subtitle={article.description}
          className="mx-auto"
        />

        <div className="relative mx-auto mt-12 max-w-3xl">
          {tableOfContents.length > 0 && (
            <aside className="absolute bottom-0 right-full top-0 mr-10 hidden w-52 xl:block">
              <ArticleTableOfContents items={tableOfContents} />
            </aside>
          )}

          <Prose>
            {children}
            <div className="clear-both" />
          </Prose>
        </div>
      </article>
      <DownloadSection />
      <StickyDownloadBar />
    </Page>
  );
}
