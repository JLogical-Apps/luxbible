import AdventStatusLabel from '@/components/blocks/AdventStatusLabel';

export default function AdventStatusPill() {
  return (
    <span className="inline-flex items-center gap-2 rounded-full bg-background-soft px-3 py-1 text-sm">
      <span className="h-2 w-2 rounded-full bg-emphasis" />
      <AdventStatusLabel />
    </span>
  );
}
