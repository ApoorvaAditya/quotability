import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quotability/design_system/status_views.dart';

import '../helpers/pump_app.dart';

void main() {
  testWidgets('the loading view is a labelled spinner', (tester) async {
    await tester.pumpApp(const Scaffold(body: LoadingView()));

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.bySemanticsLabel('Loading'), findsOneWidget);
  });

  testWidgets('a status message offers a retry only when it can', (
    tester,
  ) async {
    var retried = 0;
    await tester.pumpApp(
      Scaffold(
        body: StatusMessage(text: 'Nope', onRetry: () => retried++),
      ),
    );
    await tester.tap(find.text('Try again'));
    expect(retried, 1);

    await tester.pumpApp(const Scaffold(body: StatusMessage(text: 'Empty')));
    expect(find.text('Empty'), findsOneWidget);
    expect(find.text('Try again'), findsNothing);
  });

  testWidgets('a failure snack bar replaces the one showing', (tester) async {
    await tester.pumpApp(
      Scaffold(
        body: Builder(
          builder: (context) => TextButton(
            onPressed: () => showFailureSnackBar(context, 'Could not save'),
            child: const Text('Save'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Save'));
    await tester.pump();

    expect(find.text('Could not save'), findsOneWidget);
  });
}
