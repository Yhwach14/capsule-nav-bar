/// A floating, frosted-glass capsule navigation bar for Flutter.
///
/// ## Quick start
///
/// ```dart
/// import 'package:capsule_nav_bar/capsule_nav_bar.dart';
///
/// // Wrap your page content with CapsuleNavScaffold:
/// CapsuleNavScaffold(
///   currentIndex: _selectedIndex,
///   onChanged: (i) => setState(() => _selectedIndex = i),
///   items: const [
///     CapsuleNavItem(label: 'Home',     icon: Icons.home_outlined,     activeIcon: Icons.home_rounded),
///     CapsuleNavItem(label: 'Search',   icon: Icons.search_outlined,   activeIcon: Icons.search_rounded),
///     CapsuleNavItem(label: 'Settings', icon: Icons.settings_outlined, activeIcon: Icons.settings_rounded),
///   ],
///   body: MyPageBody(),
/// );
/// ```
///
/// Or use the bar on its own inside a [Scaffold.bottomNavigationBar]:
///
/// ```dart
/// bottomNavigationBar: FloatingCapsuleNavBar(
///   currentIndex: _index,
///   onChanged: (i) => setState(() => _index = i),
///   items: const [ ... ],
/// ),
/// ```
library capsule_nav_bar;

export 'src/capsule_nav_item.dart';
export 'src/floating_capsule_nav_bar.dart';
export 'src/capsule_nav_scaffold.dart';
