import { ReactNode } from 'react';

import AdventProvider from '@/components/blocks/AdventProvider';
import { getAdventStatus, getUpcomingAdvent } from '@/lib/advent';

export default function UpcomingAdventProvider({
  children,
}: {
  children: ReactNode;
}) {
  const now = new Date();
  const { year, start, days } = getUpcomingAdvent(now);

  return (
    <AdventProvider
      year={year}
      start={start.getTime()}
      days={days}
      initialStatus={getAdventStatus(now, start, days.length)}
    >
      {children}
    </AdventProvider>
  );
}
