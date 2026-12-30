import 'package:app_theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

/// The top of a page on a sheet: its name, and the button that closes it. The
/// app supplies the button, in its own style. Starts below the handle
/// (`context.sizes.sheetGrip`).
class SheetTitleBar extends StatelessWidget {
  /// Creates the bar.
  const new({required this.title, required this.closeButton, super.key});

  /// Name of the page.
  final String title;

  /// Closes the sheet: nothing else on the screen does.
  final Widget closeButton;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsetsDirectional.fromSTEB(
      context.spacing.lg,
      context.sizes.sheetGrip,
      context.spacing.md,
      context.spacing.sm,
    ),
    child: Row(
      spacing: context.spacing.sm,
      children: [
        Expanded(
          child: Semantics(
            header: true,
            child: Text(
              title,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),
        ),
        closeButton,
      ],
    ),
  );
}
