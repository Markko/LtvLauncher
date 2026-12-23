/*
 * FLauncher
 * Copyright (C) 2026 LeanBitLab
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

import 'dart:typed_data';

import 'package:flauncher/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:flauncher/models/app.dart';
import 'package:flauncher/providers/apps_service.dart';
import 'package:flauncher/providers/settings_service.dart';
import 'package:flauncher/providers/watch_next_service.dart';
import 'package:flauncher/widgets/rounded_switch_list_tile.dart';
import 'focusable_settings_tile.dart';

class ContinueWatchingAppsPage extends StatelessWidget {
  static const String routeName = "continue_watching_apps_panel";

  const ContinueWatchingAppsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final settingsService = context.watch<SettingsService>();
    final watchNextService = context.watch<WatchNextService>();
    final appsService = context.watch<AppsService>();

    final blockedPackages = settingsService.hiddenWatchNextPackages.toSet();

    // Packages that currently have active Watch Next items
    final activePackages = watchNextService.programs.map((p) => p.packageName).toSet().toList();

    // All installed apps sorted alphabetically
    final allApps = List<App>.from(appsService.applications)
      ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

    // Blocked apps that are known installed apps
    final knownBlockedApps = allApps.where((a) => blockedPackages.contains(a.packageName)).toList();
    final knownBlockedPkg = knownBlockedApps.map((a) => a.packageName).toSet();
    final unknownBlockedPkg = blockedPackages.where((p) => !knownBlockedPkg.contains(p)).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
          child: Row(
            children: [
              Text(
                localizations.continueWatchingApps,
                style: theme.textTheme.titleLarge,
              ),
            ],
          ),
        ),
        const Divider(),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            children: [
              // --- SECTION 1: BLOCKED APPS ---
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 8, 8, 4),
                child: Text(
                  '${localizations.blockedFromContinueWatching} (${blockedPackages.length})',
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              if (blockedPackages.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.04),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.white12),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.check_circle_outline, color: Colors.green, size: 28),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                localizations.noBlockedApps,
                                style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                localizations.allAppsAllowedDescription,
                                style: theme.textTheme.bodySmall?.copyWith(color: Colors.white54),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              else ...[
                ...knownBlockedApps.map((app) => FocusableSettingsTile(
                      autofocus: app == knownBlockedApps.first,
                      leading: FutureBuilder<Uint8List>(
                        future: appsService.getAppIcon(app.packageName),
                        builder: (context, snapshot) {
                          if (snapshot.hasData && snapshot.data!.isNotEmpty) {
                            return ClipRRect(
                              borderRadius: BorderRadius.circular(6),
                              child: Image.memory(
                                snapshot.data!,
                                width: 32,
                                height: 32,
                                fit: BoxFit.cover,
                              ),
                            );
                          }
                          return const Icon(Icons.tv, size: 32);
                        },
                      ),
                      title: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(app.name, style: theme.textTheme.bodyMedium),
                          const SizedBox(height: 2),
                          Text(
                            localizations.blockedFromContinueWatching,
                            style: const TextStyle(color: Colors.redAccent, fontSize: 11),
                          ),
                        ],
                      ),
                      trailing: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.red.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.redAccent.withOpacity(0.5)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.lock_open, size: 14, color: Colors.redAccent),
                            const SizedBox(width: 4),
                            Text(
                              localizations.unblock,
                              style: const TextStyle(
                                color: Colors.redAccent,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      onPressed: () {
                        settingsService.unhideWatchNextPackage(app.packageName);
                        watchNextService.refresh();
                      },
                    )),
                ...unknownBlockedPkg.map((pkg) => FocusableSettingsTile(
                      autofocus: knownBlockedApps.isEmpty && pkg == unknownBlockedPkg.first,
                      leading: const Icon(Icons.tv, size: 32),
                      title: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(pkg, style: theme.textTheme.bodyMedium),
                          const SizedBox(height: 2),
                          Text(
                            localizations.blockedFromContinueWatching,
                            style: const TextStyle(color: Colors.redAccent, fontSize: 11),
                          ),
                        ],
                      ),
                      trailing: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.red.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.redAccent.withOpacity(0.5)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.lock_open, size: 14, color: Colors.redAccent),
                            const SizedBox(width: 4),
                            Text(
                              localizations.unblock,
                              style: const TextStyle(
                                color: Colors.redAccent,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      onPressed: () {
                        settingsService.unhideWatchNextPackage(pkg);
                        watchNextService.refresh();
                      },
                    )),
                FocusableSettingsTile(
                  leading: const Icon(Icons.clear_all, color: Colors.orange),
                  title: Text(
                    localizations.unblockAll,
                    style: theme.textTheme.bodyMedium?.copyWith(color: Colors.orange),
                  ),
                  onPressed: () {
                    settingsService.unhideAllWatchNextPackages();
                    watchNextService.refresh();
                  },
                ),
              ],

              const Padding(
                padding: EdgeInsets.symmetric(vertical: 8),
                child: Divider(),
              ),

              // --- SECTION 2: APPS WITH CONTINUE WATCHING CONTENT ---
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 4, 8, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      localizations.continueWatchingApps,
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      localizations.activeAppsDescription,
                      style: const TextStyle(color: Colors.white54, fontSize: 11),
                    ),
                  ],
                ),
              ),

              if (activePackages.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.04),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.white12),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.info_outline, color: Colors.white60, size: 24),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            localizations.noActiveApps,
                            style: theme.textTheme.bodySmall?.copyWith(color: Colors.white60, height: 1.3),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              else
                ...activePackages.map((pkg) {
                  final app = appsService.getApp(pkg);
                  final appName = (app != null && app.name.isNotEmpty) ? app.name : pkg;
                  final isBlocked = blockedPackages.contains(pkg);
                  final count = watchNextService.programs.where((p) => p.packageName == pkg).length;

                  return RoundedSwitchListTile(
                    autofocus: blockedPackages.isEmpty && pkg == activePackages.first,
                    value: !isBlocked,
                    onChanged: (allowed) {
                      if (allowed) {
                        settingsService.unhideWatchNextPackage(pkg);
                      } else {
                        settingsService.hideWatchNextPackage(pkg);
                      }
                      watchNextService.refresh();
                    },
                    title: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(appName, style: theme.textTheme.bodyMedium),
                        const SizedBox(height: 2),
                        Text(
                          isBlocked
                              ? localizations.blockedFromContinueWatching
                              : localizations.itemsCount(count),
                          style: TextStyle(
                            fontSize: 11,
                            color: isBlocked ? Colors.redAccent : Colors.white54,
                          ),
                        ),
                      ],
                    ),
                    secondary: FutureBuilder<Uint8List>(
                      future: appsService.getAppIcon(pkg),
                      builder: (context, snapshot) {
                        if (snapshot.hasData && snapshot.data!.isNotEmpty) {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: Image.memory(
                              snapshot.data!,
                              width: 32,
                              height: 32,
                              fit: BoxFit.cover,
                            ),
                          );
                        }
                        return const Icon(Icons.tv, size: 32);
                      },
                    ),
                  );
                }),

              const Padding(
                padding: EdgeInsets.symmetric(vertical: 8),
                child: Divider(),
              ),

              // --- SECTION 3: ALL INSTALLED APPLICATIONS ---
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 4, 8, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      localizations.allInstalledApps,
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      localizations.allInstalledAppsDescription,
                      style: const TextStyle(color: Colors.white54, fontSize: 11),
                    ),
                  ],
                ),
              ),

              ...allApps.map((app) {
                final isBlocked = blockedPackages.contains(app.packageName);

                return RoundedSwitchListTile(
                  autofocus: blockedPackages.isEmpty && activePackages.isEmpty && app == allApps.first,
                  value: !isBlocked,
                  onChanged: (allowed) {
                    if (allowed) {
                      settingsService.unhideWatchNextPackage(app.packageName);
                    } else {
                      settingsService.hideWatchNextPackage(app.packageName);
                    }
                    watchNextService.refresh();
                  },
                  title: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(app.name, style: theme.textTheme.bodyMedium),
                      const SizedBox(height: 2),
                      Text(
                        isBlocked ? localizations.blocked : localizations.allowed,
                        style: TextStyle(
                          fontSize: 11,
                          color: isBlocked ? Colors.redAccent : Colors.white54,
                        ),
                      ),
                    ],
                  ),
                  secondary: FutureBuilder<Uint8List>(
                    future: appsService.getAppIcon(app.packageName),
                    builder: (context, snapshot) {
                      if (snapshot.hasData && snapshot.data!.isNotEmpty) {
                        return ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: Image.memory(
                            snapshot.data!,
                            width: 32,
                            height: 32,
                            fit: BoxFit.cover,
                          ),
                        );
                      }
                      return const Icon(Icons.tv, size: 32);
                    },
                  ),
                );
              }),
            ],
          ),
        ),
      ],
    );
  }
}
