/*
 * FLauncher
 * Copyright (C) 2024 LeanBitLab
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

import 'package:flutter/material.dart';
import 'package:flauncher/l10n/app_localizations.dart';
import 'package:provider/provider.dart';

import '../../providers/settings_service.dart';

class AccentColorPage extends StatelessWidget {
  static const String routeName = "accent_color_panel";

  static String _purple(AppLocalizations l) => l.colorPurple;
  static String _teal(AppLocalizations l) => l.colorTeal;
  static String _blue(AppLocalizations l) => l.colorBlue;
  static String _orange(AppLocalizations l) => l.colorOrange;
  static String _pink(AppLocalizations l) => l.colorPink;
  static String _green(AppLocalizations l) => l.colorGreen;
  static String _white(AppLocalizations l) => l.colorWhite;
  static String _yellow(AppLocalizations l) => l.colorYellow;
  static String _red(AppLocalizations l) => l.colorRed;
  static String _cyan(AppLocalizations l) => l.colorCyan;
  static String _indigo(AppLocalizations l) => l.colorIndigo;
  static String _lime(AppLocalizations l) => l.colorLime;
  static String _amber(AppLocalizations l) => l.colorAmber;
  static String _rose(AppLocalizations l) => l.colorRose;
  static String _iceBlue(AppLocalizations l) => l.colorIceBlue;

  // Define accent color presets with names
  static const List<(String hex, String Function(AppLocalizations) name)> colorPresets = [
    (ACCENT_COLOR_PURPLE, _purple),
    (ACCENT_COLOR_TEAL, _teal),
    (ACCENT_COLOR_BLUE, _blue),
    (ACCENT_COLOR_ORANGE, _orange),
    (ACCENT_COLOR_PINK, _pink),
    (ACCENT_COLOR_GREEN, _green),
    (ACCENT_COLOR_WHITE, _white),
    (ACCENT_COLOR_YELLOW, _yellow),
    (ACCENT_COLOR_RED, _red),
    (ACCENT_COLOR_CYAN, _cyan),
    (ACCENT_COLOR_INDIGO, _indigo),
    (ACCENT_COLOR_LIME, _lime),
    (ACCENT_COLOR_AMBER, _amber),
    (ACCENT_COLOR_ROSE, _rose),
    (ACCENT_COLOR_ICE_BLUE, _iceBlue),
  ];

  const AccentColorPage({super.key});

  Color _hexToColor(String hex) {
    return Color(int.parse('FF$hex', radix: 16));
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations localizations = AppLocalizations.of(context)!;
    return Consumer<SettingsService>(
      builder: (context, settingsService, _) {
        final currentColorHex = settingsService.accentColorHex;
        final currentColor = _hexToColor(currentColorHex);

        return Column(
          children: [
            Text(localizations.accentColor, style: Theme.of(context).textTheme.titleLarge),
            const Divider(),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.3,
                ),
                itemCount: colorPresets.length,
                itemBuilder: (context, index) {
                  final (hex, name) = colorPresets[index];
                  final isSelected = currentColorHex == hex;

                  return _ColorTile(
                    color: _hexToColor(hex),
                    name: name(localizations),
                    isSelected: isSelected,
                    autofocus: index == 0,
                    onTap: () => settingsService.setAccentColor(hex),
                  );
                },
              ),
            ),
            // Minimalist Accent Preview Indicator
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.black26,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: currentColor.withOpacity(0.5),
                    width: 1.5,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: currentColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      localizations.selectedAccent,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _ColorTile extends StatefulWidget {
  final Color color;
  final String name;
  final bool isSelected;
  final bool autofocus;
  final VoidCallback onTap;

  const _ColorTile({
    required this.color,
    required this.name,
    required this.isSelected,
    required this.onTap,
    this.autofocus = false,
  });

  @override
  State<_ColorTile> createState() => _ColorTileState();
}

class _ColorTileState extends State<_ColorTile> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final isLightColor = widget.color.computeLuminance() > 0.5;
    final iconColor = isLightColor ? Colors.black : Colors.white;

    return Actions(
      actions: <Type, Action<Intent>>{
        ActivateIntent: CallbackAction<ActivateIntent>(onInvoke: (_) => widget.onTap()),
        ButtonActivateIntent: CallbackAction<ButtonActivateIntent>(onInvoke: (_) => widget.onTap()),
      },
      child: Focus(
        autofocus: widget.autofocus,
        onFocusChange: (hasFocus) => setState(() => _focused = hasFocus),
        child: GestureDetector(
          onTap: widget.onTap,
          child: Container(
            decoration: BoxDecoration(
              color: widget.color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: _focused
                    ? Colors.white
                    : (widget.isSelected ? widget.color : Colors.transparent),
                width: _focused ? 2.5 : (widget.isSelected ? 2 : 0),
              ),
              boxShadow: _focused
                  ? [BoxShadow(color: widget.color.withOpacity(0.5), blurRadius: 8)]
                  : null,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    color: widget.color,
                    shape: BoxShape.circle,
                  ),
                  child: widget.isSelected
                      ? Icon(Icons.check, color: iconColor, size: 10)
                      : null,
                ),
                const SizedBox(width: 8),
                Text(
                  widget.name,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: _focused || widget.isSelected ? FontWeight.bold : FontWeight.w500,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
