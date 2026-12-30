import 'package:app_core/app_core.dart';

/// Whether two names are probably the same person spelled another way: one
/// is the other's first word ("Sam" and "Sam Lee"), or they differ by one
/// letter ("Priya" and "Pirya", "Jon" and "John").
bool areNearMatches(String a, String b) {
  final x = SearchText.of(a).folded;
  final y = SearchText.of(b).folded;
  if (x.isEmpty || y.isEmpty || x == y) return false;
  final firstX = x.split(' ').first;
  final firstY = y.split(' ').first;
  if ((x == firstY && y.contains(' ')) || (y == firstX && x.contains(' '))) {
    return true;
  }
  return _withinOneEdit(x, y);
}

/// One insertion, deletion, substitution or swap of neighbours.
bool _withinOneEdit(String a, String b) {
  if ((a.length - b.length).abs() > 1) return false;
  final (short, long) = a.length <= b.length ? (a, b) : (b, a);
  var i = 0;
  while (i < short.length && short[i] == long[i]) {
    i++;
  }
  if (i == short.length) return true;
  if (short.length == long.length) {
    // Substitution, or two neighbours swapped.
    final rest = short.substring(i + 1) == long.substring(i + 1);
    final swapped =
        i + 1 < short.length &&
        short[i] == long[i + 1] &&
        short[i + 1] == long[i] &&
        short.substring(i + 2) == long.substring(i + 2);
    return rest || swapped;
  }
  return short.substring(i) == long.substring(i + 1);
}
