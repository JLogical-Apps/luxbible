import 'package:flutter/widgets.dart';
import 'package:lux/i18n.dart';
import 'package:material_symbols_icons/symbols.dart';

enum WhatsNewHighlight {
  fiveDayPlan,
  audioBibles,
  newBibles;

  // Bumped by hand only for releases worth announcing, so bug-fix updates don't show the dot.
  static const releaseVersion = '1.13.0';

  String title() => switch (this) {
    fiveDayPlan => t.whatsNew.fiveDayPlanTitle,
    audioBibles => t.whatsNew.audioBiblesTitle,
    newBibles => t.whatsNew.newBiblesTitle,
  };

  String description() => switch (this) {
    fiveDayPlan => t.whatsNew.fiveDayPlanDescription,
    audioBibles => t.whatsNew.audioBiblesDescription,
    newBibles => t.whatsNew.newBiblesDescription,
  };

  IconData get icon => switch (this) {
    fiveDayPlan => Symbols.calendar_month,
    audioBibles => Symbols.headphones,
    newBibles => Symbols.menu_book,
  };

  Uri? get learnMoreUri => null;
}
