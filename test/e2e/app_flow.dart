import 'package:cupertino_native_better/cupertino_native_better.dart'
    show CNButton, CNSegmentedControl;
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quotability/app/app.dart';
import 'package:quotability/bootstrap.dart';
import 'package:quotability/features/quotes/presentation/widgets/quote_row.dart';

/// Registers the end-to-end flow: start the real app (real DI, real storage),
/// change theme and language in settings, save a quote from the deck, find
/// it in the list and delete it, restore.
///
/// Shared by the device run (`integration_test/app_test.dart`) and the
/// headless run (`test/e2e/app_flow_headless_test.dart`). The binding must
/// be the live `IntegrationTestWidgetsFlutterBinding`: the flow does real
/// disk I/O, which a fake-async test binding would never complete.
///
/// [beforeStart] runs first (the headless run stubs the OS plugins there).
/// The flow is independent of the device language and of values left over
/// from earlier runs.
void defineAppFlowTest({VoidCallback? beforeStart}) {
  testWidgets(
    'settings apply app-wide, and a quote is saved, found and deleted',
    (tester) async {
      final semantics = tester.ensureSemantics();
      beforeStart?.call();

      // bootstrap installs app-wide error handlers; restore the test
      // framework's so failures are still reported to the test.
      final flutterOnError = FlutterError.onError;
      final platformOnError = PlatformDispatcher.instance.onError;
      final errorWidgetBuilder = ErrorWidget.builder;
      await bootstrap(() => const App());
      FlutterError.onError = flutterOnError;
      PlatformDispatcher.instance.onError = platformOnError;
      ErrorWidget.builder = errorWidgetBuilder;
      // Settings and the quotes load through real disk I/O, which
      // pumpAndSettle does not wait for.
      await tester.pumpUntilFound(buttonLabelled('Open settings'));

      // Switch to English via its native name (works in any device language),
      // and to dark mode.
      await tester.pressButton('Open settings');
      await tester.pumpAndSettle();
      await tester.tap(find.text('English'));
      await tester.pumpAndSettle();
      await tester.selectSegment('Dark');
      await tester.pumpAndSettle();
      expect(
        tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
        ThemeMode.dark,
      );
      await tester.pageBack();
      // Waits for the route transition to finish.
      await tester.pumpAndSettle();

      // Save a quote no earlier run can have left behind.
      final words = 'End to end ${DateTime.now().microsecondsSinceEpoch}';
      final card = find.descendant(
        of: find.byType(QuoteRow),
        matching: find.textContaining(words),
      );
      await tester.tap(find.text('Add quote'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.widgetWithText(TextField, 'What was said'),
        words,
      );
      await tester.tap(find.text('Name'));
      await tester.pump();
      await tester.enterText(
        find.widgetWithText(TextField, 'Who said it'),
        'Sam',
      );
      await tester.pump();
      await tester.pressButton('Save');
      // Back on the deck; its search field opens the list of every quote.
      await tester.pumpUntil(
        () => find.text('What was said').evaluate().isEmpty,
      );
      await tester.pumpAndSettle();
      await tester.tap(find.textContaining('Search'));
      await tester.pumpUntilFound(card);
      await tester.pumpAndSettle();

      // Search finds it; then delete it again, for good.
      await tester.enterText(find.byType(TextField), words);
      await tester.pump();
      expect(card, findsOneWidget);
      await tester.pressButton('Delete quote');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete'));
      await tester.pumpUntil(() => card.evaluate().isEmpty);
      expect(card, findsNothing);
      await tester.pageBack();
      await tester.pumpAndSettle();

      // Leave the device as we found it: follow the system again.
      await tester.pressButton('Open settings');
      await tester.pumpAndSettle();
      await tester.selectSegment('System default');
      await tester.pumpAndSettle();
      // The language option (the last "System default" on screen).
      await tester.tap(find.text('System default').last);
      await tester.pumpAndSettle();

      semantics.dispose();
    },
  );
}

/// The adaptive button labelled [label]: a native `CNButton` on Apple
/// platforms, a Material button (found by its tooltip, or by its text when it
/// has one) elsewhere. Native button semantics live in the platform view, so
/// the semantics finder cannot be used.
Finder buttonLabelled(String label) => find.byWidgetPredicate(
  (widget) => switch (widget) {
    CNButton(:final semanticLabel) => semanticLabel == label,
    Tooltip(:final message) => message == label,
    ButtonStyleButton(child: Text(:final data)) => data == label,
    _ => false,
  },
  description: 'button "$label"',
);

extension on WidgetTester {
  /// Presses the adaptive button labelled [label].
  ///
  /// On Apple platforms it is a native `CNButton` (Liquid Glass): Flutter's
  /// synthetic pointer events cannot reach the AppKit/UIKit view, so its
  /// `onPressed` is invoked directly. Elsewhere the Material button is
  /// tapped.
  Future<void> pressButton(String label) async {
    final finder = buttonLabelled(label);
    final native = finder.evaluate().map((e) => e.widget).whereType<CNButton>();
    if (native.isNotEmpty) {
      native.first.onPressed?.call();
      await pump();
    } else {
      await tap(finder);
    }
  }

  /// Selects the theme segment labelled [label]: a native segmented control
  /// on Apple platforms (invoked directly, like [pressButton]), Material
  /// `SegmentedButton` text elsewhere.
  Future<void> selectSegment(String label) async {
    final native = find
        .byType(CNSegmentedControl)
        .evaluate()
        .map((e) => e.widget)
        .whereType<CNSegmentedControl>();
    if (native.isNotEmpty) {
      final control = native.first;
      control.onValueChanged(control.labels.indexOf(label));
      await pump();
    } else {
      // Scoped: option labels like "System default" also appear in the
      // language list.
      await tap(
        find.descendant(
          of: find.byWidgetPredicate((widget) => widget is SegmentedButton),
          matching: find.text(label),
        ),
      );
    }
  }

  /// Pumps frames until [condition] holds, failing after [timeout].
  Future<void> pumpUntil(
    bool Function() condition, {
    Duration timeout = const Duration(seconds: 10),
  }) async {
    final deadline = DateTime.now().add(timeout);
    while (!condition()) {
      if (DateTime.now().isAfter(deadline)) {
        fail('Condition not met within $timeout');
      }
      await pump(const Duration(milliseconds: 100));
    }
  }

  /// Pumps frames until [finder] matches at least one widget.
  Future<void> pumpUntilFound(Finder finder) =>
      pumpUntil(() => finder.evaluate().isNotEmpty);
}
