import 'package:bible/models/user/onboarding_step.dart';
import 'package:bible/models/user/user.dart';
import 'package:lux/lux.dart';

enum Migration {
  renamedBiblePlans,
  anonymousAnalytics,
  addedTyndaleCommentary,
  optInOnboarding;

  static User migrateToLatest(User user) => values
      .skip(switch (user.latestMigration) {
        final latestMigration? => latestMigration.index + 1,
        null => 0,
      })
      .fold(user, (user, migration) => migration.migrate(user))
      .copyWith(latestMigration: values.last);

  User migrate(User user) => switch (this) {
    renamedBiblePlans =>
      user.planProgressById.keys.containsAny(['esv_through_the_bible', 'heartlight_ot_and_nt'])
          ? user.withMessage(.renamedBiblePlans)
          : user,
    anonymousAnalytics => user.withMessage(.anonymousAnalytics),
    addedTyndaleCommentary => switch (user.commentaries) {
      final commentaries? when !commentaries.has(.tyndale) => user.copyWith(commentaries: [...commentaries, .tyndale]),
      _ => user,
    },
    optInOnboarding => user.copyWith(startedOnboardingTours: OnboardingTour.values.toSet()),
  };
}
