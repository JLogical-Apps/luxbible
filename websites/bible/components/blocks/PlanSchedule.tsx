import { IconChevronDown } from '@tabler/icons-react';

import PlanWeekRows from '@/components/blocks/PlanWeekRows';
import Card from '@/components/ui/Card';
import { PlanWeek } from '@/lib/plans';

export default function PlanSchedule({ weeks }: { weeks: PlanWeek[] }) {
  return (
    <div className="grid items-start gap-3 md:grid-cols-2">
      {weeks.map((week) => (
        <Card key={week.number} asChild className="group px-5 py-0">
          <details>
            <summary className="flex cursor-pointer list-none items-center justify-between py-4 font-semibold [&::-webkit-details-marker]:hidden">
              Week {week.number}
              <IconChevronDown
                size={20}
                className="text-foreground-muted transition group-open:rotate-180"
              />
            </summary>
            <div className="border-t border-border">
              <PlanWeekRows week={week} />
            </div>
          </details>
        </Card>
      ))}
    </div>
  );
}
