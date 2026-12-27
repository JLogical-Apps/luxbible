import 'package:bible/services/user_data_service.dart';
import 'package:bible/ui/sheets/user_data_export_sheet.dart';
import 'package:bible/ui/widgets/user_data_summary.dart';
import 'package:flutter/material.dart';
import 'package:lux/i18n.dart';
import 'package:lux/lux.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:style/style.dart';

class UserDataDeleteSheet {
  static Future<void> show(BuildContext context) => context.showStyledSheet(
    path: '/user-data/delete',
    (context, _) => StyledSheet(
      title: t.userData.deleteAllData.toText(),
      children: [
        Padding(
          padding: .only(left: 16, top: 16, right: 16),
          child: StyledTile.message(leading: Symbols.warning.toIcon(), title: t.userData.deleteWarning.toText()),
        ),
        UserDataSummary(title: t.userData.willBeDeleted, data: UserDataService.getCurrent()),
      ],
      buttonsBuilder: (context) => [
        StyledTimedCriticalButton(
          label: t.userData.deleteEverything.toText(),
          onPressed: () async {
            final rootContext = context.rootContext;
            await UserDataService.deleteAll();
            if (!rootContext.mounted) return;
            rootContext.goToRoot();
            rootContext.showStyledSnackbar(message: t.userData.deleteSucceeded.toText());
          },
        ),
        StyledRectButton.secondary(
          label: t.userData.exportFirst.toText(),
          onPressed: () {
            final rootContext = context.rootContext;
            context.pop();
            UserDataExportSheet.show(rootContext);
          },
        ),
      ],
    ),
  );
}
