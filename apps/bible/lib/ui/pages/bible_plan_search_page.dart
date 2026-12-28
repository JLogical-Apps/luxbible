import 'package:bible/models/bible_plan.dart';
import 'package:bible/models/bible_plan_season.dart';
import 'package:bible/providers/bible_plan_history_provider.dart';
import 'package:bible/providers/bible_plans_provider.dart';
import 'package:bible/providers/custom_bible_plans_provider.dart';
import 'package:bible/providers/user_provider.dart';
import 'package:bible/ui/pages/bible_plan_history_page.dart';
import 'package:bible/ui/pages/create_bible_plan_page.dart';
import 'package:bible/ui/sheets/bible_plan_pace_sheet.dart';
import 'package:bible/ui/widgets/advent_banner.dart';
import 'package:bible/ui/widgets/bible_plan_file_list_items.dart';
import 'package:bible/ui/widgets/bible_plan_history_list_items.dart';
import 'package:bible/ui/widgets/bible_plan_tile.dart';
import 'package:bible/utils/extensions/ref_extensions.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:lux/i18n.dart';
import 'package:lux/lux.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:style/style.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:utils_core/utils_core.dart';

enum BiblePlanSearchSource { included, custom }

class BiblePlanSearchPage extends HookConsumerWidget implements StyledRoute<String> {
  final String? initialPlanId;

  const BiblePlanSearchPage({super.key, this.initialPlanId});

  @override
  String get path => '/bible-plans/find';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final planById = ref.watch(biblePlansProvider);
    final customPlanById = ref.watch(customBiblePlansProvider);
    final user = ref.watch(userProvider);

    final scopeState = useState<BiblePlanScope?>(null);
    final scope = scopeState.value;

    final sourceState = useState<BiblePlanSearchSource?>(null);
    final source = sourceState.value;

    final now = DateTime.now();
    final matchingPlanById = planById
        .where((planId, _) => BiblePlanType.getById(planId)?.isListedOn(now) ?? true)
        .where(
          (planId, _) =>
              source == null ||
              (source == .custom ? customPlanById.containsKey(planId) : !customPlanById.containsKey(planId)),
        )
        .where((planId, plan) => scope == null || plan.scope == scope);

    final promotedAdventPlan =
        BiblePlanSeason.advent.isPromotedOn(now) && !user.hasStartedPlan(BiblePlanType.advent.name)
        ? matchingPlanById[BiblePlanType.advent.name]
        : null;

