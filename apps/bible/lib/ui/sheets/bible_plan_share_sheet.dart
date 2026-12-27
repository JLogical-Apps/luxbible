import 'package:flutter/material.dart';
import 'package:lux/i18n.dart';
import 'package:lux/lux.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:style/style.dart';

enum BiblePlanShareMethod {
  link,
  file;

  String title() => switch (this) {
    link => t.biblePlans.shareLink,
    file => t.biblePlans.shareFile,
  };

  String description() => switch (this) {
    link => t.biblePlans.shareLinkDescription,
    file => t.biblePlans.shareFileDescription,
  };

  IconData get icon => switch (this) {
    link => Symbols.link,
    file => Symbols.draft,
  };
}

class BiblePlanShareSheet {
  static Future<BiblePlanShareMethod?> show(BuildContext context, {required String planName}) =>
      context.showStyledSheet(
        path: '/bible-plans/share',
        (context, _) => StyledSheet(
          title: t.biblePlans.share.toText(),
          subtitle: planName.toText(),
          children: BiblePlanShareMethod.values
              .map(
                (method) => StyledListItem(
                  leading: method.icon.toIcon(),
                  title: method.title().toText(),
                  subtitle: method.description().toText(),
                  onPressed: () => context.pop(method),
                ),
              )
              .toList(),
        ),
      );
}
