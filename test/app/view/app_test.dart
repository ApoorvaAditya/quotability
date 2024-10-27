import 'package:flutter_test/flutter_test.dart';
import 'package:quotability/app/app.dart';
import 'package:quotability/quotes/presentation/presentation.dart';

void main() {
  group('App', () {
    testWidgets('renders QuotesScreen', (tester) async {
      await tester.pumpWidget(const App());
      expect(find.byType(QuotesScreen), findsOneWidget);
    });
  });
}
