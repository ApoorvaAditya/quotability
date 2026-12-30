import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:quotability/features/quotes/presentation/widgets/attribution.dart';
import 'package:quotability/l10n/gen/app_localizations_en.dart';

import '../../../../helpers/fixtures.dart';

void main() {
  final l10n = AppLocalizationsEn();

  test('says who said a line, how and to whom', () {
    final cases = {
      turnOf('a', speaker: 'Mom'): 'Mom said',
      turnOf('a', speaker: 'Mom', verb: 'yelled'): 'Mom yelled',
      turnOf('a', speaker: 'Mom', saidTo: 'Dad'): 'Mom said to Dad',
      turnOf('a', speaker: 'Mom', verb: 'yelled', saidTo: 'Dad'):
          'Mom yelled to Dad',
      turnOf('a', saidTo: 'Dad'): 'Said to Dad',
      turnOf('a', verb: 'yelled', saidTo: 'Dad'): 'yelled to Dad',
      turnOf('a', verb: 'yelled'): 'yelled',
    };
    for (final MapEntry(:key, :value) in cases.entries) {
      expect(attributionOf(key, l10n), Some(value), reason: value);
    }
  });

  test('says nothing for a line without anyone', () {
    expect(attributionOf(turnOf('a'), l10n), const None());
  });
}
