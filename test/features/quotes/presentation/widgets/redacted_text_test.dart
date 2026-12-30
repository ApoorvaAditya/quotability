import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quotability/features/quotes/presentation/widgets/redacted_text.dart';

import '../../../../helpers/pump_app.dart';

void main() {
  testWidgets('draws a bar per line, never the text', (tester) async {
    final semantics = tester.ensureSemantics();
    await tester.pumpApp(
      const Scaffold(
        body: SizedBox(
          width: 200,
          child: RedactedText(
            text: 'A secret that is long enough to wrap onto more lines',
            style: TextStyle(fontSize: 20),
            semanticLabel: 'Private',
          ),
        ),
      ),
    );
    expect(find.textContaining('secret'), findsNothing);
    expect(find.bySemanticsLabel('Private'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(RedactedText),
        matching: find.byType(Container),
      ),
      findsAtLeastNWidgets(2),
    );
    semantics.dispose();
  });
}