    Future<void> showPlan(String planId, BiblePlan plan) async {
      final isCustom = ref.read(customBiblePlansProvider).containsKey(planId);
      final hasHistory = ref.read(biblePlanHistoryProvider).hasEntriesForPlan(planId);
      final pace = await context.showStyledSheet(
        (sheetContext, _) => StyledSheet<BiblePlanPace>(
          title: t.biblePlans.startPlanQuestion.toText(),
          trailing: StyledCircleButton.md(
            child: Symbols.more_vert.toIcon(),
            onPressed: () => context.showStyledSheet(
              (menuContext, _) => StyledSheet(
                title: plan.getDisplayName(planId).toText(),
                children: [
                  if (hasHistory)
                    BiblePlanHistoryListItem(
                      onPressed: () async {
                        menuContext.pop();
                        final resumedPlanId = await context.push(BiblePlanHistoryPage(planId: planId));
                        if (resumedPlanId == null || !context.mounted) return;

                        sheetContext.pop();
                        context.pop(resumedPlanId);
                      },
                    ),
                  BiblePlanShareListItem(planId: planId, plan: plan),
                  BiblePlanDownloadListItem(planId: planId, plan: plan),
                  if (isCustom)
                    StyledListItem(
                      leading: Icon(Symbols.delete, color: menuContext.colors.contentCritical),
                      title: t.biblePlans.deletePlan.toText(),
                      onPressed: () async {
                        menuContext.pop();
                        final shouldDelete = await context.showStyledDialog(
                          (context) => StyledDialog.confirmDelete(
                            title: t.biblePlans.deletePlanQuestion.toText(),
                            body:
                                (hasHistory
                                        ? t.biblePlans.deletePlanWithHistoryConfirmation(name: plan.name)
                                        : t.biblePlans.deletePlanConfirmation(name: plan.name))
                                    .toText(),
                            cancelLabel: t.common.nevermind.toText(),
                          ),
                        );
                        if (shouldDelete != true) return;

                        ref.read(customBiblePlansProvider.notifier).delete(planId);
                        ref.read(biblePlanHistoryProvider.notifier).deleteAllForPlan(planId);
                        if (context.mounted) context.pop();
                      },
                    ),
                ],
              ),
            ),
          ),
          children: [
            StyledList(
              children: [
                BiblePlanTile(planId: planId, plan: plan, showTags: false),
                StyledListItem(
                  leading: Symbols.calendar_month.toIcon(),
                  title: t.labels.duration.toText(),
                  subtitle: t.biblePlans.dayCount(count: plan.dayCount).toText(),
                ),
                if (BiblePlanType.getById(planId)?.source case final source?)
                  StyledListItem(
                    leading: Symbols.source.toIcon(),
                    title: t.labels.source.toText(),
                    subtitle: source.name.toText(),
                    trailing: Symbols.arrow_outward.toIcon(),
                    onPressed: () => launchUrl(Uri.parse(source.link)),
                  ),
              ],
            ),
            StyledDivider(height: 2),
            if (BiblePlanType.getById(planId) case final type?)
              ...StyledSection(
                padding: .only(top: 24),
                title: t.biblePlans.aboutThisPlan.toText(),
                children: [
                  StyledListItem(
                    leading: Symbols.view_agenda.toIcon(),
                    title: t.biblePlans.dailyReadingStructure.toText(),
                    subtitle: type.dailyReading().toText(),
                  ),
                  StyledListItem(
                    leading: Symbols.menu_book.toIcon(),
                    title: t.biblePlans.whatsCovered.toText(),
                    subtitle: type.coverage().toText(),
                  ),
                  if (type.omissions() case final omissions?)
                    StyledListItem(
                      leading: Symbols.do_not_disturb_on.toIcon(),
                      title: t.biblePlans.whatsNotCovered.toText(),
                      subtitle: omissions.toText(),
                    ),
                ],
              ).buildChildren(context),
            ...StyledSection(
              padding: .only(top: 24),
              title: t.labels.days.toText(),
              children: plan.days
                  .mapIndexed<Widget>(
                    (dayIndex, day) => StyledListItem(
                      title: t.biblePlans.day(day: dayIndex + 1).toText(),
                      subtitle: day.getSummary().toText(),
                    ),
                  )
                  .toList(),
            ).buildChildren(context),
          ],
          buttonsBuilder: (context) => [
            StyledRectButton.primary(
              label: t.biblePlans.startPlan.toText(),
              onPressed: () async {
                final pace = await BiblePlanPaceSheet.showStart(
                  sheetContext,
                  planName: plan.getDisplayName(planId),
                  dayCount: plan.dayCount,
                  targetDate: BiblePlanType.getById(planId)?.getUpcomingTargetDate(.now()),
                );
                if (pace != null && sheetContext.mounted) sheetContext.pop(pace);
              },
            ),
          ],
        ),
      );
      if (pace != null && context.mounted) {
        ref.updateUser(
          (user) =>
              user.withStartedPlan(planId: planId, plan: plan, pace: pace).withOnboardingStepCompleted(.startBiblePlan),
        );
        context.pop(planId);
      }
    }

    usePostFrameEffect(() {
      if (initialPlanId case final planId?) {
        if (planById[planId] case final plan?) showPlan(planId, plan);
      }
    });

