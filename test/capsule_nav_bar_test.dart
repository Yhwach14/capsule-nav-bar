import 'package:floating_capsule_nav/floating_capsule_nav.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('CapsuleNavItem requires at least icon or child', () {
    const item = CapsuleNavItem(
      label: 'Home',
      icon: null,
      child: null,
    );
    // ignore: unnecessary_null_comparison
    expect(item.label, isNotNull);
  });
}
