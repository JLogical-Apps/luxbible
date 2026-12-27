import ListRow from '@/components/ui/ListRow';
import { PlanWeek } from '@/lib/plans';

export default function PlanWeekRows({ week }: { week: PlanWeek }) {
  return (
    <ul>
      {week.days.map(({ number, readings }) => (
        <ListRow
          key={number}
          leading={`Day ${number}`}
          title={
            readings || (
              <span className="text-foreground-muted">Review and reflect</span>
            )
          }
        />
      ))}
    </ul>
  );
}
