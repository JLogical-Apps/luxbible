import 'package:bible/models/user_data.dart';
import 'package:bible/services/user_data_service.dart';
import 'package:bible/ui/sheets/user_data_export_sheet.dart';
import 'package:bible/ui/widgets/user_data_summary.dart';
import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';
import 'package:lux/i18n.dart';
import 'package:lux/lux.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:style/style.dart';

class UserDataImportSheet {
  static Future<void> pickFile(BuildContext context) async {
    final String contents;
    try {
      final file = await openFile(
        acceptedTypeGroups: [
          XTypeGroup(
            extensions: [UserDataService.fileExtension],
            mimeTypes: [UserDataService.mimeType, 'application/json', 'application/octet-stream'],
            uniformTypeIdentifiers: [UserDataService.uniformTypeIdentifier],
          ),
        ],
      );
      if (file == null) return;
      contents = await file.readAsString();
    } catch (_) {
      if (context.mounted) await showInvalidFileDialog(context);
      return;
    }

    if (context.mounted) await showForContents(context, contents);
  }

  static Future<void> showForContents(BuildContext context, String contents) =>
      switch (UserDataService.decode(contents)) {
        final data? => show(context, data: data),
        null => showInvalidFileDialog(context),
      };

  static Future<void> showInvalidFileDialog(BuildContext context) => context.showStyledDialog(
    (context) =>
        StyledDialog.confirm(title: t.userData.invalidFileTitle.toText(), body: t.userData.invalidFile.toText()),
  );

  static Future<void> show(BuildContext context, {required UserData data}) => context.showStyledSheet(
    path: '/user-data/import',
    (context, _) => StyledSheet(
      title: t.userData.importData.toText(),
      children: [
        Padding(
          padding: .only(left: 16, top: 16, right: 16),
          child: StyledTile.message(leading: Symbols.warning.toIcon(), title: t.userData.importWarning.toText()),
        ),
        UserDataSummary(title: t.userData.willBeDeleted, data: UserDataService.getCurrent()),
        UserDataSummary(title: t.userData.willBeImported, data: data),
      ],
      buttonsBuilder: (context) => [
        StyledTimedCriticalButton(
          label: t.userData.replaceEverything.toText(),
          onPressed: () async {
            final rootContext = context.rootContext;
            await UserDataService.replace(data);
            if (!rootContext.mounted) return;
            rootContext.goToRoot();
            rootContext.showStyledSnackbar(message: t.userData.importSucceeded.toText());
          },
        ),
        StyledRectButton.secondary(
          label: t.userData.exportCurrentFirst.toText(),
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
