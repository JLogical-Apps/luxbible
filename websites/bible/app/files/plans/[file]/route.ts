import { getPlanFileHref, hasPlanFile, plans } from '@/lib/plans';

export const dynamicParams = false;

const filePlans = plans.filter(hasPlanFile);

const getFile = (href: string) => href.split('/').at(-1)!;

export const generateStaticParams = () =>
  filePlans.map((plan) => ({ file: getFile(getPlanFileHref(plan)) }));

export function GET(_: Request, { params }: { params: { file: string } }) {
  const plan = filePlans.find(
    (plan) => getFile(getPlanFileHref(plan)) === params.file,
  );
  if (!plan) return new Response(null, { status: 404 });

  const { name, days, color } = plan;
  return new Response(JSON.stringify({ name, days, color }, null, 2), {
    headers: {
      'Content-Type': 'application/vnd.luxbible.plan+json',
      'Content-Disposition': `attachment; filename="${name}.lxbp"`,
    },
  });
}
