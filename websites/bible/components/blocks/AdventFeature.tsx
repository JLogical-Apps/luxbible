'use client';

import AdventNightScene from '@/components/backgrounds/AdventNightScene';
import CtaButton from '@/components/blocks/CtaButton';
import { useAdvent } from '@/components/blocks/AdventProvider';
import AdventStatusLabel from '@/components/blocks/AdventStatusLabel';
import LoopingVideo from '@/components/media/LoopingVideo';
import PhoneFrame from '@/components/media/PhoneFrame';
import { lightButtonVars } from '@/lib/palettes';

export default function AdventFeature() {
  const { days } = useAdvent();

  return (
    <div className="container py-8">
      <AdventNightScene className="mx-auto max-w-5xl rounded-3xl px-6 pt-10 sm:px-12">
        <div className="flex flex-col items-center gap-10 md:flex-row md:items-end">
          <div className="flex-1 pb-4 text-center md:pb-16 md:text-start">
            <p className="text-sm font-semibold text-white/70">
              <AdventStatusLabel isPlanNameShown />
            </p>
            <p className="title mt-2 text-white">
              Don&apos;t just read the Christmas story. Study it.
            </p>
            <p className="mt-4 text-white/80">
              A free {days.length}-day plan through the people and promises
              around Jesus&rsquo; birth, with study notes and a question to
              reflect on each day.
            </p>
            <div className="mt-6 flex justify-center md:justify-start">
              <CtaButton
                text="See the Advent plan"
                href="/plans/advent"
                paletteVars={lightButtonVars}
              />
            </div>
          </div>
          {/* Cropped so only the top of the phone peeks up from the panel's bottom edge. */}
          <div className="h-80 w-60 overflow-hidden sm:h-96 sm:w-72">
            <PhoneFrame className="w-full">
              <LoopingVideo
                webm="/media/advent/advent-hero.webm"
                mp4="/media/advent/advent-hero.mp4"
                poster="/media/advent/advent-hero.webp"
                aspectRatio="540/1168"
                ariaLabel="The Advent plan in Lux Bible"
                className="h-full object-cover"
              />
            </PhoneFrame>
          </div>
        </div>
      </AdventNightScene>
    </div>
  );
}
