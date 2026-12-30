import 'package:material_ui/material_ui.dart';
import 'package:quotability/design_system/adaptive_buttons.dart';
import 'package:quotability/l10n/l10n.dart';
import 'package:quotability/theme/theme_context.dart';

/// The spinner a screen shows while it loads, centred and announced.
class LoadingView extends StatelessWidget {
  /// Creates the indicator.
  const new({super.key});

  @override
  Widget build(BuildContext context) => Center(
    child: CircularProgressIndicator.adaptive(
      semanticsLabel: context.l10n.loadingSemanticLabel,
    ),
  );
}

/// A message in place of a screen's content, such as why it could not load,
/// read out as soon as it shows. With [onRetry], a retry button follows it,
/// so an error always has a way out.
class StatusMessage extends StatelessWidget {
  /// Creates the message.
  const new({required this.text, this.onRetry, this.style, super.key});

  /// What to say.
  final String text;

  /// What the retry button does. No button without it.
  final VoidCallback? onRetry;

  /// The text's style; the default body style without it.
  final TextStyle? style;

  @override
  Widget build(BuildContext context) => Center(
    child: SingleChildScrollView(
      padding: EdgeInsets.all(context.spacing.lg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Semantics(
            liveRegion: true,
            child: Text(text, textAlign: TextAlign.center, style: style),
          ),
          if (onRetry case final VoidCallback retry) ...[
            SizedBox(height: context.spacing.sm),
            AdaptiveButton(
              label: context.l10n.retryButtonLabel,
              onPressed: retry,
            ),
          ],
        ],
      ),
    ),
  );
}

/// Shows [message] in a snack bar, in place of any that is showing: how a
/// change that failed is reported.
void showFailureSnackBar(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}
