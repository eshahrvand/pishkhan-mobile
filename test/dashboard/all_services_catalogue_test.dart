import 'dart:io';
import 'dart:ui' as ui;

import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pishkhan_mobile/core/di/injection_container.dart';
import 'package:pishkhan_mobile/features/dashboard/presentation/home/screens/dashboard_all_services_screen.dart';
import 'package:pishkhan_mobile/features/dashboard/presentation/home/widgets/dashboard_catalogue_icon.dart';
import 'package:pishkhan_mobile/features/dashboard/presentation/shared/dashboard_services.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

void main() {
  setUp(configureDependencies);
  tearDown(getIt.reset);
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

  testWidgets(
    'catalogue retains all services and renders their real 32px icons',
    (tester) async {
      tester.view.physicalSize = const Size(375, 900);
      tester.view.devicePixelRatio = 1;
      tester.view.padding = const FakeViewPadding(top: 24, bottom: 40);
      tester.view.viewPadding = const FakeViewPadding(top: 24, bottom: 40);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPadding);
      addTearDown(tester.view.resetViewPadding);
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
          home: const RepaintBoundary(child: DashboardAllServicesScreen()),
        ),
      );
      await tester.pumpAndSettle();
      final icons = find.byType(DashboardCatalogueIcon);
      for (var frame = 0; frame < 40; frame++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 100)),
        );
        await tester.pumpAndSettle();
        if (icons.evaluate().every(
          (element) => find
              .descendant(
                of: find.byWidget(element.widget),
                matching: find.byType(SvgPicture),
              )
              .evaluate()
              .isNotEmpty,
        )) {
          break;
        }
      }
      expect(
        tester
            .widgetList<DashboardCatalogueIcon>(icons)
            .map((w) => w.service)
            .toSet(),
        DashboardCategory.values.expand((c) => c.services).toSet(),
      );
      for (final element in icons.evaluate()) {
        final icon = find.byWidget(element.widget);
        expect(tester.getSize(icon), const Size(32, 32));
        expect(
          find.descendant(of: icon, matching: find.byType(SvgPicture)),
          findsOneWidget,
        );
        final image = find.descendant(
          of: icon,
          matching: find.byType(AvpImage),
        );
        final bounds = tester.getRect(icon).inflate(.01);
        final imageBounds = tester.getRect(image);
        expect(bounds.contains(imageBounds.topLeft), isTrue);
        expect(bounds.contains(imageBounds.bottomRight), isTrue);
      }
      expect(tester.takeException(), isNull);
      expect(
        tester
            .getTopLeft(
              find.byKey(const Key('app_service_grid_icon_all-card-list')),
            )
            .dy,
        tester
            .getTopLeft(
              find.byKey(const Key('app_service_grid_icon_all-card-virtual')),
            )
            .dy,
      );
      final searchIcon = find.byWidgetPredicate(
        (widget) =>
            widget is AvpImage &&
            widget.image!.endsWith('dashboard_catalog_search.svg'),
      );
      expect(tester.getSize(searchIcon), const Size(20, 20));

      if (Platform.environment['UPDATE_CATALOGUE_PREVIEWS'] == '1') {
        final scroll = tester
            .stateList<ScrollableState>(find.byType(Scrollable))
            .singleWhere((s) => s.position.axis == Axis.vertical);
        for (final fraction in [0.0, .5, 1.0]) {
          scroll.position.jumpTo(scroll.position.maxScrollExtent * fraction);
          await tester.pumpAndSettle();
          await tester.runAsync(() async {
            final boundary = tester.renderObject<RenderRepaintBoundary>(
              find
                  .ancestor(
                    of: find.byType(DashboardAllServicesScreen),
                    matching: find.byType(RepaintBoundary),
                  )
                  .first,
            );
            final image = await boundary.toImage(pixelRatio: 2);
            final bytes = await image.toByteData(
              format: ui.ImageByteFormat.png,
            );
            await File('/private/tmp/dec05-all-services-$fraction.png')
                .writeAsBytes(bytes!.buffer.asUint8List());
            image.dispose();
          });
        }
      }
    },
  );
}
