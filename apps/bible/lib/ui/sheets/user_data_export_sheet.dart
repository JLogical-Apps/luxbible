import 'package:bible/services/user_data_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_file_saver/flutter_file_saver.dart';
import 'package:lux/i18n.dart';
import 'package:lux/lux.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:share_plus/share_plus.dart';
import 'package:style/style.dart';

class UserDataExportSheet {
  static Future<void> show(BuildContext context) => context.showStyledSheet(
    path: '/user-data/export',
    (context, _) => StyledSheet(
      title: t.userData.exportData.toText(),
      children: [
        Padding(
          padding: .all(16),
          child: StyledTile.message(leading: Symbols.info.toIcon(), title: t.userData.exportNotice.toText()),
        ),
        Builder(
          builder: (context) => StyledListItem(
            leading: Symbols.ios_share.toIcon(),
            title: t.userData.share.toText(),
            subtitle: t.userData.shareDescription.toText(),
            onPressed: () => share(context),
          ),
        ),
        StyledListItem(
          leading: Symbols.download.toIcon(),
          title: t.userData.download.toText(),
          subtitle: t.userData.downloadDescription.toText(),
          onPressed: () => download(context),
        ),
      ],
    ),
  );

  static Future<void> share(BuildContext context) async {
    final renderObject = context.findRenderObject();
    final origin = renderObject is RenderBox ? renderObject.localToGlobal(.zero) & renderObject.size : null;
    context.pop();

    await SharePlus.instance.share(
      ShareParams(
        files: [
          XFile.fromData(UserDataService.getBytes(UserDataService.getCurrent()), mimeType: UserDataService.mimeType),
        ],
        fileNameOverrides: [UserDataService.getFilename()],
        sharePositionOrigin: origin,
      ),
    );
  }

  static Future<void> download(BuildContext context) async {
    context.pop();

    try {
      await FlutterFileSaver().writeFileAsBytes(
        fileName: UserDataService.getFilename(),
        bytes: UserDataService.getBytes(UserDataService.getCurrent()),
      );
    } on FileSaverCancelledException {
      return;
    }
  }
}
