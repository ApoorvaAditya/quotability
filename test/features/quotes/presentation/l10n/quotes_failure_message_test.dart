import 'package:flutter_test/flutter_test.dart';
import 'package:quotability/features/quotes/domain/failures/quotes_failure.dart';
import 'package:quotability/features/quotes/presentation/l10n/quotes_failure_message.dart';
import 'package:quotability/l10n/gen/app_localizations_en.dart';

void main() {
  test('every failure has a message', () {
    expect(
      const QuotesFailure.storage().message(AppLocalizationsEn()),
      isNotEmpty,
    );
  });
}
