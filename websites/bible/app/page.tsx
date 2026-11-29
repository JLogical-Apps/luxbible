import { IconBrandDiscordFilled } from '@tabler/icons-react';
import { Metadata } from 'next';
import Image from 'next/image';

import AdventFeature from '@/components/blocks/AdventFeature';
import AdventSeasonGate from '@/components/blocks/AdventSeasonGate';
import AppStoreScreenshots from '@/components/blocks/AppStoreScreenshots';
import CtaButton from '@/components/blocks/CtaButton';
import DownloadCtaButton from '@/components/blocks/DownloadCtaButton';
import DownloadSection from '@/components/blocks/DownloadSection';
import FeatureShowcase from '@/components/blocks/FeatureShowcase';
import StickyDownloadBar from '@/components/blocks/StickyDownloadBar';
import Testimonials from '@/components/blocks/Testimonials';
import UpcomingAdventProvider from '@/components/blocks/UpcomingAdventProvider';
import Page from '@/components/layout/Page';
import Section from '@/components/layout/Section';
import { lightButtonVars } from '@/lib/palettes';
import { site } from '@/lib/site';

// Keeps the seasonal Advent feature current without a redeploy.
export const revalidate = 86400;

export const metadata: Metadata = {
  alternates: { canonical: '/' },
};

