/*
 * FLauncher
 * Copyright (C) 2021  Étienne Fesser
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, either version 3 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program.  If not, see <https://www.gnu.org/licenses/>.
 */


import 'package:flauncher/actions.dart';
import 'package:flauncher/custom_traversal_policy.dart';
import 'package:flauncher/providers/apps_service.dart';
import 'package:flauncher/providers/launcher_state.dart';
import 'package:flauncher/providers/wallpaper_service.dart';
import 'package:flauncher/widgets/apps_grid.dart';
import 'package:flauncher/widgets/category_row.dart';
import 'package:flauncher/widgets/launcher_alternative_view.dart';
import 'package:flauncher/widgets/focus_aware_app_bar.dart';
import 'package:flutter/foundation.dart' hide Category;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flauncher/widgets/continue_watching_row.dart';
import 'package:flauncher/providers/watch_next_service.dart';
import 'package:flauncher/providers/settings_service.dart';
import 'package:flauncher/l10n/app_localizations.dart';

import 'models/app.dart';
import 'models/category.dart';

class FLauncher extends StatefulWidget {
  const FLauncher({super.key});

  @override
  State<FLauncher> createState() => _FLauncherState();
}

class _FLauncherState extends State<FLauncher> {
  final GlobalKey<FocusAwareAppBarState> _appBarKey = GlobalKey();

  /// The widgets of the last build. A section that did not change returns the same widget, which
  /// Flutter then skips, tiles included.
  Map<Key, _BuiltSection> _builtSections = {};

  @override
  Widget build(BuildContext context) => Actions(
    actions: <Type, Action<Intent>>{
      MoveFocusToSettingsIntent: CallbackAction<MoveFocusToSettingsIntent>(
        onInvoke: (_) => _appBarKey.currentState?.focusSettings(),
      ),
    },
    child: FocusTraversalGroup(
      policy: RowByRowTraversalPolicy(),
      child: Stack(
        children: [
          RepaintBoundary(
            // Flutter won't raster-cache a plain gradient on its own; this hint keeps the background between frames.
            child: CustomPaint(
              isComplex: true,
              painter: const _NoPainter(),
              child: Consumer<WallpaperService>(
                builder: (_, wallpaperService, __) => _wallpaper(context, wallpaperService)
              ),
            ),
          ),
          Consumer<LauncherState>(
            builder: (_, state, child) => Visibility(
              child: child!,
              replacement: const Center(
                child: AlternativeLauncherView()
              ),
              visible: state.launcherVisible
            ),
            child: Scaffold(
              backgroundColor: Colors.transparent,
              appBar: FocusAwareAppBar(key: _appBarKey, clockSize: context.select<SettingsService, int>((s) => s.statusBarClockSize)),
              body: Padding(
                padding: EdgeInsets.zero,
                child: Selector<AppsService, List<_SectionState>?>(
                  selector: (_, appsService) => appsService.initialized
                      ? [for (final section in appsService.launcherSections) _SectionState(section)]
                      : null,
                  shouldRebuild: (previous, next) => !listEquals(previous, next),
                  builder: (context, sections, _) {
                    if (sections == null) return _emptyState(context);

                    return Selector<WatchNextService, bool>(
                      selector: (_, watchNext) => watchNext.programs.isNotEmpty,
                      builder: (context, hasContinuingPrograms, _) =>
                          Selector<SettingsService, ({bool show, int order})>(
                            selector: (_, settings) => (
                              show: settings.showContinueWatching,
                              order: settings.continueWatchingOrder,
                            ),
                            builder: (context, cwSettings, _) =>
                                // Lazy: only tiles near the viewport are
                                // built. cacheExtent keeps the next row laid
                                // out so D-pad up/down can find it.
                                CustomScrollView(
                                  physics: const ClampingScrollPhysics(),
                                  cacheExtent: 400,
                                  slivers: [
                                    // Inset inside the list, not around it: the list clips at its
                                    // edge and would cut the focused tile's shadow.
                                    const SliverPadding(padding: EdgeInsets.only(top: 8)),
                                    for (final sliver in _slivers(
                                        sections,
                                        continueWatchingActive:
                                            cwSettings.show &&
                                            hasContinuingPrograms,
                                        continueWatchingOrder:
                                            cwSettings.order))
                                      SliverPadding(
                                        key: sliver.key,
                                        padding: const EdgeInsets.symmetric(horizontal: 16),
                                        sliver: sliver,
                                      ),
                                  ],
                                ),
                          ),
                    );
                  }
                )
              )
            )
          )
        ]
      )
    ),
  );

