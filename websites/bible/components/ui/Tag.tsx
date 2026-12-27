import { ReactNode } from 'react';

export default function Tag({ children }: { children: ReactNode }) {
  return (
    <span className="inline-flex items-center rounded-full border border-border bg-background-soft px-3 py-1 text-sm text-foreground-soft">
      {children}
    </span>
  );
}
