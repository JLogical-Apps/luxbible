import { ReactNode } from 'react';

import ArticleGrid from '@/components/blocks/ArticleGrid';
import StickyDownloadBar from '@/components/blocks/StickyDownloadBar';
import Page from '@/components/layout/Page';
import PageHeader from '@/components/layout/PageHeader';
import { Article } from '@/lib/articles';

export default function ArticleIndexPage({
  tagline,
  title,
  subtitle,
  articles,
}: {
  tagline: string;
  title: ReactNode;
  subtitle: string;
  articles: Article[];
}) {
  return (
    <Page>
      <div className="container py-16 lg:py-20 xl:py-24">
        <PageHeader tagline={tagline} title={title} subtitle={subtitle} />
        <div className="mt-12 sm:mt-16">
          <ArticleGrid articles={articles} />
        </div>
      </div>
      <StickyDownloadBar />
    </Page>
  );
}
