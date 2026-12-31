import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'capsule_nav_item.dart';

/// A frosted-glass, pill-shaped floating navigation bar.
///
/// Typically used as [Scaffold.bottomNavigationBar], or via the higher-level
/// [CapsuleNavScaffold] which handles the collapse-on-scroll behaviour for you.
///
/// ### Parameters
///
/// | Parameter          | Description |
/// |--------------------|-------------|
/// | [currentIndex]     | Index of the currently selected item. |
/// | [onChanged]        | Called with the new index when a tab is tapped. |
/// | [items]            | List of [CapsuleNavItem] destinations (2–5 recommended). |
/// | [collapsed]        | When `true` the bar shrinks to show only the active icon. |
/// | [onExpandRequested]| Called when the user taps the collapsed bar. |
class FloatingCapsuleNavBar extends StatelessWidget {
  const FloatingCapsuleNavBar({
    super.key,
    required this.currentIndex,
    required this.onChanged,
    required this.items,
    this.collapsed = false,
    this.onExpandRequested,
  });

  final int currentIndex;
  final ValueChanged<int> onChanged;
  final List<CapsuleNavItem> items;

  /// Collapses the bar to a single-icon pill. Defaults to `false`.
  final bool collapsed;

  /// Fired when the user taps the bar while it is collapsed.
  final VoidCallback? onExpandRequested;

  // ── Layout constants ───────────────────────────────────────────────────────

  /// Height of the bar.
  static const double barHeight = 64;

  /// Horizontal margin from screen edges.
  static const double horizontalMargin = 20;

  /// Margin above the system home-indicator / gesture bar.
  static const double bottomMargin = 10;

  static const double _collapsedWidth = 72;

  static const Duration _barDuration    = Duration(milliseconds: 300);
  static const Duration _contentDuration = Duration(milliseconds: 180);

  @override
  Widget build(BuildContext context) {
    final bottomInset  = MediaQuery.paddingOf(context).bottom;
    final colorScheme  = Theme.of(context).colorScheme;
    final isDark       = Theme.of(context).brightness == Brightness.dark;

    final barColor    = colorScheme.surfaceContainerHighest
        .withValues(alpha: isDark ? 0.72 : 0.86);
    final borderColor = colorScheme.outline.withValues(alpha: 0.28);
    final shadowColor = colorScheme.shadow.withValues(alpha: 0.22);
    final radius      = BorderRadius.circular(40);

    return Padding(
      padding: EdgeInsets.fromLTRB(
        horizontalMargin,
        8,
        horizontalMargin,
        bottomMargin + bottomInset,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final fullWidth = constraints.maxWidth;
          return Align(
            alignment: Alignment.bottomCenter,
            heightFactor: 1,
            child: AnimatedContainer(
              duration: _barDuration,
              curve: Curves.easeOutCubic,
              width: collapsed ? _collapsedWidth : fullWidth,
              height: barHeight,
              decoration: BoxDecoration(
                borderRadius: radius,
                boxShadow: [
                  BoxShadow(
                    color: shadowColor,
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: radius,
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 28, sigmaY: 28),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: barColor,
                      borderRadius: radius,
                      border: Border.all(color: borderColor),
                    ),
                    child: AnimatedSwitcher(
                      duration: _contentDuration,
                      child: collapsed
                          ? _buildCollapsed()
                          : _buildExpanded(context, fullWidth),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildExpanded(BuildContext context, double fullWidth) {
    final selectedFill = Theme.of(context)
        .colorScheme
        .primary
        .withValues(alpha: 0.18);

    return OverflowBox(
      key: const ValueKey('expanded'),
      alignment: Alignment.center,
      maxWidth: fullWidth,
      child: SizedBox(
        width: fullWidth,
        height: barHeight,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final slotWidth = constraints.maxWidth / items.length;
            return Stack(
              children: [
                // animated selection pill
                AnimatedPositioned(
                  duration: const Duration(milliseconds: 280),
                  curve: Curves.easeOutCubic,
                  left: currentIndex * slotWidth + 5,
                  top: 5,
                  bottom: 5,
                  width: slotWidth - 10,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: selectedFill,
                      borderRadius: BorderRadius.circular(32),
                    ),
                  ),
                ),
                Row(
                  children: [
                    for (var i = 0; i < items.length; i++)
                      Expanded(
                        child: _CapsuleNavButton(
                          item: items[i],
                          selected: currentIndex == i,
                          onTap: () {
                            HapticFeedback.selectionClick();
                            onChanged(i);
                          },
                        ),
                      ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildCollapsed() {
    return SizedBox(
      key: ValueKey('collapsed-$currentIndex'),
      width: _collapsedWidth,
      height: barHeight,
      child: _CapsuleNavButton(
        item: items[currentIndex],
        selected: true,
        onTap: () {
          HapticFeedback.selectionClick();
          onExpandRequested?.call();
        },
      ),
    );
  }
}

// ── Internal button widget ─────────────────────────────────────────────────

class _CapsuleNavButton extends StatelessWidget {
  const _CapsuleNavButton({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  final CapsuleNavItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final iconColor = selected
        ? colorScheme.primary
        : colorScheme.onSurfaceVariant;

    return Semantics(
      button: true,
      selected: selected,
      label: item.label,
      child: InkWell(
        onTap: onTap,
        customBorder: const StadiumBorder(),
        splashColor: colorScheme.primary.withValues(alpha: 0.12),
        child: Center(
          child: item.child ??
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 180),
                child: Icon(
                  selected ? (item.activeIcon ?? item.icon) : item.icon,
                  key: ValueKey(selected),
                  color: iconColor,
                  size: 26,
                ),
              ),
        ),
      ),
    );
  }
}
