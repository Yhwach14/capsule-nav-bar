# Capsule Nav Bar

A floating, frosted-glass capsule navigation bar for Flutter with smooth animations, auto-collapse on scroll, and full dark mode support.

> Built and designed to drop into any Flutter project in minutes.

---

## Features

- **Frosted glass pill** — blurred background with a subtle border that blends into any screen
- **Animated selection** — a filled highlight slides between tabs smoothly
- **Auto-collapse on scroll** — shrinks to a single icon when scrolling down, expands on scroll up
- **Custom tab widgets** — replace any icon with your own widget (avatar, badge, etc.)
- **Light & dark theme** — reads your app's `ColorScheme` automatically, no config needed
- **Haptic feedback** — `selectionClick` on every tap
- **Accessible** — each tab is a `Semantics` button with a label

---

## Preview

**Scrolling Nav Bar:**

<img width="351" height="263" alt="scrolling nav bar" src="https://github.com/user-attachments/assets/918db8b0-2e8c-4dab-bb5a-0b31f68860f1" />


**Nav Bar while idle:**

<img width="1173" height="202" alt="static nav bar" src="https://github.com/user-attachments/assets/533c0f98-41a9-4455-bca8-191f1db4fbf4" />


---

## Installation

### pub.dev 

```yaml
dependencies:
  capsule_nav_bar: ^1.0.1
```

### Local path (if you cloned the repo)

```yaml
dependencies:
  capsule_nav_bar:
    path: ../capsule_nav_bar # adjust to wherever you cloned it
```

Then run:

```sh
flutter pub get
```

---

## Quick start

One import gives you everything:

```dart
import 'package:capsule_nav_bar/capsule_nav_bar.dart';
```

### Recommended — `CapsuleNavScaffold`

Wraps your content and wires up collapse-on-scroll with zero extra code.

```dart
class _RootState extends State<Root> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return CapsuleNavScaffold(
      currentIndex: _index,
      onChanged: (i) => setState(() => _index = i),
      items: const [
        CapsuleNavItem(
          label: 'Home',
          icon: Icons.home_outlined,
          activeIcon: Icons.home_rounded,
        ),
        CapsuleNavItem(
          label: 'Favorites',
          icon: Icons.star_border_rounded,
          activeIcon: Icons.star_rounded,
        ),
        CapsuleNavItem(
          label: 'Settings',
          icon: Icons.settings_outlined,
          activeIcon: Icons.settings_rounded,
        ),
      ],
      body: IndexedStack(
        index: _index,
        children: const [HomePage(), FavoritesPage(), SettingsPage()],
      ),
    );
  }
}
```

### Bar only — `FloatingCapsuleNavBar`

Use this when you already manage your own `Scaffold` and just want the bar.
Set `extendBody: true` so your content slides under the floating bar.

```dart
Scaffold(
  extendBody: true,
  body: myBody,
  bottomNavigationBar: FloatingCapsuleNavBar(
    currentIndex: _index,
    onChanged: (i) => setState(() => _index = i),
    items: const [
      CapsuleNavItem(label: 'Home',   icon: Icons.home_outlined,   activeIcon: Icons.home_rounded),
      CapsuleNavItem(label: 'Search', icon: Icons.search_outlined, activeIcon: Icons.search_rounded),
      CapsuleNavItem(label: 'Profile',icon: Icons.person_outline,  activeIcon: Icons.person_rounded),
    ],
  ),
)
```

### Custom widget in a tab

Pass `child` instead of `icon` to render anything — useful for avatars, notification badges, etc.

```dart
CapsuleNavItem(
  label: 'Profile',
  child: CircleAvatar(
    radius: 14,
    backgroundImage: NetworkImage(currentUser.avatarUrl),
  ),
),
```

---

## API reference

### `CapsuleNavItem`

Describes a single destination tab.

| Property     | Type       | Required | Description                                                    |
| ------------ | ---------- | -------- | -------------------------------------------------------------- |
| `label`      | `String`   | Yes       | Shown as the accessibility / semantics label                   |
| `icon`       | `IconData` | —        | Icon displayed when the tab is not selected                    |
| `activeIcon` | `IconData` | —        | Icon displayed when selected — falls back to `icon` if omitted |
| `child`      | `Widget`   | —        | Replaces the icon entirely with a custom widget                |

> At least one of `icon` or `child` must be provided.

---

### `FloatingCapsuleNavBar`

The bar widget itself. Use as `Scaffold.bottomNavigationBar`.

| Property            | Type                   | Default | Description                                             |
| ------------------- | ---------------------- | ------- | ------------------------------------------------------- |
| `currentIndex`      | `int`                  | —       | Index of the active tab                                 |
| `onChanged`         | `ValueChanged<int>`    | —       | Called with the new index on tap                        |
| `items`             | `List<CapsuleNavItem>` | —       | The tab destinations (2–5 recommended)                  |
| `collapsed`         | `bool`                 | `false` | When `true`, bar shrinks to show only the active icon   |
| `onExpandRequested` | `VoidCallback?`        | `null`  | Called when the user taps the bar while it is collapsed |

---

### `CapsuleNavScaffold`

A `Scaffold` wrapper that handles collapse-on-scroll automatically.

| Property       | Type                   | Description                                                           |
| -------------- | ---------------------- | --------------------------------------------------------------------- |
| `body`         | `Widget`               | Your page content — can be an `IndexedStack`, a `Navigator`, anything |
| `currentIndex` | `int`                  | Index of the active tab                                               |
| `onChanged`    | `ValueChanged<int>`    | Called with the new index on tap                                      |
| `items`        | `List<CapsuleNavItem>` | The tab destinations                                                  |

**Collapse behaviour:** the scaffold listens to `ScrollNotification` at depth 0. Scrolling down collapses the bar; scrolling up or reaching the top expands it. Switching tabs always expands it.

---

## Theming

The bar reads directly from your app's `ColorScheme` — no extra configuration:

| Role                      | Used for                                       |
| ------------------------- | ---------------------------------------------- |
| `surfaceContainerHighest` | Bar background (semi-transparent)              |
| `outline`                 | Bar border                                     |
| `primary`                 | Active icon color and selection highlight fill |
| `onSurfaceVariant`        | Inactive icon color                            |
| `shadow`                  | Drop shadow                                    |

To change the accent color, adjust `ColorScheme.primary` in your `ThemeData`.

---

## Compatibility

| Flutter | Dart  |
| ------- | ----- |
| ≥ 3.10  | ≥ 3.0 |

No third-party dependencies — only `flutter/material.dart` and `flutter/services.dart`.


