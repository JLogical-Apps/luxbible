import 'package:bible/models/bible_plan.dart';
import 'package:bible/models/user/migration.dart';
import 'package:bible/models/user/user.dart';
import 'package:path/path.dart' as path;

class UserData {
  final User user;
  final Map<String, BiblePlan> customPlanById;
  final Map<String, BiblePlanHistoryEntry> planHistoryByInstanceId;

  const UserData({required this.user, required this.customPlanById, required this.planHistoryByInstanceId});

  factory UserData.fromJson(Map<String, dynamic> json) => UserData(
    user: Migration.migrateToLatest(User.fromJson(json['user'] as Map<String, dynamic>)),
    customPlanById: (json['customPlans'] as Map<String, dynamic>).map(
      (id, planJson) => MapEntry(id, BiblePlan.fromJson(planJson as Map<String, dynamic>)),
    ),
    planHistoryByInstanceId: (json['planHistory'] as Map<String, dynamic>).map(
      (instanceId, entryJson) =>
          MapEntry(instanceId, BiblePlanHistoryEntry.fromJson(entryJson as Map<String, dynamic>)),
    ),
  );

  Map<String, dynamic> toJson() => {
    'user': user.toJson(),
    'customPlans': customPlanById.map((id, plan) => MapEntry(id, plan.toJson())),
    'planHistory': planHistoryByInstanceId.map((instanceId, entry) => MapEntry(instanceId, entry.toJson())),
  };

  // IDs become filenames, so one from an edited file can't be allowed to point outside its folder.
  bool get isValid =>
      customPlanById.values.every((plan) => plan.isValid) &&
      [...customPlanById.keys, ...planHistoryByInstanceId.keys].every((id) => id.isNotEmpty && path.basename(id) == id);

  int get planCount => {
    ...user.planProgressById.keys,
    ...customPlanById.keys,
    ...planHistoryByInstanceId.values.map((entry) => entry.planId),
  }.length;
}
