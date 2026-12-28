import 'dart:async';
import 'dart:developer' as developer;

import 'package:audio_service/audio_service.dart';
import 'package:bible/firebase_options.dart';
import 'package:bible/functions/audio_bible_timings_importer.dart';
import 'package:bible/functions/bible_plan_importer.dart';
import 'package:bible/functions/bible_plan_notification.dart';
import 'package:bible/functions/cross_references_importer.dart';
import 'package:bible/functions/strong_importer.dart';
import 'package:bible/functions/verse_of_the_day_importer.dart';
import 'package:bible/functions/verse_of_the_day_notification.dart';
import 'package:bible/licenses.dart';
import 'package:bible/models/article_collection.dart';
import 'package:bible/models/user/language.dart';
import 'package:bible/providers/articles_provider.dart';
import 'package:bible/providers/audio_bible_provider.dart';
import 'package:bible/providers/audio_bible_timings_provider.dart';
import 'package:bible/providers/bible_data_providers.dart';
import 'package:bible/providers/bible_maps_provider.dart';
import 'package:bible/providers/bible_plans_provider.dart';
import 'package:bible/providers/creeds_provider.dart';
import 'package:bible/providers/cross_references_provider.dart';
import 'package:bible/providers/language_provider.dart';
import 'package:bible/providers/local_notification_scheduler_provider.dart';
import 'package:bible/providers/local_notification_schedules_provider.dart';
import 'package:bible/providers/root_ref.dart';
import 'package:bible/providers/strongs_provider.dart';
import 'package:bible/providers/user_provider.dart';
import 'package:bible/providers/verse_of_the_day_provider.dart';
import 'package:bible/providers/verse_of_the_day_widget_provider.dart';
import 'package:bible/providers/videos_provider.dart';
import 'package:bible/services/app_link_service.dart';
import 'package:bible/services/audio_bible_handler.dart';
import 'package:bible/services/bible_plan_open_service.dart';
import 'package:bible/services/local_notification_service.dart';
import 'package:bible/services/notebook_open_service.dart';
import 'package:bible/services/timezone_service.dart';
import 'package:bible/services/user_data_open_service.dart';
import 'package:bible/services/verse_of_the_day_widget_service.dart';
import 'package:bible/ui/bible_reader_configuration.dart';
import 'package:bible/ui/pages/bible_page.dart';
import 'package:bible/ui/widgets/side_layout_scope.dart';
import 'package:bible/utils/connectivity_error.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hooks_riverpod/misc.dart';
import 'package:lux/i18n_flutter.dart';
import 'package:lux/lux.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:toastification/toastification.dart';
import 'package:utils_core/utils_core.dart';
import 'package:style/style.dart';

final navigatorKey = GlobalKey<NavigatorState>();

