import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:nest_client/nest_client.dart';
import 'package:nest_shared/nest_shared.dart';

import '../core/backend/server_health_repository.dart';
import 'router.dart';
import '../core/household/household_repository.dart';
import '../core/server/server_compatibility.dart';
import '../core/session/session_cache.dart';
import '../features/seasonal/domain/seasonal_logic.dart';
import '../features/seasonal/presentation/seasonal_decor.dart';
import '../features/seasonal/presentation/seasonal_providers.dart';
import '../features/tasks/presentation/task_providers.dart';
import '../l10n/app_localizations.dart';

/// A tab of the bottom tab bar. [branch] is the index of its branch in the
/// router's shell route.
class _Tab {
  const _Tab(
    this.branch,
    this.icon,
    this.label, [
    this.feature,
    this.minServerApiVersion = 1,
  ]);

  final int branch;
  final IconData icon;
  final String Function(AppLocalizations l10n) label;

  /// The household feature the tab belongs to; hidden when switched off.
  final HouseholdFeature? feature;

  /// Server API level the tab needs; hidden on older servers.
  final int minServerApiVersion;
}

/// The router branch of the More tab. It has no screen of its own: tapping
/// the tab opens the quick menu, and its entries open their screens here.
const moreBranch = 4;

final _tabs = [
  _Tab(0, LucideIcons.house, (l10n) => l10n.tabHome),
  _Tab(
    1,
    LucideIcons.shoppingBasket,
    (l10n) => l10n.tabShopping,
    HouseholdFeature.shopping,
  ),
  _Tab(
    2,
    LucideIcons.utensils,
    (l10n) => l10n.tabMeals,
    HouseholdFeature.mealPlanning,
    mealPlanApiVersion,
  ),
  _Tab(
    3,
    LucideIcons.listChecks,
    (l10n) => l10n.tabTasks,
    HouseholdFeature.tasks,
    tasksApiVersion,
  ),
  // The menu with everything that does not fit in the bar: Watchlist,
  // Calendar and Settings. Always shown.
  _Tab(4, LucideIcons.ellipsis, (l10n) => l10n.tabMore),
];

/// The main screens with the floating bottom tab bar. Tabs of features that
/// are switched off for the active household are hidden.
class NestShell extends ConsumerWidget {
  const NestShell({super.key, required this.shell});

  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final features =
        ref.watch(activeHouseholdProvider)?.household.enabledFeatures ??
        const <HouseholdFeature>[];
    final tabs = [
      for (final tab in _tabs)
        if ((tab.feature == null || features.contains(tab.feature)) &&
            ref.watch(serverSupportsProvider(tab.minServerApiVersion)))
          tab,
    ];
    if (!tabs.any((t) => t.branch == shell.currentIndex)) {
      // The feature of the open tab was switched off: go home.
      WidgetsBinding.instance.addPostFrameCallback((_) => shell.goBranch(0));
    }

    // Android back on another tab goes to Home first; on Home it leaves the
    // app. Screens opened within a tab still go back one step first.
    return PopScope(
      canPop: shell.currentIndex == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) shell.goBranch(0);
      },
      child: Scaffold(
        extendBody: true,
        body: _OfflineNoticeFrame(
          shown: ref.watch(sessionOfflineProvider),
          child: shell,
        ),
        bottomNavigationBar: _TabBar(
          theme: ref.watch(seasonalThemeProvider(_today(ref))),
          tabs: tabs,
          current: shell.currentIndex,
          onSelect: (branch) {
            if (branch == moreBranch) {
              _showMoreMenu(context, ref, features);
              return;
            }
            shell.goBranch(
              branch,
              // Tapping the open tab again returns to its first screen.
              initialLocation: branch == shell.currentIndex,
            );
          },
        ),
      ),
    );
  }
}

/// Shows a small notice above the main screens while the profile and
/// households come from the cache because the server cannot be reached.
class _OfflineNoticeFrame extends StatelessWidget {
  const _OfflineNoticeFrame({required this.shown, required this.child});

