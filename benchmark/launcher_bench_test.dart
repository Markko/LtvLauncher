// Counts frames, rebuilds, image requests and scroll steps of the home screen with made-up apps.
// Run it with: flutter test benchmark/launcher_bench_test.dart
// It counts work, it does not time it: frame times need a profile run on a TV.
// ignore_for_file: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flauncher/database.dart';
import 'package:flauncher/flauncher.dart';
import 'package:flauncher/flauncher_channel.dart';
import 'package:flauncher/l10n/app_localizations.dart';
import 'package:flauncher/providers/apps_service.dart';
import 'package:flauncher/providers/launcher_state.dart';
import 'package:flauncher/providers/network_service.dart';
import 'package:flauncher/providers/notifications_service.dart';
import 'package:flauncher/providers/settings_service.dart';
import 'package:flauncher/providers/tv_inputs_service.dart';
import 'package:flauncher/providers/wallpaper_service.dart';
import 'package:flauncher/providers/watch_next_service.dart';
import 'package:flauncher/providers/weather_service.dart';
import 'package:flauncher/widgets/app_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

int rebuilds = 0, paints = 0;
Map<String, int> calls = {};
Map<String, int> byType = {};
Map<String, int> paintTypes = {};
late Uint8List png;

void reset() { rebuilds = 0; paints = 0; byType = {}; paintTypes = {}; }
String top(Map<String, int> m, [int n = 8]) => ((m.entries.toList()..sort((a, b) => b.value - a.value)).take(n).map((e) => '${e.key}:${e.value}')).join(' ');

Future<Uint8List> makePng() async {
  final r = ui.PictureRecorder();
  Canvas(r).drawRect(const Rect.fromLTWH(0, 0, 320, 180), Paint()..color = Colors.blue);
  final img = await r.endRecording().toImage(320, 180);
  return (await img.toByteData(format: ui.ImageByteFormat.png))!.buffer.asUint8List();
}

Future<AppsService> start(WidgetTester tester, int tv, int nonTv, {Map<String, Object> prefs = const {}, bool visible = true, bool noBanner = false, bool warm = true}) async {
  tester.view.physicalSize = const Size(1920, 1080);
  tester.view.devicePixelRatio = 2.0;
  addTearDown(tester.view.reset);
  calls = {};
  SharedPreferences.setMockInitialValues(prefs);
  late AppsService apps;
  late LauncherState ls;
  late SettingsService settings;
  final channel = FLauncherChannel();
  await tester.runAsync(() async {
    png = await makePng();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('me.efesser.flauncher/method'), (c) async {
      calls[c.method] = (calls[c.method] ?? 0) + 1;
      switch (c.method) {
        case 'getApplications':
          return [for (var i = 0; i < tv + nonTv; i++) {'packageName': 'app.${i.toString().padLeft(3, '0')}', 'name': 'App $i', 'version': '1', 'sideloaded': i >= tv}];
        case 'getApplicationBanner':
        case 'getApplicationIcon':
          final k = '${c.method}/${c.arguments}';
          calls[k] = (calls[k] ?? 0) + 1;
          await Future.delayed(const Duration(milliseconds: 5));
          return (noBanner && c.method == 'getApplicationBanner') ? Uint8List(0) : png;
        case 'getActiveNetworkInformation': return {};
        case 'getTvInputs': case 'getActiveNotifications': case 'getWatchNextPrograms': case 'getUninstalledPackages': return [];
        case 'getLatestWeatherData': return null;
        default: return false;
      }
    });
    for (final e in ['apps', 'network', 'notifications', 'weather', 'watch_next']) {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockStreamHandler(EventChannel('me.efesser.flauncher/event_$e'), MockStreamHandler.inline(onListen: (_, __) {}));
    }
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('plugins.flutter.io/path_provider'), (_) async => '/tmp/nowall');
    settings = SettingsService(await SharedPreferences.getInstance());
    apps = AppsService(channel, FLauncherDatabase.inMemory(), settings);
    ls = LauncherState();
    while (!apps.initialized) { await Future.delayed(const Duration(milliseconds: 1)); }
  });
  if (!visible) ls.toggleLauncherVisibility();
  await tester.pumpWidget(MultiProvider(
    providers: [
      ChangeNotifierProvider.value(value: settings), ChangeNotifierProvider.value(value: apps), ChangeNotifierProvider.value(value: ls),
      ChangeNotifierProvider(create: (_) => NetworkService(channel)),
      ChangeNotifierProvider(create: (_) => WallpaperService(channel, settings)),
      ChangeNotifierProvider(create: (_) => TvInputsService(channel)),
      ChangeNotifierProvider(create: (_) => NotificationsService(channel)),
      ChangeNotifierProvider(create: (_) => WatchNextService(channel)),
      ChangeNotifierProvider(create: (_) => WeatherService(channel)),
    ],
    child: MaterialApp(
      theme: ThemeData(brightness: Brightness.dark, splashFactory: NoSplash.splashFactory),
      localizationsDelegates: const [AppLocalizations.delegate, GlobalMaterialLocalizations.delegate, GlobalWidgetsLocalizations.delegate],
      supportedLocales: AppLocalizations.supportedLocales,
      home: FLauncher()),
  ));
  for (var i = 0; i < 12; i++) {
    await tester.runAsync(() => Future.delayed(const Duration(milliseconds: 40)));
    await tester.pump(const Duration(milliseconds: 100));
  }
  if (visible && warm) {
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await frames(tester, 400);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await frames(tester, 400);
  }
  debugOnRebuildDirtyWidget = (e, _) { rebuilds++; final t = e.widget.runtimeType.toString(); byType[t] = (byType[t] ?? 0) + 1; };
  debugOnProfilePaint = (r) { paints++; final t = r.runtimeType.toString(); paintTypes[t] = (paintTypes[t] ?? 0) + 1; };
  reset();
  return apps;
}