Future<void> main() async {
  runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      LocaleSettings.setLocaleSync(Language.device.appLocale);
      timeago.setLocaleMessages('nl', timeago.NlMessages());
      timeago.setLocaleMessages('de', timeago.DeMessages());
      timeago.setLocaleMessages('ru', timeago.RuMessages());

      await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

      await FirebaseAnalytics.instance.setConsent(
        adStorageConsentGranted: false,
        analyticsStorageConsentGranted: true,
        adPersonalizationSignalsConsentGranted: false,
        adUserDataConsentGranted: false,
      );
      await FirebaseAnalytics.instance.setAnalyticsCollectionEnabled(!kDebugMode);
      await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(!kDebugMode);
      FlutterError.onError = kDebugMode
          ? FlutterError.dumpErrorToConsole
          : (details) {
              if (!isConnectivityError(details.exception)) FirebaseCrashlytics.instance.recordFlutterError(details);
            };
      // "none" means no screen has been shown yet, such as when Android's audio service starts the app.
      FirebaseCrashlytics.instance.setCustomKey(
        'lifecycleState',
        WidgetsBinding.instance.lifecycleState?.name ?? 'none',
      );
      AppLifecycleListener(
        onStateChange: (state) => FirebaseCrashlytics.instance.setCustomKey('lifecycleState', state.name),
      );

      const androidDebugToken = String.fromEnvironment('APP_CHECK_ANDROID_DEBUG_TOKEN');
      const appleDebugToken = String.fromEnvironment('APP_CHECK_APPLE_DEBUG_TOKEN');

      await FirebaseAppCheck.instance.activate(
        providerAndroid: kDebugMode
            ? AndroidDebugProvider(debugToken: androidDebugToken.nullIfBlank)
            : AndroidPlayIntegrityProvider(),
        providerApple: kDebugMode
            ? AppleDebugProvider(debugToken: appleDebugToken.nullIfBlank)
            : AppleAppAttestWithDeviceCheckFallbackProvider(),
      );

      final audioBibleHandler = await guardAsync(
        () => AudioService.init(
          builder: () => AudioBibleHandler(),
          config: AudioServiceConfig(
            androidNotificationChannelId: 'app.luxbible.app.channel.audio',
            androidNotificationChannelName: t.audio.notificationChannelName,
            androidNotificationChannelDescription: t.audio.notificationChannelDescription,
            androidNotificationIcon: 'drawable/ic_notification',
            androidStopForegroundOnPause: true,
            fastForwardInterval: Duration(seconds: 10),
            rewindInterval: Duration(seconds: 10),
          ),
        ).timeout(Duration(seconds: 3)),
      );

      await registerLicenses();

      final strongs = await StrongImporter().import();
      final crossReferences = await CrossReferencesImporter().import();
      final biblePlans = await BiblePlanImporter().import();
      final audioBibleTimings = await AudioBibleTimingsImporter().import();
      final verseOfTheDaySelections = await VerseOfTheDayImporter().import();

      final paths = await getPaths();
      final sharedPreferences = await SharedPreferences.getInstance();
      final packageInfo = await PackageInfo.fromPlatform();

      final timezoneService = TimezoneService();
      await timezoneService.initialize();

      final localNotificationService = LocalNotificationService();
      await localNotificationService.initialize(
        onNotificationTap: (payload) {
          VerseOfTheDayNotification.handlePayload(payload);
          BiblePlanNotification.handlePayload(payload);
        },
      );

      ref = ProviderContainer(
        overrides: [
          ...bibleDataOverrides,
          luxReaderConfigurationProvider.overrideWith((ref) => BibleReaderConfiguration.build(ref.watch(userProvider))),
          audioBibleHandlerProvider.overrideWithValue(audioBibleHandler),
          audioBibleTimingsProvider.overrideWithValue(audioBibleTimings),
          strongsProvider.overrideWithValue(strongs),
          crossReferencesProvider.overrideWithValue(crossReferences),
          includedBiblePlansProvider.overrideWithValue(biblePlans),
          verseOfTheDaySelectionsProvider.overrideWithValue(verseOfTheDaySelections),
          pathServiceProvider.overrideWithValue(paths),
          sharedPreferencesServiceProvider.overrideWithValue(sharedPreferences),
          packageInfoProvider.overrideWithValue(packageInfo),
          timezoneServiceProvider.overrideWithValue(timezoneService),
          localNotificationServiceProvider.overrideWithValue(localNotificationService),
        ],
        observers: [ProviderErrorObserver()],
      );

      ref.read(biblePlanOpenServiceProvider).initialize();
      ref.read(notebookOpenServiceProvider).initialize();
      ref.read(userDataOpenServiceProvider).initialize();
      ref.read(appLinkServiceProvider).initialize();
      ref.read(verseOfTheDayWidgetServiceProvider).initialize();
      ref.read(userProvider.notifier).refreshActiveDay();
      eagerlyLoad();

      runApp(UncontrolledProviderScope(container: ref, child: BibleApp()));
    },
    (error, stack) {
      if (kDebugMode) {
        print(error);
        print(stack);
      } else if (Firebase.apps.isNotEmpty && !isConnectivityError(error)) {
        FirebaseCrashlytics.instance.recordError(error, stack);
      }
    },
  );
}

