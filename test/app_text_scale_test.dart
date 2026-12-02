import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pishkhan_mobile/core/di/injection_container.dart';
import 'package:pishkhan_mobile/main.dart';

import 'support/auth_test_dependencies.dart';

void main() {
  setUp(configureAuthTestDependencies);
  tearDown(() => getIt.reset());

  Future<double> effectiveScaleFor(
    WidgetTester tester,
    double platformScale,
  ) async {
    tester.binding.platformDispatcher.textScaleFactorTestValue = platformScale;
    addTearDown(
      tester.binding.platformDispatcher.clearTextScaleFactorTestValue,
    );
    await tester.pumpWidget(const PishkhanApp());
    await tester.pumpAndSettle();

    final context = tester.element(find.text('ورود با کد ملی'));
    return MediaQuery.textScalerOf(context).scale(20) / 20;
  }

  testWidgets('ignores device font sizes smaller than default (min 1.0x)', (
    tester,
  ) async {
    expect(await effectiveScaleFor(tester, 0.7), closeTo(1.0, 0.0001));
    expect(await effectiveScaleFor(tester, 0.85), closeTo(1.0, 0.0001));
  });

  testWidgets('allows up to 15% font size increase and caps larger scales', (
    tester,
  ) async {
    expect(await effectiveScaleFor(tester, 1.0), closeTo(1.0, 0.0001));
    expect(await effectiveScaleFor(tester, 1.05), closeTo(1.05, 0.0001));
    expect(await effectiveScaleFor(tester, 1.15), closeTo(1.15, 0.0001));
    expect(await effectiveScaleFor(tester, 1.5), closeTo(1.15, 0.0001));
    expect(await effectiveScaleFor(tester, 2.5), closeTo(1.15, 0.0001));
  });
}