  /// One sliver per grid, and one for each run of other sections in between.
  List<Widget> _slivers(
    List<_SectionState> sections, {
    required bool continueWatchingActive,
    required int continueWatchingOrder,
  }) {
    final List<Widget> slivers = [];
    List<Widget> boxes = [];
    void addBoxes() {
      if (boxes.isEmpty) return;
      slivers.add(SliverList.list(key: ValueKey(("before", slivers.length)), children: boxes));
      boxes = [];
    }

    final Map<Key, _BuiltSection> built = {};
    final int continueWatchingIndex =
        continueWatchingActive ? continueWatchingOrder.clamp(0, sections.length) : -1;
    // Up from the first section goes to the settings icon.
    bool isFirstSection = true;

    for (int i = 0; i <= sections.length; i++) {
      if (i == continueWatchingIndex) {
        boxes.add(ContinueWatchingRow(isFirstSection: isFirstSection));
        isFirstSection = false;
      }
      if (i == sections.length) break;

      final _SectionState state = sections[i];
      final LauncherSection section = state.section;
      final Key key = ValueKey((section.runtimeType, section.id));
      if (section is! Category) {
        boxes.add(SizedBox(key: key, height: state.height!.toDouble()));
        continue;
      }

      _BuiltSection? previous = _builtSections[key];
      if (previous == null || previous.state != state || previous.isFirst != isFirstSection) {
        previous = _BuiltSection(state, isFirstSection, _category(key, section, state, isFirstSection));
      }
      built[key] = previous;
      isFirstSection = false;

      if (state.type == CategoryType.grid) {
        addBoxes();
        slivers.add(previous.widget);
      } else {
        boxes.add(previous.widget);
      }
    }
    addBoxes();
    _builtSections = built;
    return slivers;
  }

  Widget _category(Key key, Category category, _SectionState state, bool isFirstSection) =>
      switch (state.type!) {
        CategoryType.row => Padding(
            key: key,
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: CategoryRow(
              category: category,
              applications: state.applications,
              isFirstSection: isFirstSection,
            ),
          ),
        CategoryType.grid => AppsGrid(
            key: key,
            category: category,
            applications: state.applications,
            isFirstSection: isFirstSection,
          ),
      };

  Widget _wallpaper(BuildContext context, WallpaperService wallpaperService) {
    Widget background;
    if (wallpaperService.wallpaper != null) {
      final physicalSize = MediaQuery.sizeOf(context);
      background = Image(
        image: wallpaperService.wallpaper!,
        key: Key("background_${wallpaperService.version}"),
        fit: BoxFit.cover,
        height: physicalSize.height,
        width: physicalSize.width
      );
    }
    else {
      background = Container(key: const Key("background"), decoration: BoxDecoration(gradient: wallpaperService.gradient.gradient));
    }

    return Stack(
      fit: StackFit.expand,
      children: [
        background,
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.black.withOpacity(0.35),
                Colors.black.withOpacity(0.15),
                Colors.black.withOpacity(0.45),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _emptyState(BuildContext context) {
    AppLocalizations localizations = AppLocalizations.of(context)!;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(),
          const SizedBox(height: 16),
          Text(localizations.loading, style: Theme.of(context).textTheme.titleLarge),
        ],
      ),
    );
  }
}

class _NoPainter extends CustomPainter {
  const _NoPainter();

  @override
  void paint(Canvas canvas, Size size) {}

  @override
  bool shouldRepaint(_NoPainter oldDelegate) => false;
}

/// Everything about a section that the home screen shows, copied because sections change in place.
@immutable
class _SectionState {
  final LauncherSection section;
  final int? height;
  final CategoryType? type;
  final String? name;
  final int? columnsCount;
  final int? rowHeight;
  final List<App> applications;
  final List<int> _imageRevisions;

  factory _SectionState(LauncherSection section) => switch (section) {
        Category() => _SectionState._(
            section,
            type: section.type,
            name: section.name,
            columnsCount: section.columnsCount,
            rowHeight: section.rowHeight,
            applications: List.unmodifiable(section.applications),
          ),
        LauncherSpacer() => _SectionState._(section, height: section.height),
        _ => _SectionState._(section, height: 0),
      };

  _SectionState._(
    this.section, {
    this.height,
    this.type,
    this.name,
    this.columnsCount,
    this.rowHeight,
    this.applications = const [],
  }) : _imageRevisions = [for (final app in applications) app.imageRevision];

  @override
  bool operator ==(Object other) =>
      other is _SectionState &&
      identical(section, other.section) &&
      height == other.height &&
      type == other.type &&
      name == other.name &&
      columnsCount == other.columnsCount &&
      rowHeight == other.rowHeight &&
      // Compares the objects: an updated app is a new one.
      listEquals(applications, other.applications) &&
      listEquals(_imageRevisions, other._imageRevisions);

  @override
  int get hashCode => Object.hash(section, height, type, name, applications.length);
}

class _BuiltSection {
  final _SectionState state;
  final bool isFirst;
  final Widget widget;

  const _BuiltSection(this.state, this.isFirst, this.widget);
}
