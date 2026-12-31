import 'package:flutter/widgets.dart';

class CapsuleNavItem {
  const CapsuleNavItem({
    required this.label,
    this.icon,
    this.activeIcon,
    this.child,
  }) : assert(
          icon != null || child != null,
          'Provide at least an icon or a custom child widget.',
        );

  /// Accessibility label and tooltip text.
  final String label;

  /// Icon shown when the item is not selected.
  final IconData? icon;

  /// Icon shown when the item is selected. Falls back to [icon] if omitted.
  final IconData? activeIcon;

  /// Replaces the icon entirely with a custom widget (e.g. a user avatar).
  final Widget? child;
}
