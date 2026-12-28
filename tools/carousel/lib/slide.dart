import 'dart:math';

class Slide {
  final String title;
  final String highlight;
  final int backgroundFrame;
  final List<Phone> phones;
  final List<Callout> callouts;

  Slide({
    required this.title,
    required this.highlight,
    required this.backgroundFrame,
    required this.phones,
    this.callouts = const [],
  });
}

class Phone {
  final String screen;
  final double x;
  final double y;
  final double width;
  final double angle;

  Phone(this.screen, {required this.x, required this.y, required this.width, this.angle = 0});

  Phone.single(this.screen, {this.x = 270, this.y = 330, this.width = 540, this.angle = 0});

  Phone.left(this.screen, {this.x = 22, this.y = 385, this.width = 530, this.angle = -5});
  Phone.right(this.screen, {this.x = 545, this.y = 370, this.width = 530, this.angle = 4});

  // Later phones cover earlier ones, so list the center phone last.
  Phone.outerLeft(this.screen, {this.x = -45, this.y = 425, this.width = 480, this.angle = -6});
  Phone.outerRight(this.screen, {this.x = 645, this.y = 425, this.width = 480, this.angle = 6});
  Phone.center(this.screen, {this.x = 290, this.y = 365, this.width = 500, this.angle = 0});
}

class Callout {
  final String text;
  final double x;
  final double y;
  final double angle;
  final Arrow? arrow;

  Callout(this.text, {required this.x, required this.y, this.angle = -5, this.arrow});
}

class Arrow {
  final Point<double> start;
  final Point<double> startControl;
  final Point<double> endControl;
  final Point<double> end;

  Arrow(this.start, this.startControl, this.endControl, this.end);

  double get headAngle => atan2(end.y - endControl.y, end.x - endControl.x);
}
