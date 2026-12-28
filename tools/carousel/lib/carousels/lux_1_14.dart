import 'dart:math';

import 'package:lux_carousel/carousel.dart';
import 'package:lux_carousel/slide.dart';

Future<void> main(List<String> args) => Carousel(
  name: 'carousel-1.14.0',
  version: '1.14',
  backgroundColors: ['#100709', '#4a1224', '#150a0d', '#361019'],
  slides: [
    Slide(
      title: 'Find a plan',
      highlight: 'for the new year',
      backgroundFrame: 30000,
      phones: [
        .outerLeft('c1_mcheyne', x: 5, y: 400, angle: -3),
        .center('c1_chronological', x: 365, y: 385, width: 480),
        .outerRight('c1_five_day', x: 700, y: 400, angle: 3),
      ],
      callouts: [
        Callout(
          'See how each\nplan works',
          x: 45,
          y: 1185,
          arrow: Arrow(Point(290, 1205), Point(365, 1165), Point(360, 1035), Point(232, 1014)),
        ),
      ],
    ),
    Slide(
      title: 'Send a friend',
      highlight: 'the plan you’re reading',
      backgroundFrame: 45000,
      phones: [
        .left('c2_share', x: 9, y: 345, width: 500, angle: -3),
        .right('c2_chat', x: 571, y: 345, width: 500, angle: 3),
      ],
      callouts: [
        Callout(
          'Share the link',
          x: 130,
          y: 1264,
          angle: -4,
          arrow: Arrow(Point(405, 1284), Point(560, 1290), Point(680, 1180), Point(680, 1010)),
        ),
        Callout('Opens in Lux\nor on the web', x: 760, y: 1170, angle: 4),
      ],
    ),
    Slide(
      title: 'Move everything in Lux',
      highlight: 'to your new phone',
      backgroundFrame: 90000,
      phones: [
        .left('c3_more', x: 9, y: 365, width: 500, angle: -3),
        .right('c3_import', x: 571, y: 365, width: 500, angle: 3),
      ],
      callouts: [
        Callout(
          'Export from\nyour old phone',
          x: 215,
          y: 755,
          arrow: Arrow(Point(420, 750), Point(450, 430), Point(650, 330), Point(745, 535)),
        ),
        Callout('Import on\nyour new phone', x: 758, y: 1035, angle: 4),
      ],
    ),
  ],
).render(args);
