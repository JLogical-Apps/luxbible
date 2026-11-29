'use client';

import { ReactNode } from 'react';

import { useAdvent } from '@/components/blocks/AdventProvider';
import { isAdventSeason } from '@/lib/advent';

export default function AdventSeasonGate({
  children,
  fallback = null,
}: {
  children: ReactNode;
  fallback?: ReactNode;
}) {
  const { status } = useAdvent();
  return isAdventSeason(status) ? children : fallback;
}
