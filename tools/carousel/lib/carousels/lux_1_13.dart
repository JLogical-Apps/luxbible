import 'dart:math';

import 'package:lux_carousel/carousel.dart';
import 'package:lux_carousel/slide.dart';

Future<void> main(List<String> args) => Carousel(
  name: 'carousel-1.13.0',
  version: '1.12.1 - 1.13',
  backgroundColors: ['#0b0911', '#25164a', '#0f0b17', '#1d1036'],
  slides: [
    Slide(
      title: 'A new plan to read',
      highlight: 'the whole Bible in a year',
      backgroundFrame: 30000,
      phones: [.left('c1_plan_sheet_top', angle: -6), .right('c1_plan_days')],
      callouts: [
        Callout(
          'Five Day Bible\nReading plan',
          x: 165,
          y: 985,
          angle: -6,
          arrow: Arrow(Point(365, 980), Point(445, 905), Point(440, 775), Point(345, 712)),
        ),
        Callout(
          '2 days a week\nto catch up',
          x: 800,
          y: 1205,
          angle: 5,
          arrow: Arrow(Point(880, 1195), Point(890, 1150), Point(850, 1125), Point(775, 1118)),
        ),
      ],
    ),
    Slide(
      title: 'Listen to',
      highlight: 'six new audio Bibles',
      backgroundFrame: 45000,
      phones: [.left('c2_listen', x: 8), .right('c2_audio_bibles', angle: 5)],
      callouts: [
        Callout(
          'NIV and NASB95',
          x: 215,
          y: 880,
          arrow: Arrow(Point(400, 872), Point(410, 780), Point(480, 725), Point(572, 722)),
        ),
        Callout('Dutch, German, Romanian,\nand Russian too', x: 560, y: 1215, angle: 4),
      ],
    ),
    Slide(
      title: 'Read offline with',
      highlight: 'three new translations',
      backgroundFrame: 90000,
      phones: [.outerLeft('c2_ylt'), .outerRight('c3_ov'), .center('c2_lsg')],
      callouts: [
        Callout('Young’s Literal\nTranslation', x: 25, y: 1130),
        Callout('Louis Segond 1910\nin French', x: 375, y: 940, angle: -2),
        Callout('OpenVertaling\nin Dutch', x: 785, y: 1130, angle: 5),
      ],
    ),
  ],
).render(args);
