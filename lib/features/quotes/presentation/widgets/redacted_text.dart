import 'package:material_ui/material_ui.dart';
import 'package:quotability/theme/app_tokens.dart';
import 'package:quotability/theme/theme_context.dart';

/// Black bars the shape of [text] set in [style], so a private quote shows
/// that it is there, and how long it is, without anyone reading it.
///
/// The text itself is never built into the tree, so it cannot reach the
/// screen, screen readers or screenshots; [semanticLabel] is read instead.
class RedactedText extends StatelessWidget {
  /// Creates the bars.
  const new({
    required this.text,
    required this.style,
    required this.semanticLabel,
    super.key,
  });

  /// What is hidden. Only its shape is drawn.
  final String text;

  /// How it would be set.
  final TextStyle style;

  /// Read out in place of the text.
  final String semanticLabel;

  @override
  Widget build(BuildContext context) => Semantics(
    label: semanticLabel,
    excludeSemantics: true,
    child: LayoutBuilder(
      builder: (context, constraints) {
        final painter = TextPainter(
          text: TextSpan(text: text, style: style),
          textDirection: Directionality.of(context),
          textScaler: MediaQuery.textScalerOf(context),
        )..layout(maxWidth: constraints.maxWidth);
        final lines = painter.computeLineMetrics();
        painter.dispose();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final line in lines)
              Container(
                width: line.width,
                height: line.ascent + line.descent,
                margin: EdgeInsets.only(bottom: line.descent),
                decoration: BoxDecoration(
                  color: style.color,
                  borderRadius: BorderRadius.circular(context.radii.xs),
                ),
              ),
          ],
        );
      },
    ),
  );
}
