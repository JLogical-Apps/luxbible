import { cva, VariantProps } from 'class-variance-authority';

import { Plan, PlanColor } from '@/lib/plans';
import { cn } from '@/lib/utils';

// Matches BiblePlanThumbnail in the app.
const thumbnailVariants = cva(
  'flex shrink-0 select-none items-center justify-center font-serif font-bold leading-none',
  {
    variants: {
      size: {
        md: 'h-10 w-10 rounded-lg text-[2rem]',
        lg: 'h-14 w-14 rounded-xl text-[2.75rem] sm:h-20 sm:w-20 sm:rounded-2xl sm:text-6xl',
      },
    },
    defaultVariants: { size: 'md' },
  },
);

const colorClassNames: Record<PlanColor, string> = {
  red: 'bg-red-900 text-red-300',
  orange: 'bg-orange-900 text-orange-300',
  yellow: 'bg-yellow-900 text-yellow-300',
  green: 'bg-green-900 text-green-300',
  blue: 'bg-blue-900 text-blue-300',
  violet: 'bg-violet-900 text-violet-300',
};

export default function PlanThumbnail({
  plan,
  size,
  className,
}: { plan: Plan; className?: string } & VariantProps<
  typeof thumbnailVariants
>) {
  return (
    <div
      aria-hidden
      className={cn(
        thumbnailVariants({ size }),
        colorClassNames[plan.color],
        className,
      )}
    >
      {plan.name[0]}
    </div>
  );
}