export default function HomePage() {
  return (
    <Page>
      <Section
        background="dots"
        align="center"
        titleSize="lg"
        useH1
        tagline={site.name}
        title={
          <span className="gradient-heading">
            Scripture Deserves Better Software
          </span>
        }
        subtitle={
          <>
            Powerful study tools. Beautifully designed. Works offline.{' '}
            <span className="gradient-heading">Free forever.</span>
          </>
        }
        mediaBelow={
          <>
            <Image
              src="/media/hero-screenshots.png"
              alt="Lux Bible app screenshots"
              width={1444}
              height={1532}
              priority
              className="hidden md:block mx-auto h-auto w-full rounded-2xl"
            />
            <Image
              src="/media/hero-screenshots-mobile.png"
              alt="Lux Bible app screenshots"
              width={1214}
              height={1583}
              priority
              className="block md:hidden mx-auto h-auto w-full rounded-2xl"
            />
          </>
        }
      >
        <div id="hero-download" className="flex flex-center gap-4">
          <CtaButton
            text="Learn More"
            href="#built-for-readers"
            variant="ghost"
          />
          <DownloadCtaButton
            appStoreUrl={site.appStoreUrl}
            appStoreProviderToken={site.appStoreProviderToken}
            googlePlayUrl={site.googlePlayUrl}
          />
        </div>
      </Section>

      <UpcomingAdventProvider>
        <AdventSeasonGate>
          <AdventFeature />
        </AdventSeasonGate>
      </UpcomingAdventProvider>

      <Section
        id="built-for-readers"
        align="start"
        title="Built for Readers"
        subtitle="A distraction-free Bible experience designed for clarity, speed, and focus."
      >
        <FeatureShowcase
          features={[
            {
              title: 'Read without distraction',
              subtitle:
                'The Bible takes center stage. Toolbars stay out of your way until you need them.',
              video: '/media/videos/read-without-distraction.webm',
            },
            {
              title: 'Follow a Bible plan',
              subtitle:
                'Follow guided Bible plans that give your reading a clear path and a simple next step.',
              video: '/media/videos/bible-plans.webm',
            },
            {
              title: 'Go anywhere, instantly',
              subtitle:
                'Jump to any chapter by typing a reference. Your recent passages and bookmarks are always a tap away. Swipe the toolbar to go back.',
              video: '/media/videos/go-anywhere.webm',
            },
            {
              title: 'Your tools, your way',
              subtitle:
                "Whether you're a note-taker or a deep studier, Lux puts the right tools within reach.",
              video: '/media/videos/toolbars.webm',
            },
          ]}
        />
      </Section>

      <Section
        id="built-for-note-takers"
        align="start"
        title="Built for Note-takers"
        subtitle="Capture what stands out, shape it your way, and keep every insight close at hand."
      >
        <FeatureShowcase
          features={[
            {
              title: 'Annotate verses and phrases',
              subtitle:
                'Add your thoughts to a whole verse or a specific phrase, so the details that matter stay connected to the text.',
              video: '/media/videos/annotate-verses-or-phrases.webm',
            },
            {
              title: 'Make highlights your own',
              subtitle:
                'Give each highlight style a name and a purpose, so the patterns in your reading begin to stand out.',
              video: '/media/videos/highlight-styles.webm',
            },
            {
              title: 'Keep notes in notebooks',
              subtitle:
                'Keep related annotations together in notebooks, and toggle any notebook off when you want to focus on something else.',
              video: '/media/videos/notebooks.webm',
            },
            {
              title: 'See every annotation together',
              subtitle:
                'Review all your notes and highlights in one place, then jump right back to the verse that sparked them.',
              video: '/media/videos/view-annotations.webm',
            },
          ]}
        />
      </Section>

      <Section
        id="built-for-studiers"
        align="start"
        title="Built for Studiers"
        subtitle="Powerful tools. No learning curve."
      >
        <FeatureShowcase
          features={[
            {
              title: 'Dig deeper, right where you are',
              subtitle:
                'Dig into the original language, read trusted commentary, or see relevant cross-references, all in the same place as the text.',
              video: '/media/videos/study-tools.webm',
            },
            {
              title: 'Search the whole Bible',
              subtitle:
                "Search any word, phrase, or Strongs word across the entire Bible. Find the verse you're thinking of in seconds.",
              video: '/media/videos/search.webm',
            },
            {
              title: 'Keep your study in view',
              subtitle:
                'Open a study panel alongside Scripture, so cross-references, commentaries, or the original language stay in view as you read.',
              video: '/media/videos/study-panels.webm',
            },
            {
              title: 'Explore the words behind the text',
              subtitle:
                'Look up words in the built-in lexicon and dictionary to bring context and shed light on Scripture.',
              video: '/media/videos/word-lookup.webm',
            },
          ]}
        />
      </Section>

      <Section
        id="reviews"
        align="center"
        title="What Readers Are Saying"
        subtitle="Reviews from people reading and studying with Lux, straight from the App Store and Google Play."
      >
        {/* The first card has usually scrolled off by the time this is in view, so the strongest come right after it. */}
        <Testimonials
          testimonials={[
            {
              quote:
                'The app is extensible and fits so many uses. My favourite part being the Bible plan and making them and sharing them.',
              name: 'YoshiOSTAC',
              store: 'appStore',
              rating: 5,
            },
            {
              quote:
                'I was searching for bible apps with some good translations, works offline, with audio and interlinear, and ended up finding Lux and have enjoyed using all of its many features and love how easy it is to use.',
              name: 'Josiah',
              store: 'googlePlay',
              rating: 5,
            },
            {
              quote:
                'This app is so much easier for concentrating on studying the Bible than other Bible apps I’ve used. Some are too busy and packed with social type distractions. Others are too simple, without the ability to study across different versions or take usable notes.',
              name: 'MKitt5',
              store: 'appStore',
              rating: 5,
            },
            {
              quote:
                "I like this app because it: 1. Has tools that aid the reader (partial verse highlighting is a game changer). 2. Is easy-to-use and pleasant to look at. 3. Doesn't have distracting social or engagement farming features.",
              name: 'Joshua Libassi',
              store: 'googlePlay',
              rating: 5,
            },
            {
              quote:
                'This app is amazing. Great layout & navigation in utilizing all the study resources. Bible translations, cross references, commentaries, bible plans. This app has it all. Get it now !!!!!',
              name: 'Offical Business',
              store: 'googlePlay',
              rating: 5,
            },
            {
              quote:
                'This app is what I use for searching up passages everyday and studying. The annotating, highlighting, and original language translations are the features I use most often. Highly recommend!!!',
              name: 'valkyrie&8',
              store: 'appStore',
              rating: 5,
            },
            {
              quote:
                'Really enjoying this app. It is clean and easy to use. Excellent reading experience. Free to use and ad free! Many of the Bibles are usable offline. The Bible comparison feature is handy.',
              name: 'Ricky Freeman',
              store: 'googlePlay',
              rating: 5,
            },
            {
              quote:
                'Great app for studying the Bible! It’s visually appealing, versatile, and very easy to use for both casual reading and in-depth study.',
              name: 'K D',
              store: 'googlePlay',
              rating: 5,
            },
            {
              quote:
                "I've switched to using Lux as my main Bible app after years of searching for a replacement for YouVersion.",
              name: 'Mark Kimball',
              store: 'googlePlay',
              rating: 5,
            },
            {
              quote:
                'This Bible app is a great combination of simplicity and depth. It is easy to use and has a lot of valuable tools, which allows me to dive into Scripture without being overwhelmed. Highly recommend using it!',
              name: 'TeeZeeb',
              store: 'appStore',
              rating: 5,
            },
            {
              quote:
                'very well thought out and designed app for reading the Bible. I found the walk through on how to use it very helpful, dont skip it. it shows you just how much this app can do!',
              name: 'Hamms 17',
              store: 'googlePlay',
              rating: 5,
            },
            {
              quote:
                'One of the best Bible apps. Lots of resources without having to change apps. Highly recommended.',
              name: 'JD Kittles',
              store: 'googlePlay',
              rating: 5,
            },
            {
              quote:
                'I Honestly with a whole heart love it, its has all the features I need for studying scriptures.',
              name: 'Maurice Small',
              store: 'googlePlay',
              rating: 5,
            },
            {
              quote:
                'I love this bible app It is very useful for studying and teaching. Thank you!',
              name: 'Diocelito Jimenez',
              store: 'googlePlay',
              rating: 5,
            },
            {
              quote:
                'Love the app! Thank you for this amazing resource to read the BSB!',
              name: 'John Shedd',
              store: 'googlePlay',
              rating: 5,
            },
            {
              quote: 'Amazing tool. perfect!',
              name: 'Edward Bondaruk',
              store: 'googlePlay',
              rating: 5,
            },
          ]}
        />
      </Section>

      <DownloadSection>
        <AppStoreScreenshots />
      </DownloadSection>

      <Section
        id="community"
        background="dots"
        align="responsive"
        tagline="Join the Community"
        title={
          <>
            Read together,{' '}
            <span className="gradient-heading">build together</span>
          </>
        }
        subtitle="Behind Lux is a small community of readers and studiers shaping the app one release at a time. Come tell us what's working, what's missing, and what you'd love to see."
      >
        <div className="flex flex-center gap-4">
          <CtaButton
            text="Join the Discord"
            href={site.discordUrl}
            external
            paletteVars={lightButtonVars}
            icon={
              <IconBrandDiscordFilled
                style={{ width: '1.5em', height: '1em' }}
              />
            }
          />
        </div>
      </Section>
      <StickyDownloadBar showAfterId="hero-download" />
    </Page>
  );
}
