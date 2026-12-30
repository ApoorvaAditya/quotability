import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoIcons;
import 'package:material_ui/material_ui.dart';
import 'package:quotability/design_system/ui_style.dart';

/// An icon in every vocabulary: a Material glyph, a Cupertino glyph for what
/// Flutter draws on Apple platforms, and an SF Symbol for native controls.
///
/// Adaptive widgets only accept [AppIcon]s, so an icon that would be missing
/// on one platform cannot be passed. Add new icons to [AppIcons].
@immutable
final class AppIcon {
  const new _({
    required this.material,
    required this.cupertino,
    required this.sfSymbol,
  });

  /// Glyph used by Material widgets.
  final IconData material;

  /// Glyph that looks like Apple's.
  final IconData cupertino;

  /// SF Symbol name used by native Apple controls
  /// (see Apple's SF Symbols app for names).
  final String sfSymbol;

  /// The glyph for what Flutter draws on this platform.
  IconData of(BuildContext context) => switch (UiStyle.of(context)) {
    UiStyle.apple => cupertino,
    UiStyle.material => material,
  };
}

/// Every icon the app uses.
abstract final class AppIcons {
  /// Increase / add.
  static const AppIcon add = AppIcon._(
    material: Icons.add,
    cupertino: CupertinoIcons.add,
    sfSymbol: 'plus',
  );

  /// Decrease / remove.
  static const AppIcon remove = AppIcon._(
    material: Icons.remove,
    cupertino: CupertinoIcons.minus,
    sfSymbol: 'minus',
  );

  /// Settings.
  static const AppIcon settings = AppIcon._(
    material: Icons.settings_outlined,
    cupertino: CupertinoIcons.gear,
    sfSymbol: 'gearshape',
  );

  /// The option that is on.
  static const AppIcon check = AppIcon._(
    material: Icons.check,
    cupertino: CupertinoIcons.checkmark_alt,
    sfSymbol: 'checkmark',
  );

  /// Choose from a list.
  static const AppIcon choose = AppIcon._(
    material: Icons.unfold_more,
    cupertino: CupertinoIcons.chevron_up_chevron_down,
    sfSymbol: 'chevron.up.chevron.down',
  );

  /// Marked as a favourite.
  static const AppIcon favorite = AppIcon._(
    material: Icons.star,
    cupertino: CupertinoIcons.star_fill,
    sfSymbol: 'star.fill',
  );

  /// Not marked as a favourite.
  static const AppIcon notFavorite = AppIcon._(
    material: Icons.star_border,
    cupertino: CupertinoIcons.star,
    sfSymbol: 'star',
  );

  /// Delete for good.
  static const AppIcon delete = AppIcon._(
    material: Icons.delete_outline,
    cupertino: CupertinoIcons.delete,
    sfSymbol: 'trash',
  );

  /// Kept private.
  static const AppIcon private = AppIcon._(
    material: Icons.lock_outline,
    cupertino: CupertinoIcons.lock,
    sfSymbol: 'lock',
  );

  /// Search.
  static const AppIcon search = AppIcon._(
    material: Icons.search,
    cupertino: CupertinoIcons.search,
    sfSymbol: 'magnifyingglass',
  );

  /// A day on the calendar.
  static const AppIcon calendar = AppIcon._(
    material: Icons.calendar_today_outlined,
    cupertino: CupertinoIcons.calendar,
    sfSymbol: 'calendar',
  );

  /// Close without saving.
  static const AppIcon close = AppIcon._(
    material: Icons.close,
    cupertino: CupertinoIcons.xmark,
    sfSymbol: 'xmark',
  );

  /// The people who said things.
  static const AppIcon people = AppIcon._(
    material: Icons.people_outline,
    cupertino: CupertinoIcons.person_2,
    sfSymbol: 'person.2',
  );

  /// Change a name.
  static const AppIcon edit = AppIcon._(
    material: Icons.edit_outlined,
    cupertino: CupertinoIcons.pencil,
    sfSymbol: 'pencil',
  );

  /// Pick a colour.
  static const AppIcon palette = AppIcon._(
    material: Icons.palette_outlined,
    cupertino: CupertinoIcons.paintbrush,
    sfSymbol: 'paintpalette',
  );

  /// Two of the same, made one.
  static const AppIcon merge = AppIcon._(
    material: Icons.merge,
    cupertino: CupertinoIcons.arrow_merge,
    sfSymbol: 'arrow.triangle.merge',
  );

  /// Deal again, in a new order.
  static const AppIcon shuffle = AppIcon._(
    material: Icons.shuffle,
    cupertino: CupertinoIcons.shuffle,
    sfSymbol: 'shuffle',
  );

  /// The next one.
  static const AppIcon next = AppIcon._(
    material: Icons.arrow_forward,
    cupertino: CupertinoIcons.arrow_right,
    sfSymbol: 'arrow.right',
  );
}
