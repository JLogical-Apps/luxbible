import { ImageResponse } from 'next/og';
import colors from 'tailwindcss/colors';

import OgFrame from '@/components/og/OgFrame';
import { getOgImageOptions, ogColors, ogImageSize } from '@/lib/og';
import { formatReadings, getPlan } from '@/lib/plans';

export const size = ogImageSize;
export const contentType = 'image/png';
export const alt = 'A Bible reading plan in Lux Bible';

export default function Image({ params }: { params: { plan: string } }) {
  const plan = getPlan(params.plan);
  if (!plan) return new Response(null, { status: 404 });

  return new ImageResponse(
    (
      <OgFrame>
        <div
          style={{
            display: 'flex',
            flexDirection: 'column',
            justifyContent: 'center',
            flex: 1,
            gap: 24,
          }}
        >
          <div
            style={{
              display: 'flex',
              alignItems: 'center',
              justifyContent: 'center',
              width: 96,
              height: 96,
              borderRadius: 24,
              backgroundColor: colors[plan.color][900],
              color: colors[plan.color][300],
              fontFamily: 'Bitter',
              fontWeight: 900,
              fontSize: 72,
              lineHeight: 1,
            }}
          >
            {plan.name[0]}
          </div>
          <div style={{ fontSize: 72, lineHeight: 1.1 }}>{plan.name}</div>
          <div style={{ fontSize: 32, color: ogColors.muted }}>
            {plan.tags.join(' · ')}
          </div>
        </div>
        <div style={{ display: 'flex', gap: 20, fontSize: 32 }}>
          <div style={{ color: ogColors.emphasis }}>Day 1</div>
          <div>{formatReadings(plan.days[0].passages)}</div>
        </div>
      </OgFrame>
    ),
    getOgImageOptions(),
  );
}
