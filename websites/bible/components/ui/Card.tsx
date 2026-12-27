import { Slot } from '@radix-ui/react-slot';
import { HTMLAttributes } from 'react';

import { cn } from '@/lib/utils';

export default function Card({
  className,
  asChild = false,
  ...props
}: HTMLAttributes<HTMLElement> & { asChild?: boolean }) {
  const Comp = asChild ? Slot : 'div';
  return (
    <Comp
      className={cn(
        'rounded-2xl border border-border bg-background-soft p-6',
        className,
      )}
      {...props}
    />
  );
}
