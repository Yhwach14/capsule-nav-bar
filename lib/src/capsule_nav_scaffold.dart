import 'package:flutter/material.dart';

import 'capsule_nav_item.dart';
import 'floating_capsule_nav_bar.dart';

/// A [Scaffold] wrapper that pairs your page [body] with a
/// [FloatingCapsuleNavBar] and handles the collapse-on-scroll behaviour
/// automatically.
///
/// ### Minimal example
///
/// ```dart
/// class MyApp extends StatefulWidget {
///   @override
///   State<MyApp> createState() => _MyAppState();
/// }
///
/// class _MyAppState extends State<MyApp> {
///   int _index = 0;
///
///   @override
///   Widget build(BuildContext context) {
///     return CapsuleNavScaffold(
///       currentIndex: _index,
///       onChanged: (i) => setState(() => _index = i),
///       items: const [
///         CapsuleNavItem(label: 'Home',   icon: Icons.home_outlined,   activeIcon: Icons.home_rounded),
///         CapsuleNavItem(label: 'Search', icon: Icons.search_outlined, activeIcon: Icons.search_rounded),
///         CapsuleNavItem(label: 'Profile',icon: Icons.person_outline,  activeIcon: Icons.person_rounded),
///       ],
///       body: IndexedStack(
///         index: _index,
///         children: const [HomePage(), SearchPage(), ProfilePage()],
///       ),
///     );
///   }
/// }
/// ```
///
/// ### Collapse behaviour
///
/// The bar collapses to a single-icon pill when the user scrolls **down**
/// and expands again when they scroll **up** or reach the top. This is driven
/// by a [ScrollNotification] listener at depth 0, so it works with any
/// scrollable widget inside [body] without any extra wiring.
class CapsuleNavScaffold extends StatefulWidget {
  const CapsuleNavScaffold({
    super.key,
    required this.body,
    required this.currentIndex,
    required this.onChanged,
    required this.items,
  });

  /// The main content area. Can be any widget, including an [IndexedStack].
  final Widget body;

  /// Index of the currently active tab.
  final int currentIndex;

  /// Called whenever the user selects a different tab.
  final ValueChanged<int> onChanged;

  /// Destination list passed to [FloatingCapsuleNavBar].
  final List<CapsuleNavItem> items;

  @override
  State<CapsuleNavScaffold> createState() => _CapsuleNavScaffoldState();
}

class _CapsuleNavScaffoldState extends State<CapsuleNavScaffold> {
  bool _collapsed = false;

  /// Minimum scroll delta (px) to trigger a state change, prevents jitter.
  static const double _deadZone = 2;

  @override
  void didUpdateWidget(CapsuleNavScaffold oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Always expand when the active tab changes.
    if (widget.currentIndex != oldWidget.currentIndex) {
      _setCollapsed(false);
    }
  }

  bool _onScroll(ScrollNotification notification) {
    if (notification.depth != 0) return false;

    final metrics = notification.metrics;
    final delta = notification is ScrollUpdateNotification
        ? notification.scrollDelta ?? 0.0
        : 0.0;

    if (metrics.pixels <= metrics.minScrollExtent) {
      _setCollapsed(false);
    } else if (delta > _deadZone) {
      _setCollapsed(true);
    } else if (delta < -_deadZone) {
      _setCollapsed(false);
    }
    return false;
  }

  void _setCollapsed(bool value) {
    if (_collapsed == value) return;
    setState(() => _collapsed = value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: NotificationListener<ScrollNotification>(
        onNotification: _onScroll,
        child: widget.body,
      ),
      bottomNavigationBar: FloatingCapsuleNavBar(
        currentIndex: widget.currentIndex,
        onChanged: widget.onChanged,
        items: widget.items,
        collapsed: _collapsed,
        onExpandRequested: () => _setCollapsed(false),
      ),
    );
  }
}
