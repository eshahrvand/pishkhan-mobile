import 'dart:io';
import 'dart:ui' as ui;

import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pishkhan_mobile/features/dashboard/presentation/home/widgets/dashboard_service_options_layout.dart';
import 'package:pishkhan_mobile/features/dashboard/presentation/shared/dashboard_service_group.dart';
import 'package:pishkhan_mobile/features/dashboard/presentation/shared/dashboard_services.dart';
import 'package:pishkhan_mobile/features/dashboard/presentation/shared/widgets/dashboard_service_option.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

void main() {
  setUpAll(() async {
    final loader = FontLoader(AppTypography.defaultFontFamily);
    for (final weight in ['Regular', 'Medium']) {
      loader.addFont(
        rootBundle.load(
          'packages/avp_ui/assets/fonts/IRANYekanXFaNum-$weight.ttf',
        ),
      );
    }
    await loader.load();
  });

  Future<void> render(
    WidgetTester tester,
    List<DashboardService> services, {
    double width = 335,
    double scale = 1,
    ValueChanged<DashboardService>? onSelected,
    DashboardService? disabled,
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
        home: MediaQuery(
          data: MediaQueryData(textScaler: TextScaler.linear(scale)),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Material(
              child: Align(
                alignment: Alignment.topCenter,
                child: SizedBox(
                  width: width,
                  child: SingleChildScrollView(
                    child: RepaintBoundary(
                      child: DashboardServiceOptionsLayout(
                        choices: [
                          for (final service in services)
                            DashboardServiceChoice(
                              service: service,
                              canSelect: service != disabled,
                            ),
                        ],
                        onSelected: onSelected ?? (_) {},
                      ),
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
    // SVG compilation runs in an isolate; alternate real I/O and test frames.
    for (var frame = 0; frame < 30; frame++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pumpAndSettle();
      if (find.byType(SvgPicture).evaluate().length == services.length) break;
    }
    expect(find.byType(SvgPicture), findsNWidgets(services.length));
    for (final image in find.byType(AvpImage).evaluate()) {
      final size = tester.getSize(find.byWidget(image.widget));
      expect(size.width, inInclusiveRange(1, 16));
      expect(size.height, inInclusiveRange(1, 16));
    }
  }

  Finder option(DashboardService service) => find.byWidgetPredicate(
    (widget) => widget is DashboardServiceOption && widget.service == service,
  );

  testWidgets(
    'short labels share an RTL row and the unpaired last item fills it',
    (tester) async {
      await render(tester, DashboardService.modern);
      final mobile = tester.getRect(option(DashboardService.mobileBank));
      final internet = tester.getRect(option(DashboardService.internetBank));
      final phone = tester.getRect(option(DashboardService.phoneBank));
      expect(mobile.width, 163.5);
      expect(mobile.top, internet.top);
      expect(mobile.left - internet.right, 8);
      expect(phone.width, 335);
      expect(phone.top - mobile.bottom, 8);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'long labels outside the former special cases occupy a whole row',
    (tester) async {
      await render(tester, const [
        DashboardService.mobileBank,
        DashboardService.internetBank,
        DashboardService.mobileBankPasswordRecovery,
        DashboardService.issueCheque,
        DashboardService.clearCheque,
      ]);
      final long = tester.getRect(
        option(DashboardService.mobileBankPasswordRecovery),
      );
      expect(long.width, 335);
      final cheque = tester.getRect(option(DashboardService.issueCheque));
      expect(cheque.width, 163.5);
      expect(
        cheque.top,
        tester.getRect(option(DashboardService.clearCheque)).top,
      );
      expect(cheque.top - long.bottom, 8);
      expect(tester.takeException(), isNull);

      if (Platform.environment['UPDATE_SERVICE_OPTIONS_PREVIEW'] == '1') {
        await tester.runAsync(() async {
          final boundary = tester.renderObject<RenderRepaintBoundary>(
            find
                .ancestor(
                  of: find.byType(DashboardServiceOptionsLayout),
                  matching: find.byType(RepaintBoundary),
                )
                .first,
          );
          final image = await boundary.toImage(pixelRatio: 2);
          final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
          final file = File('/private/tmp/dec05-service-options.png');
          await file.writeAsBytes(bytes!.buffer.asUint8List());
          image.dispose();
        });
      }
    },
  );

  testWidgets(
    'narrow layouts and larger fonts promote wrapped labels to full width',
    (tester) async {
      await render(tester, DashboardService.modern, width: 220, scale: 1.15);
      for (final service in DashboardService.modern) {
        expect(tester.getSize(option(service)).width, 220);
      }
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('layout keeps selection and disabled favorite behavior', (
    tester,
  ) async {
    final selected = <DashboardService>[];
    await render(
      tester,
      DashboardService.modern,
      disabled: DashboardService.mobileBank,
      onSelected: selected.add,
    );
    await tester.tap(option(DashboardService.mobileBank));
    expect(selected, isEmpty);
    await tester.tap(option(DashboardService.internetBank));
    expect(selected, [DashboardService.internetBank]);
  });

  testWidgets('all catalogue SVGs render inside their service icon frames', (
    tester,
  ) async {
    final services = DashboardCategory.values
        .expand((category) => category.services)
        .toSet()
        .toList();
    await render(tester, services);
    for (final service in services) {
      final icon = find.descendant(
        of: option(service),
        matching: find.byType(AvpImage),
      );
      final frame = find
          .ancestor(
            of: icon,
            matching: find.byWidgetPredicate(
              (widget) =>
                  widget is SizedBox &&
                  widget.width == 16 &&
                  widget.height == 16,
            ),
          )
          .first;
      expect(tester.getSize(frame), const Size(16, 16));
      final imageRect = tester.getRect(icon);
      final frameRect = tester.getRect(frame).inflate(.01);
      expect(frameRect.contains(imageRect.topLeft), isTrue);
      expect(frameRect.contains(imageRect.bottomRight), isTrue);
    }
    expect(tester.takeException(), isNull);
  });
}
