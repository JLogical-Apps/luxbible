import QRCode from 'qrcode';

import { site } from '@/lib/site';

export default async function DownloadQrCode() {
  const svg = await QRCode.toString(`${site.domain}/get?s=qr`, {
    type: 'svg',
    margin: 0,
  });

  return (
    <div className="flex items-center gap-4 rounded-2xl border border-foreground/10 bg-background-soft p-3 pr-5 text-start">
      <div
        className="h-28 w-28 shrink-0 rounded-xl bg-white p-2.5 [&>svg]:h-full [&>svg]:w-full"
        dangerouslySetInnerHTML={{ __html: svg }}
      />
      <p className="max-w-[11rem] text-sm text-foreground-soft">
        Scan with your phone&apos;s camera to download Lux
      </p>
    </div>
  );
}