  final bool shown;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // The structure stays the same whether or not the notice shows, so the
    // screens below keep their state.
    return Column(
      children: [
        AnimatedSize(
          duration: const Duration(milliseconds: 200),
          alignment: Alignment.topCenter,
          child: shown
              ? SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                    child: NestNotice(l10n.sessionOffline),
                  ),
                )
              : const SizedBox(width: double.infinity),
        ),
        Expanded(
          child: MediaQuery.removePadding(
            context: context,
            removeTop: shown,
            child: child,
          ),
        ),
      ],
    );
  }
}

/// Space below the floating tab bar. On iOS the bar sits a little into the
/// home indicator area. On Android the system navigation bar (buttons or a
/// gesture handle) is kept clear, with the designed 20 px gap above it.
@visibleForTesting
double tabBarBottomGap(BuildContext context) {
  final inset = MediaQuery.viewPaddingOf(context).bottom;
  if (Theme.of(context).platform == TargetPlatform.android) return inset + 20;
  return inset > 20 ? inset - 6 : 20;
}

DateTime _today(WidgetRef ref) {
  final now = ref.watch(clockProvider)();
  return DateTime(now.year, now.month, now.day);
}

class _TabBar extends StatelessWidget {
  const _TabBar({
    required this.theme,
    required this.tabs,
    required this.current,
    required this.onSelect,
  });

  /// Holiday theme: snow or confetti lies on top of the bar.
  final SeasonalTheme? theme;
  final List<_Tab> tabs;
  final int current;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = NestColors.of(context);
    final radius = BorderRadius.circular(NestRadii.tabBar);

