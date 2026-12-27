import { ReactNode } from 'react';

import { cn } from '@/lib/utils';

export default function PageHeader({
  leading,
  tagline,
  title,
  caption,
  subtitle,
  children,
  className,
}: {
  leading?: ReactNode;
  tagline: ReactNode;
  title: ReactNode;
  caption?: ReactNode;
  subtitle: ReactNode;
  children?: ReactNode;
  className?: string;
}) {
  return (
    <header className={cn('max-w-3xl', className)}>
      <p className="font-semibold text-foreground-soft">{tagline}</p>
      {leading ? (
        <div className="mt-6 flex items-center gap-4 sm:gap-6">
          {leading}
          <div className="min-w-0">
            <h1 className="font-serif text-3xl font-bold text-foreground sm:text-5xl">
              {title}
            </h1>
            {caption && (
              <p className="mt-1 text-sm text-foreground-muted sm:mt-2 sm:text-base">
                {caption}
              </p>
            )}
          </div>
        </div>
      ) : (
        <h1 className="title-lg mt-3">{title}</h1>
      )}
      <p className="subtitle mt-6">{subtitle}</p>
      {children}
    </header>
  );
}
