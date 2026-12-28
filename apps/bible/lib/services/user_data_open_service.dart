import 'package:bible/main.dart';
import 'package:bible/services/analytics_service.dart';
import 'package:bible/services/launch_link_channel.dart';
import 'package:bible/ui/sheets/user_data_import_sheet.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_data_open_service.g.dart';

class UserDataOpenService {
  static final channel = LaunchLinkChannel(
    'app.luxbible.app/user-data-open',
    launchMethod: 'getLaunchUserData',
    openMethod: 'openUserData',
  );

  void initialize() => channel.listen(openContents);

  Future<void> openLaunchUserData() async {
    if (await channel.getLaunchValue() case final contents?) openContents(contents);
  }

  void openContents(String contents) {
    final context = navigatorKey.currentContext;
    if (context == null) return;

    AnalyticsEvent.userDataFileOpened.log();
    UserDataImportSheet.showForContents(context, contents);
  }
}

@Riverpod(keepAlive: true)
UserDataOpenService userDataOpenService(Ref ref) => UserDataOpenService();
