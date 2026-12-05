import 'dart:io';
import 'dart:ui' as ui;

import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pishkhan_mobile/features/dashboard/presentation/shared/dashboard_services.dart';
import 'package:pishkhan_mobile/features/dashboard/presentation/shared/widgets/dashboard_category_heading.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

void main() {
  setUpAll(() async {
    final fonts = FontLoader(AppTypography.defaultFontFamily);
    for (final weight in ['Regular', 'Medium', 'DemiBold']) {
      fonts.addFont(
        rootBundle.load(
          'packages/avp_ui/assets/fonts/IRANYekanXFaNum-$weight.ttf',
        ),
      );
    }
    await fonts.load();
  });

  Future<void> render(
    WidgetTester tester, {
    bool collapsed = false,
    VoidCallback? onTap,
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('fa'),
        supportedLocales: S.delegate.supportedLocales,
        localizationsDelegates: const [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        theme: AppTheme.light(),
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 335,
              child: RepaintBoundary(
                child: Material(
                  color: Colors.white,
                  child: Directionality(
                    textDirection: TextDirection.rtl,
                    child: DashboardCategoryHeading(
                      category: DashboardCategory.modern,
                      active: true,
                      collapsed: collapsed,
                      onTap: onTap ?? () {},
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    for (var frame = 0; frame < 5; frame++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pumpAndSettle();
    }
  }

  Future<Uint8List> pixels(WidgetTester tester, {String? preview}) async {
    final result = await tester.runAsync(() async {
      final boundary = tester.renderObject<RenderRepaintBoundary>(
        find
            .ancestor(
              of: find.byType(DashboardCategoryHeading),
              matching: find.byType(RepaintBoundary),
            )
            .first,
      );
      final image = await boundary.toImage();
      if (preview != null) {
        final png = await image.toByteData(format: ui.ImageByteFormat.png);
        await File(preview).writeAsBytes(png!.buffer.asUint8List());
      }
      final data = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
      image.dispose();
      return data!.buffer.asUint8List();
    });
    return result!;
  }

  testWidgets(
    'hover and pointer-down do not paint feedback, while tap still works',
    (tester) async {
      var taps = 0;
      await render(tester, onTap: () => taps++);
      final before = await pixels(tester);
      final mouse = await tester.createGesture(
        kind: ui.PointerDeviceKind.mouse,
      );
      await mouse.addPointer(location: Offset.zero);
      final center = tester.getCenter(find.byType(DashboardCategoryHeading));
      await mouse.moveTo(center);
      await tester.pump(const Duration(milliseconds: 250));
      expect(await pixels(tester), orderedEquals(before));
      await mouse.down(center);
      await tester.pump(const Duration(milliseconds: 250));
      expect(await pixels(tester), orderedEquals(before));
      expect(taps, 0);
      await mouse.up();
      await tester.pumpAndSettle();
      expect(taps, 1);
      await mouse.removePointer();
    },
  );

  testWidgets(
    'collapsed heading uses the muted design colors and medium text',
    (tester) async {
      await render(tester, collapsed: true);
      final label = tester.widget<Text>(
        find.text(DashboardCategory.modern.label()),
      );
      expect(label.style!.color, AppPalette.gray500);
      expect(label.style!.fontWeight, FontWeight.w500);
      final images = tester
          .widgetList<AvpImage>(find.byType(AvpImage))
          .toList();
      expect(images.first.color, AppPalette.gray500);
      expect(images[1].color, AppPalette.gray200);
      if (Platform.environment['UPDATE_CATEGORY_HEADER_PREVIEW'] == '1') {
        await pixels(
          tester,
          preview: '/private/tmp/dec05-muted-category-heading.png',
        );
      }
    },
  );
}
