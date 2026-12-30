import 'dart:math' as math;

import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';

/// Swells [child] briefly each time [isFavorite] changes, not when first
/// shown; stays still when the device asks for less motion.
class FavoriteStamp extends HookWidget {
  /// Creates the stamp around [child].
  const new({required this.isFavorite, required this.child, super.key});

  /// Whether the quote is a favourite; a change starts the stamp.
  final bool isFavorite;

  /// What swells: the star, or the heart on a card.
  final Widget child;

  /// How long the stamp takes.
  static const Duration duration = Duration(milliseconds: 220);

  @override
  Widget build(BuildContext context) {
    final controller = useAnimationController(
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : duration,
    );
    final previous = usePrevious(isFavorite);
    useEffect(() {
      if (previous case final bool was when was != isFavorite) {
        controller.forward(from: 0);
      }
      return null;
    }, [isFavorite]);
    return AnimatedBuilder(
      animation: controller,
      builder: (_, child) => Transform.scale(
        scale: 1 + 0.3 * math.sin(math.pi * controller.value),
        child: child,
      ),
      child: child,
    );
  }
}
