import 'package:bible/models/user_data.dart';
import 'package:flutter/material.dart';
import 'package:lux/i18n.dart';
import 'package:lux/lux.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:style/style.dart';

class UserDataSummary extends StatelessWidget {
  final String title;
  final UserData data;

  const UserDataSummary({super.key, required this.title, required this.data});

  @override
  Widget build(BuildContext context) {
    final annotationCount = data.user.annotations.length;
    final notebookCount = data.user.notebooks.length;
    final bookmarkCount = data.user.bookmarkById.length;
    final planCount = data.planCount;

    return StyledSection(
      title: title.toText(),
      padding: .only(top: 24),
      children: [
        if (annotationCount > 0)
          StyledListItem(
            size: .sm,
            leading: Symbols.note_stack.toIcon(),
            title: t.annotationUi.annotationCount(count: annotationCount).toText(),
          ),
        if (notebookCount > 0)
          StyledListItem(
            size: .sm,
            leading: Symbols.book_2.toIcon(),
            title: t.userData.notebookCount(count: notebookCount).toText(),
          ),
        if (bookmarkCount > 0)
          StyledListItem(
            size: .sm,
            leading: Symbols.bookmark.toIcon(),
            title: t.userData.bookmarkCount(count: bookmarkCount).toText(),
          ),
        if (planCount > 0)
          StyledListItem(
            size: .sm,
            leading: Symbols.calendar_month.toIcon(),
            title: t.userData.planCount(count: planCount).toText(),
          ),
        StyledListItem(size: .sm, leading: Symbols.settings.toIcon(), title: t.settings.title.toText()),
      ],
    );
  }
}
