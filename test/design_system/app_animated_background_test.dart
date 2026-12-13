import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guiago/app/theme/app_palette.dart';
import 'package:guiago/design_system/design_system.dart';

Widget _host({
  required Widget child,
  bool disableAnimations = false,
}) {
  return MediaQuery(
    data: MediaQueryData(disableAnimations: disableAnimations),
    child: Directionality(textDirection: TextDirection.ltr, child: child),
  );
}

void main() {
  tearDown(() => AppPalette.use(Brightness.dark));

  group('AppAnimatedBackground', () {
    testWidgets('the content stays exactly where it is while it animates', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        _host(
          child: const AppAnimatedBackground(
            child: Center(child: Text('GuiaGo', key: Key('content'))),
          ),
        ),
      );
      final Offset before = tester.getTopLeft(find.byKey(const Key('content')));

      await tester.pump(const Duration(seconds: 7));
      await tester.pump(const Duration(seconds: 11));

      expect(tester.getTopLeft(find.byKey(const Key('content'))), before);
      expect(find.text('GuiaGo'), findsOneWidget);
    });

    testWidgets('it keeps animating while the app is in the foreground', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        _host(child: const AppAnimatedBackground(child: SizedBox())),
      );

      expect(tester.binding.hasScheduledFrame, isTrue);
    });

    testWidgets('it stops when the system asks for reduced motion', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        _host(
          disableAnimations: true,
          child: const AppAnimatedBackground(child: SizedBox()),
        ),
      );
      await tester.pump();

      expect(tester.binding.hasScheduledFrame, isFalse);
    });

    testWidgets('animate: false paints a still frame', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        _host(
          child: const AppAnimatedBackground(animate: false, child: SizedBox()),
        ),
      );
      await tester.pump();

      expect(tester.binding.hasScheduledFrame, isFalse);
    });

    testWidgets('it stops in the background and resumes in the foreground', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        _host(child: const AppAnimatedBackground(child: SizedBox())),
      );

      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
      await tester.pump();
      expect(tester.binding.hasScheduledFrame, isFalse);

      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pump();
      expect(tester.binding.hasScheduledFrame, isTrue);
    });

    testWidgets('removing it disposes the controller (no leaked ticker)', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        _host(child: const AppAnimatedBackground(child: SizedBox())),
      );
      await tester.pumpWidget(_host(child: const SizedBox()));
      // The frame that removed it may still be in flight.
      await tester.pump();

      expect(tester.binding.hasScheduledFrame, isFalse);
    });
  });

  group('AppBackgroundPainter', () {
    void paintAt(AppPalette palette, double progress, Size size) {
      final ui.PictureRecorder recorder = ui.PictureRecorder();
      final Canvas canvas = Canvas(recorder);
      AppBackgroundPainter(
        animation: AlwaysStoppedAnimation<double>(progress),
        palette: palette,
      ).paint(canvas, size);
      recorder.endRecording().dispose();
    }

    test('paints every moment of the loop, dark and light, without errors', () {
      for (final AppPalette palette in <AppPalette>[
        AppPalette.dark,
        AppPalette.light,
      ]) {
        for (final double progress in <double>[0, 0.25, 0.5, 0.999, 1]) {
          paintAt(palette, progress, const Size(360, 780));
        }
      }
    });

    test('an empty or tiny area is harmless', () {
      paintAt(AppPalette.dark, 0.5, Size.zero);
      paintAt(AppPalette.dark, 0.5, const Size(1, 1));
    });

    testWidgets('the loop is seamless: the end looks like the beginning', (
      WidgetTester tester,
    ) async {
      Future<List<int>> render(double progress) async {
        final ui.PictureRecorder recorder = ui.PictureRecorder();
        AppBackgroundPainter(
          animation: AlwaysStoppedAnimation<double>(progress),
          palette: AppPalette.dark,
        ).paint(Canvas(recorder), const Size(60, 120));
        final ui.Image image = await recorder.endRecording().toImage(60, 120);
        final ByteData data = (await image.toByteData())!;
        return data.buffer.asUint8List().toList();
      }

      await tester.runAsync(() async {
        final List<int> a = await render(0);
        final List<int> b = await render(1);
        int differing = 0;
        for (int i = 0; i < a.length; i++) {
          if ((a[i] - b[i]).abs() > 2) differing++;
        }
        // Rounding only: no visible jump when the loop restarts.
        expect(differing / a.length, lessThan(0.01));
      });
    });

    test('a new palette asks for a repaint, the same one does not', () {
      const AlwaysStoppedAnimation<double> animation =
          AlwaysStoppedAnimation<double>(0);
      final AppBackgroundPainter dark = AppBackgroundPainter(
        animation: animation,
        palette: AppPalette.dark,
      );
      expect(
        dark.shouldRepaint(
          AppBackgroundPainter(animation: animation, palette: AppPalette.light),
        ),
        isTrue,
      );
      expect(
        dark.shouldRepaint(
          AppBackgroundPainter(animation: animation, palette: AppPalette.dark),
        ),
        isFalse,
      );
    });
  });
}
