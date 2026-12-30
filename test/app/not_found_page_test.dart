import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quotability/app/not_found_page.dart';

import '../helpers/pump_app.dart';

void main() {
  testWidgets('says the page was not found, with a way home', (tester) async {
    await tester.pumpApp(NotFoundPage(key: UniqueKey()));
    expect(find.text('Go to home'), findsOneWidget);
  });
}
