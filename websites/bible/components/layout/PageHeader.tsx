import { ReactNode } from 'react';

import { cn } from '@/lib/utils';

export default function PageHeader({
  tagline,
  title,
  subtitle,
  children,
  className,
}: {
  tagline: ReactNode;
  title: ReactNode;
  subtitle: ReactNode;
  children?: ReactNode;
  className?: string;
}) {
  return (
    <header className={cn('max-w-3xl', className)}>
      <p className="font-semibold text-foreground-soft">{tagline}</p>
      <h1 className="title-lg mt-3">{title}</h1>
      <p className="subtitle mt-6">{subtitle}</p>
      {children}
    </header>
  );
}