void eagerlyLoad() {
  ref.listen(verseOfTheDayProvider, (_, _) {});
  ref.listen(localNotificationSchedulerProvider, (_, _) {});
  ref.listen(verseOfTheDayWidgetSynchronizerProvider, (_, _) {});
  for (final collection in ArticleCollection.values) {
    ref.listen(articlesProvider(collection: collection), (_, _) {});
  }
  ref.listen(bibleMapsProvider, (_, _) {});
  ref.listen(creedsProvider, (_, _) {});
  ref.listen(videoCollectionsProvider, (_, _) {});
}

class BibleApp extends HookConsumerWidget {
  const BibleApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    usePostFrameEffect(() async {
      await ref.read(biblePlanOpenServiceProvider).openLaunchPlan();
      await ref.read(notebookOpenServiceProvider).openLaunchNotebook();
      await ref.read(userDataOpenServiceProvider).openLaunchUserData();
      await ref.read(appLinkServiceProvider).openLaunchLink();
      final localNotificationService = ref.read(localNotificationServiceProvider);
      final payload = await localNotificationService.getLaunchPayload();
      if (payload != null) {
        VerseOfTheDayNotification.handlePayload(payload);
        BiblePlanNotification.handlePayload(payload);
      }

      await ref.read(verseOfTheDayWidgetServiceProvider).openLaunchLink();
    });

    useOnLocalesChanged((locales) {
      final language = Language.fromLocale(locales?.firstOrNull ?? .new('en'));
      LocaleSettings.setLocaleSync(language.appLocale);
      ref.invalidate(languageProvider);
    });

    useOnAppLifecycleStateChange((_, current) async {
      if (current == .resumed) {
        await ref.read(timezoneServiceProvider).updateLocalTimezone();
        ref.invalidate(localNotificationAvailabilityProvider);
        ref.invalidate(localNotificationsProvider);
        ref.invalidate(verseOfTheDayWidgetPayloadProvider);
        await ref.read(localNotificationServiceProvider).synchronize(await ref.read(localNotificationsProvider.future));
      }
    });

    final language = ref.watch(languageProvider);
    final user = ref.watch(userProvider);
    return ToastificationWrapper(
      child: GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: MediaQuery.withClampedTextScaling(
          minScaleFactor: 1,
          maxScaleFactor: 1.8,
          child: MaterialApp(
            navigatorKey: navigatorKey,
            title: 'Lux Bible',
            locale: language.appLocale.flutterLocale,
            supportedLocales: AppLocaleUtils.instance.supportedLocales,
            localizationsDelegates: GlobalMaterialLocalizations.delegates,
            themeMode: user.theme,
            theme: theme,
            darkTheme: darkTheme,
            scrollBehavior: BouncingScrollBehavior(),
            debugShowCheckedModeBanner: false,
            navigatorObservers: [FirebaseAnalyticsObserver(analytics: FirebaseAnalytics.instance)],
            onGenerateRoute: (settings) => context.getStyledRoute(BiblePage()),
            builder: (context, child) => StyledSheetObserver(
              onScreenShown: (screenName) => FirebaseAnalytics.instance.logScreenView(screenName: screenName),
              child: SideLayoutScope(child: child!),
            ),
          ),
        ),
      ),
    );
  }
}

final class ProviderErrorObserver extends ProviderObserver {
  @override
  void providerDidFail(ProviderObserverContext context, Object error, StackTrace stackTrace) {
    developer.log('Provider ${context.provider.name ?? context.provider.runtimeType} failed with: $error');
    developer.log('Stacktrace: $stackTrace');
    // A dependent provider rethrows its dependency's failure as a ProviderException, which was already reported.
    if (!kDebugMode && error is! ProviderException && !isConnectivityError(error)) {
      FirebaseCrashlytics.instance.recordError(
        error,
        stackTrace,
        reason: 'Provider ${context.provider.name ?? context.provider.runtimeType} failed',
      );
    }
  }
}
