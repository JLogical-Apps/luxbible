import 'package:flutter/widgets.dart';
import 'package:lux/i18n.dart';
import 'package:material_symbols_icons/symbols.dart';

enum WhatsNewHighlight {
  newPlans,
  shortPlans,
  planDuration;

  // Bumped by hand only for releases worth announcing, so bug-fix updates don't show the dot.
  static const releaseVersion = '1.14.1';

  String title() => switch (this) {
    newPlans => t.whatsNew.newPlansTitle,
    shortPlans => t.whatsNew.shortPlansTitle,
    planDuration => t.whatsNew.planDurationTitle,
  };

  String description() => switch (this) {
    newPlans => t.whatsNew.newPlansDescription,
    shortPlans => t.whatsNew.shortPlansDescription,
    planDuration => t.whatsNew.planDurationDescription,
  };

  IconData get icon => switch (this) {
    newPlans => Symbols.menu_book,
    shortPlans => Symbols.timer,
    planDuration => Symbols.calendar_month,
  };

  Uri? get learnMoreUri => null;
}