Future<void> finish(WidgetTester tester) async {
  debugOnRebuildDirtyWidget = null; debugOnProfilePaint = null;
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(seconds: 5));
}

Future<int> frames(WidgetTester tester, int ms, [void Function()? each]) async {
  int n = 0;
  for (var t = 0; t < ms; t += 16) {
    if (tester.binding.hasScheduledFrame) n++;
    await tester.pump(const Duration(milliseconds: 16));
    each?.call();
  }
  return n;
}

void main() {
  for (final pulse in [true, false]) {
    testWidgets('idle pulse=$pulse', (tester) async {
      await start(tester, 24, 20, prefs: {'app_highlight_animation_enabled': pulse});
      final n = await frames(tester, 10000);
      print('BENCH idle10s pulse=$pulse frames=$n/625 rebuilds=$rebuilds paints=$paints top=${top(byType)} paint=${top(paintTypes)}');
      await finish(tester);
    });
  }

  testWidgets('startup calls', (tester) async {
    for (final nb in [false, true]) {
      await start(tester, 24, 20, noBanner: nb);
      await tester.runAsync(() => Future.delayed(const Duration(milliseconds: 500)));
      final dup = calls.entries.where((e) => e.key.contains('/') && e.value > 1).length;
      print('BENCH startup noBanner=$nb banner=${calls['getApplicationBanner']} icon=${calls['getApplicationIcon']} dupPackages=$dup cards=${find.byType(AppCard, skipOffstage: false).evaluate().length}');
      await finish(tester);
    }
  });

  for (final n in [24, 60, 120]) {
    testWidgets('grid $n', (tester) async {
      final a = await start(tester, n, 40, prefs: {'app_highlight_animation_enabled': false});
      final cards = find.byType(AppCard, skipOffstage: false).evaluate();
      final vis = cards.where((e) { final b = e.renderObject as RenderBox; final o = b.localToGlobal(Offset.zero); return o.dy < 540 && o.dy + b.size.height > 0 && o.dx < 960 && o.dx + b.size.width > 0; }).length;
      reset();
      final sw = Stopwatch()..start();
      a.notifyListeners();
      final f = await frames(tester, 500);
      print('BENCH grid tv=$n cardsBuilt=${cards.length} visible=$vis | notify: frames=$f rebuilds=$rebuilds paints=$paints us=${sw.elapsedMicroseconds} top=${top(byType)}');
      reset();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      final f2 = await frames(tester, 500);
      final ctx = FocusManager.instance.primaryFocus!; final w = Stopwatch()..start(); for (var q = 0; q < 50; q++) { ctx.focusInDirection(q.isEven ? TraversalDirection.right : TraversalDirection.left); } print('BENCH traversal tv=$n us/key=${w.elapsedMicroseconds / 50}');
      print('BENCH focusmove tv=$n cards=${byType['AppCard']} frames=$f2 rebuilds=$rebuilds paints=$paints top=${top(byType)} paint=${top(paintTypes)}');
      await frames(tester, 500);
      reset();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      var f3 = 0; const f4 = 0;
      for (var q = 0; q < 12; q++) { f3 += await frames(tester, 32); await tester.runAsync(() => Future.delayed(const Duration(milliseconds: 5))); }
      print('BENCH launch tv=$n frames=${f3 + f4} rebuilds=$rebuilds cards=${byType['AppCard']} rows=${byType['Consumer<AppsService>']} paints=$paints launched=${calls['launchApp']}');
      await finish(tester);
    });
  }

  testWidgets('hold right in row', (tester) async {
    await start(tester, 1, 40, prefs: {'app_highlight_animation_enabled': false});
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await frames(tester, 500);
    final row = tester.stateList<ScrollableState>(find.byType(Scrollable, skipOffstage: false)).where((s) => s.axisDirection == AxisDirection.right).first;
    final v = <double>[]; double last = row.position.pixels;
    reset();
    for (var k = 0; k < 20; k++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await frames(tester, 96, () { v.add(row.position.pixels - last); last = row.position.pixels; });
    }
    final s = v.skip(48).take(60).toList();
    final mean = s.reduce((a, b) => a + b) / s.length;
    print('BENCH hold right end=${row.position.pixels} max=${row.position.maxScrollExtent} rebuilds=$rebuilds paints=$paints meanStep=${mean.toStringAsFixed(1)} min=${s.reduce((a, b) => a < b ? a : b).toStringAsFixed(1)} max=${s.reduce((a, b) => a > b ? a : b).toStringAsFixed(1)}');
    print('BENCH steps ${s.take(24).map((e) => e.toStringAsFixed(1)).join(' ')}');
    await finish(tester);
  });

  testWidgets('hold down grid', (tester) async {
    await start(tester, 120, 10, prefs: {'app_highlight_animation_enabled': false});
    final col = tester.stateList<ScrollableState>(find.byType(Scrollable, skipOffstage: false)).firstWhere((s) => s.axisDirection == AxisDirection.down);
    final v = <double>[]; double last = col.position.pixels;
    for (var k = 0; k < 16; k++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await frames(tester, 96, () { v.add(col.position.pixels - last); last = col.position.pixels; });
    }
    print('BENCH hold down steps ${v.skip(36).take(24).map((e) => e.toStringAsFixed(1)).join(' ')}');
    await finish(tester);
  });

  testWidgets('first key', (tester) async {
    await start(tester, 120, 10, warm: false, prefs: {'app_highlight_animation_enabled': false});
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    print('BENCH firstkey cards=${byType['AppCard']} rebuilds=$rebuilds');
    await finish(tester);
  });

  for (final st in ['bounce', 'fade']) {
    testWidgets('clock $st', (tester) async {
      await start(tester, 5, 5, visible: false, prefs: {'screensaver_animation_style': st});
      final n = await frames(tester, 5000);
      print('BENCH clock $st frames=$n/313 rebuilds=$rebuilds paints=$paints top=${top(byType)} paint=${top(paintTypes)}');
      await finish(tester);
    });
  }
}
