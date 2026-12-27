import { ReactNode } from 'react';

export default function ListRow({
  leading,
  title,
  subtitle,
}: {
  leading?: ReactNode;
  title: ReactNode;
  subtitle?: ReactNode;
}) {
  return (
    <li className="flex gap-4 border-t border-border py-4 first:border-t-0 sm:gap-6">
      {leading && (
        <span className="w-14 shrink-0 text-foreground-muted">{leading}</span>
      )}
      <div className="min-w-0">
        <p className="text-foreground">{title}</p>
        {subtitle && <p className="mt-1 text-foreground-soft">{subtitle}</p>}
      </div>
    </li>
  );
}
