import 'package:flutter/widgets.dart';
import 'package:lux/i18n.dart';
import 'package:material_symbols_icons/symbols.dart';

enum WhatsNewHighlight {
  exportData,
  planLinks,
  aboutPlans;

  // Bumped by hand only for releases worth announcing, so bug-fix updates don't show the dot.
  static const releaseVersion = '1.14.0';

  String title() => switch (this) {
    exportData => t.whatsNew.exportDataTitle,
    planLinks => t.whatsNew.planLinksTitle,
    aboutPlans => t.whatsNew.aboutPlansTitle,
  };

  String description() => switch (this) {
    exportData => t.whatsNew.exportDataDescription,
    planLinks => t.whatsNew.planLinksDescription,
    aboutPlans => t.whatsNew.aboutPlansDescription,
  };

  IconData get icon => switch (this) {
    exportData => Symbols.ios_share,
    planLinks => Symbols.link,
    aboutPlans => Symbols.info,
  };

  Uri? get learnMoreUri => null;
}
