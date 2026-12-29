import 'dart:math';

import 'package:collection/collection.dart';
import 'package:reels/src/ffmpeg/transcribe.dart';
import 'package:reels/src/model/clip.dart';
import 'package:reels/src/model/modifier.dart';
import 'package:reels/src/render/ass.dart';
import 'package:reels/src/render/clip_time.dart';
import 'package:reels/src/render/titles.dart';

const circleColor = '&H002A2AF0';
const circleStroke = 11.0;
const circleSegments = 96;

// Starts upper left and runs past a full turn while drifting outwards, so it reads as drawn by hand.
const circleStartAngle = pi * 10 / 9;
const circleSweep = pi * 2.14;
const circleTilt = -pi / 72;

// ASS drawings take whole numbers, so they're written in eighths of a pixel to keep the curve smooth.
const drawingScale = 4;
const drawingUnits = 8;

List<String> getCircleEvents(List<ResolvedClip> clips, List<Transcript> transcripts, {required int fps}) {
  final starts = getClipStarts(clips);
  return clips
      .expandIndexed(
        (index, clip) => clip.circles.expand(
          (circle) => getSingleCircleEvents(
            circle,
            from: starts[index] + getClipFrame(circle.start, clip, transcripts[index], fps: fps),
            to: starts[index] + getClipFrame(circle.end, clip, transcripts[index], fps: fps),
            fps: fps,
          ),
        ),
      )
      .toList();
}

// One event per frame while the stroke draws on, then the finished circle holds.
Iterable<String> getSingleCircleEvents(Circle circle, {required int from, required int to, required int fps}) =>
    Iterable.generate(max(0, min(circle.frames, to - from)), (frame) {
      final isFinished = frame == circle.frames - 1;
      return getDialogue(
        3,
        'Circle',
        from: from + frame,
        to: isFinished ? to : from + frame + 1,
        fps: fps,
        tags: '\\pos(0,0)\\p$drawingScale',
        text: getCircleDrawing(circle, progress: getPenProgress((frame + 1) / circle.frames)),
      );
    });

// Cubic ease in and out, like a pen speeding up and slowing down.
double getPenProgress(double time) => time < 0.5 ? 4 * pow(time, 3).toDouble() : 1 - pow(2 - 2 * time, 3) / 2;

// The stroke is a filled ribbon: along the outer edge to the pen's position, then back along the inner edge.
String getCircleDrawing(Circle circle, {required double progress}) {
  final centerX = circle.x * canvasWidth;
  final centerY = circle.y * canvasHeight;
  final radiusX = circle.width * canvasWidth / 2;
  final radiusY = circle.height * canvasHeight / 2;
  final segments = max(1, (circleSegments * progress).ceil());

  String getPoint(int index, double side) {
    final along = progress * index / segments;
    final angle = circleStartAngle + circleSweep * along;
    final drift = 0.97 + 0.09 * along;
    final normal = Point(cos(angle) / radiusX, sin(angle) / radiusY);
    final offset = normal * (side * circleStroke / 2 / normal.magnitude);
    final x = radiusX * drift * cos(angle) + offset.x;
    final y = radiusY * drift * sin(angle) + offset.y;
    final tiltedX = centerX + x * cos(circleTilt) - y * sin(circleTilt);
    final tiltedY = centerY + x * sin(circleTilt) + y * cos(circleTilt);
    return '${(tiltedX * drawingUnits).round()} ${(tiltedY * drawingUnits).round()}';
  }

  final indexes = List.generate(segments + 1, (index) => index);
  final outline = [
    ...indexes.map((index) => getPoint(index, 1)),
    ...indexes.reversed.map((index) => getPoint(index, -1)),
  ];
  return 'm ${outline.first} l ${outline.skip(1).join(' ')}';
}