    final bar = DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: NestShadows.floating(colors),
      ),
      // Frosted glass: content scrolling underneath stays faintly visible.
      child: ClipRRect(
        borderRadius: radius,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
          child: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: colors.surface.withValues(alpha: 0.82),
              borderRadius: radius,
              border: Border.all(
                color: colors.surface.withValues(alpha: 0.6),
              ),
            ),
            child: Row(
              children: [
                for (final tab in tabs)
                  Expanded(
                    child: _TabButton(
                      icon: tab.icon,
                      label: tab.label(l10n),
                      selected: tab.branch == current,
                      onTap: () {
                        if (tab.branch != current) {
                          HapticFeedback.selectionClick();
                        }
                        onSelect(tab.branch);
                      },
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );

    return Padding(
      padding: EdgeInsets.fromLTRB(16, 0, 16, tabBarBottomGap(context)),
      child: theme == null
          ? bar
          : Stack(
              clipBehavior: Clip.none,
              children: [
                bar,
                Positioned(
                  top: -10,
                  left: 22,
                  right: 22,
                  height: 16,
                  child: SeasonalTabBarTop(theme: theme!),
                ),
              ],
            ),
    );
  }
}

class _TabButton extends StatelessWidget {
  const _TabButton({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = NestColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final color = selected ? colors.accentDark : colors.inkMuted;

    return Semantics(
      selected: selected,
      button: true,
      label: label,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          constraints: const BoxConstraints(minHeight: 54),
          padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 7),
          decoration: BoxDecoration(
            color: selected
                ? colors.accentTint
                : colors.accentTint.withValues(alpha: 0),
            borderRadius: BorderRadius.circular(NestRadii.tabBar - 6),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedScale(
                scale: selected ? 1.08 : 1,
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutBack,
                child: Icon(icon, size: 22, color: color),
              ),
              const SizedBox(height: 3),
              // Long Dutch labels shrink instead of being cut off.
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  label,
                  maxLines: 1,
                  style: textTheme.labelSmall?.copyWith(
                    color: color,
                    fontSize: 10.5,
                    letterSpacing: 0,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// One entry of the More menu.
class _MoreEntry {
  const _MoreEntry(this.icon, this.label, this.onTap);

  final IconData icon;
  final String label;
  final VoidCallback onTap;
}

/// Opens the More menu: a blurred overlay with a stack of labelled round
/// buttons above the tab bar and a close button at the bottom.
void _showMoreMenu(
  BuildContext context,
  WidgetRef ref,
  List<HouseholdFeature> features,
) {
  final l10n = AppLocalizations.of(context);
  final router = GoRouter.of(context);
  final watchOn =
      features.contains(HouseholdFeature.watchlist) &&
      ref.read(serverSupportsProvider(watchlistApiVersion));
  final entries = [
    _MoreEntry(
      LucideIcons.calendarDays,
      l10n.calendarTitle,
      () => router.go(Routes.calendar),
    ),
    if (watchOn)
      _MoreEntry(
        LucideIcons.clapperboard,
        l10n.featureWatchlist,
        () => router.go(Routes.watch),
      ),
    // Push, not go: back returns to where the user was.
    _MoreEntry(
      LucideIcons.settings,
      l10n.settingsTitle,
      () => router.push(Routes.settings),
    ),
  ];
  HapticFeedback.selectionClick();
  showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    barrierColor: Colors.transparent,
    transitionDuration: const Duration(milliseconds: 260),
    transitionBuilder: (context, animation, _, child) => child,
    pageBuilder: (dialogContext, animation, _) => _MoreMenu(
      animation: animation,
      entries: entries,
      bottom: tabBarBottomGap(dialogContext) + 66 + 14,
      closeLabel: MaterialLocalizations.of(dialogContext).closeButtonLabel,
    ),
  );
}

class _MoreMenu extends StatelessWidget {
  const _MoreMenu({
    required this.animation,
    required this.entries,
    required this.bottom,
    required this.closeLabel,
  });

  final Animation<double> animation;
  final List<_MoreEntry> entries;
  final double bottom;
  final String closeLabel;

  @override
  Widget build(BuildContext context) {
    final colors = NestColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final fade = CurvedAnimation(parent: animation, curve: Curves.easeOut);

    Widget staggered(int index, Widget child) {
      // The buttons rise one after the other, nearest to the bar first.
      final start = 0.05 * index;
      final curve = CurvedAnimation(
        parent: animation,
        curve: Interval(
          start,
          (start + 0.6).clamp(0, 1),
          curve: Curves.easeOutBack,
        ),
      );
      return AnimatedBuilder(
        animation: curve,
        builder: (context, child) => Opacity(
          opacity: curve.value.clamp(0.0, 1.0),
          child: Transform.translate(
            offset: Offset(0, 24 * (1 - curve.value)),
            child: child,
          ),
        ),
        child: child,
      );
    }

    Widget circle({
      required IconData icon,
      required String label,
      required VoidCallback onTap,
      required bool filled,
    }) => Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: Material(
        color: filled ? colors.accentDark : colors.surface,
        shape: const CircleBorder(),
        elevation: filled ? 0 : 2,
        shadowColor: colors.shadow.withValues(alpha: 0.3),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: SizedBox.square(
            dimension: 56,
            child: Icon(
              icon,
              color: filled ? colors.onAccent : colors.accentDark,
            ),
          ),
        ),
      ),
    );

    return Material(
      type: MaterialType.transparency,
      child: FadeTransition(
        opacity: fade,
        child: Stack(
          children: [
            // Frosted scrim: the screen below stays faintly visible.
            Positioned.fill(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => Navigator.of(context).pop(),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                  child: ColoredBox(
                    color: colors.background.withValues(alpha: 0.72),
                  ),
                ),
              ),
            ),
            Positioned(
              right: 22,
              bottom: bottom,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  for (final (i, entry) in entries.indexed)
                    staggered(
                      entries.length - 1 - i,
                      Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(28),
                          // The label is as tappable as the button.
                          onTap: () {
                            Navigator.of(context).pop();
                            entry.onTap();
                          },
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Flexible(
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 12),
                                  child: Text(
                                    entry.label,
                                    textAlign: TextAlign.end,
                                    style: textTheme.titleMedium,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 14),
                              circle(
                                icon: entry.icon,
                                label: entry.label,
                                filled: true,
                                onTap: () {
                                  Navigator.of(context).pop();
                                  entry.onTap();
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  staggered(
                    0,
                    circle(
                      icon: LucideIcons.x,
                      label: closeLabel,
                      filled: false,
                      onTap: () => Navigator.of(context).pop(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
