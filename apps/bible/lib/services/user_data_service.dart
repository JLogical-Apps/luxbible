import 'dart:convert';
import 'dart:typed_data';

import 'package:bible/models/user_data.dart';
import 'package:bible/providers/audio_bible_provider.dart';
import 'package:bible/providers/bible_plan_history_provider.dart';
import 'package:bible/providers/custom_bible_plans_provider.dart';
import 'package:bible/providers/root_ref.dart';
import 'package:bible/providers/user_provider.dart';
import 'package:lux/lux.dart';

class UserDataService {
  static const fileExtension = 'lxu';
  static const mimeType = 'application/vnd.luxbible.user+json';
  static const uniformTypeIdentifier = 'app.luxbible.user-data';

  static UserData? decode(String contents) {
    try {
      final data = UserData.fromJson(jsonDecode(contents) as Map<String, dynamic>);
      return data.isValid ? data : null;
    } catch (_) {
      return null;
    }
  }

  static String encode(UserData data) => jsonEncode(data.toJson());

  static Uint8List getBytes(UserData data) => Uint8List.fromList(utf8.encode(encode(data)));

  static String getFilename() => 'Lux Bible ${encodeIsoDate(DateTime.now())}.$fileExtension';

  static UserData getCurrent() => UserData(
    user: ref.read(userProvider),
    customPlanById: ref.read(customBiblePlansProvider),
    planHistoryByInstanceId: ref.read(biblePlanHistoryProvider),
  );

  static Future<void> replace(UserData data) async {
    await stopAudio();
    ref.read(customBiblePlansProvider.notifier).replaceAll(data.customPlanById);
    ref.read(biblePlanHistoryProvider.notifier).replaceAll(data.planHistoryByInstanceId);
    ref.read(userProvider.notifier).replace(data.user);
  }

  static Future<void> deleteAll() =>
      replace(UserData(user: ref.read(userProvider.notifier).newUser, customPlanById: {}, planHistoryByInstanceId: {}));

  static Future<void> stopAudio() => Future.forEach(
    AudioBibleContext.values,
    (context) => ref.read(audioBibleControllerProvider.notifier).remove(context: context),
  );
}
