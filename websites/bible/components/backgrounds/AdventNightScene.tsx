import { ReactNode } from 'react';

import { cn } from '@/lib/utils';

const stars = [
  [8, 22],
  [17, 64],
  [26, 14],
  [38, 40],
  [47, 12],
  [58, 30],
  [66, 58],
  [74, 18],
  [88, 46],
  [94, 12],
];

// Echoes the night scene on the Advent plan's card in the app.
export default function AdventNightScene({
  children,
  className,
  hillsClassName = 'h-24 sm:h-28',
}: {
  children: ReactNode;
  className?: string;
  hillsClassName?: string;
}) {
  return (
    <div
      className={cn(
        'relative isolate overflow-hidden bg-gradient-to-b from-[#120e2e] via-[#231a52] to-[#3d2b72] text-white',
        className,
      )}
    >
      {stars.map(([left, top]) => (
        <span
          key={`${left}-${top}`}
          className="absolute -z-10 h-[3px] w-[3px] rounded-full bg-white/60"
          style={{ left: `${left}%`, top: `${top}%` }}
        />
      ))}
      <div className="absolute -right-6 -top-6 -z-10 h-20 w-20 rounded-full bg-white/15 blur-2xl sm:right-8 sm:top-8 sm:h-24 sm:w-24" />
      <svg
        viewBox="0 0 24 24"
        className="absolute right-3 top-3 -z-10 h-5 w-5 fill-white/90 sm:right-16 sm:top-16 sm:h-8 sm:w-8"
      >
        <path d="M12 0c.6 6.5 5.5 11.4 12 12-6.5.6-11.4 5.5-12 12-.6-6.5-5.5-11.4-12-12C6.5 11.4 11.4 6.5 12 0Z" />
      </svg>
      <svg
        viewBox="0 0 400 60"
        preserveAspectRatio="none"
        className={cn(
          'absolute inset-x-0 bottom-0 -z-10 w-full fill-[#2b1f5e]',
          hillsClassName,
        )}
      >
        <path d="M0 40C60 20 120 22 180 34s120 18 220-10v36H0Z" />
      </svg>
      {children}
    </div>
  );
}