    return StyledPage(
      title: t.biblePlans.startABiblePlan.toText(),
      body: Column(
        crossAxisAlignment: .stretch,
        children: [
          SafeArea(
            top: false,
            bottom: false,
            child: SingleChildScrollView(
              scrollDirection: .horizontal,
              padding: .symmetric(horizontal: 16),
              child: Row(
                spacing: 8,
                children: [
                  StyledPillButton.md(
                    colorBuilder: scope == null ? null : .surfacePrimaryInverted,
                    leading: Symbols.book_6.toIcon(),
                    label: (scope?.title() ?? t.labels.scope).toText(),
                    trailing: Symbols.keyboard_arrow_down.toIcon(),
                    onPressed: () async {
                      final newScope = await context.showStyledSheet(
                        (context, _) => StyledSelectionSheet<BiblePlanScope>(
                          title: t.labels.scope.toText(),
                          options: BiblePlanScope.values,
                          optionMapper: (scope) =>
                              StyledSelectOption(title: scope.title().toText(), subtitle: scope.description().toText()),
                          initialOption: scope,
                          trailing: scope == null
                              ? null
                              : StyledCircleButton.md(
                                  child: Symbols.delete.toIcon(),
                                  onPressed: () {
                                    scopeState.value = null;
                                    context.pop();
                                  },
                                ),
                        ),
                      );
                      if (newScope != null) scopeState.value = newScope;
                    },
                  ),
                  StyledPillButton.md(
                    colorBuilder: source == null ? null : .surfacePrimaryInverted,
                    leading: Symbols.source.toIcon(),
                    label: (source?.title() ?? t.labels.source).toText(),
                    trailing: Symbols.keyboard_arrow_down.toIcon(),
                    onPressed: () async {
                      final newSource = await context.showStyledSheet(
                        (context, _) => StyledSelectionSheet<BiblePlanSearchSource>(
                          title: t.labels.source.toText(),
                          options: BiblePlanSearchSource.values,
                          optionMapper: (source) => StyledSelectOption(
                            title: source.title().toText(),
                            subtitle: source.description().toText(),
                          ),
                          initialOption: source,
                          trailing: source == null
                              ? null
                              : StyledCircleButton.md(
                                  child: Symbols.delete.toIcon(),
                                  onPressed: () {
                                    sourceState.value = null;
                                    context.pop();
                                  },
                                ),
                        ),
                      );
                      if (newSource != null) sourceState.value = newSource;
                    },
                  ),
                ],
              ),
            ),
          ),
          gapH8,
          Expanded(
            child: StyledDock(
              shrinkWrap: false,
              children: [
                if (matchingPlanById.isEmpty)
                  Padding(
                    padding: .all(16),
                    child: StyledTile.message(
                      leading: Symbols.search_off.toIcon(),
                      title: t.emptyStates.noMatchingPlans.toText(),
                    ),
                  ),
                if (promotedAdventPlan != null)
                  Padding(
                    padding: MediaQuery.viewPaddingOf(context).onlyHorizontal + .symmetric(horizontal: 16, vertical: 4),
                    child: AdventBanner(
                      plan: promotedAdventPlan,
                      date: now,
                      onPressed: () => showPlan(BiblePlanType.advent.name, promotedAdventPlan),
                    ),
                  ),
                ...matchingPlanById
                    .where((planId, _) => promotedAdventPlan == null || planId != BiblePlanType.advent.name)
                    .mapToIterable(
                      (planId, plan) => BiblePlanTile(
                        planId: planId,
                        plan: plan,
                        trailing: Icon(Symbols.chevron_right),
                        onPressed: () => showPlan(planId, plan),
                      ),
                    ),
              ],
              buttonsBuilder: (context) => [
                StyledRectButton.primary(
                  label: t.biblePlans.createCustomPlan.toText(),
                  onPressed: () async {
                    final planId = await context.push(CreateBiblePlanPage());
                    if (planId != null && context.mounted) context.pop(planId);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

extension BiblePlanSearchSourceExtension on BiblePlanSearchSource {
  String title() => switch (this) {
    .included => t.biblePlans.includedPlans,
    .custom => t.common.custom,
  };

  String description() => switch (this) {
    .included => t.biblePlans.includedPlansDescription,
    .custom => t.biblePlans.customPlansDescription,
  };
}
