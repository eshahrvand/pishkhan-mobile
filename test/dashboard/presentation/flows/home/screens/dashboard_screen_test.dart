import 'package:pishkhan_mobile/shared/widgets/app_service_grid_card.dart';
import 'package:pishkhan_mobile/shared/widgets/app_top_bar.dart';
import 'package:pishkhan_mobile/shared/widgets/app_drawer.dart';
import 'package:pishkhan_mobile/core/di/injection_container.dart';
import 'package:pishkhan_mobile/features/requests/presentation/reports/screens/request_reports_screen.dart';

import '../../../../support/home_tab_test_scope.dart';
import '../../../../support/dashboard_ui_finders.dart';

import 'package:flutter_localizations/flutter_localizations.dart';

import '../../../../support/dashboard_test_repositories.dart';
import '../../../../../support/router_test_app.dart';

import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pishkhan_mobile/shared/widgets/app_wallet_card.dart';

void main() {
  setUp(configureDependencies);
  tearDown(() => getIt.reset());
  setUpAll(() async {
    final loader = FontLoader(AppTypography.defaultFontFamily);
    for (final weight in ['Regular']) {
      loader.addFont(
        rootBundle.load(
          'packages/avp_ui/assets/fonts/IRANYekanXFaNum-$weight.ttf',
        ),
      );
    }
    await loader.load();
  });
  Widget subject({
    List<String> favorites = const [],
    ValueChanged<List<String>>? onChanged,
    ValueChanged<String>? onService,
    ValueChanged<String>? onPrompt,
    double textScale = 1,
    AssetBundle? assetBundle,
  }) => TestRouterApp(
    locale: const Locale('fa'),
    supportedLocales: S.delegate.supportedLocales,
    localizationsDelegates: const [
      S.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
    ],
    theme: AppTheme.light(),
    builder: (context, child) => MediaQuery(
      data: MediaQuery.of(context)
          .copyWith(textScaler: TextScaler.linear(textScale)),
      child: DefaultAssetBundle(
        bundle: assetBundle ?? rootBundle,
        child: child!,
      ),
    ),
    home: dashboardScope(
      repositories: dashboardTestRepositories(favorites: favorites),
      onFavoritesChanged: onChanged,
      onServiceRequested: onService,
      onPromptSubmitted: onPrompt,
    ),
  );

  Future<void> render(
    WidgetTester tester,
    Widget child, {
    Size size = const Size(375, 1000),
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(child);
    await tester.pumpAndSettle();
  }

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  testWidgets(
    'drawer prepares and retains all icons before opening and after scrolling',
    (tester) async {
      final bundle = DrawerCountingAssetBundle();
      await render(
        tester,
        subject(assetBundle: bundle),
        size: const Size(375, 600),
      );
      final preparedLoads = Map<String, int>.of(bundle.drawerLoads);
      expect(preparedLoads.length, greaterThanOrEqualTo(15));
      final icon = find.byKey(
        const Key('app_drawer_item_icon_home'),
        skipOffstage: false,
      );
      final image = find.descendant(
        of: icon,
        matching: find.byType(AvpImage, skipOffstage: false),
      );
      final preparedImage = tester.element(image);
      final requestsIcon = find.byKey(
        const Key('app_drawer_item_icon_requests'),
        skipOffstage: false,
      );
      final preparedRequestsIcon = tester.element(requestsIcon);
      expect(find.byType(AppDrawer), findsNothing);

      await tester.tap(find.byKey(const Key('dashboard_menu_button')));
      await tester.pump();
      expect(tester.element(image), same(preparedImage));
      final initialHomeTop = tester.getTopLeft(icon).dy;
      await tester.ensureVisible(requestsIcon);
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<AppDrawer>(find.byType(AppDrawer))
            .scrollController!
            .offset,
        greaterThan(0),
      );
      expect(tester.element(requestsIcon), same(preparedRequestsIcon));
      expect(tester.element(image), same(preparedImage));

      await tester.tap(find.byKey(const Key('app_drawer_close')));
      await tester.pumpAndSettle();
      expect(find.byType(AppDrawer), findsNothing);
      await tester.tap(find.byKey(const Key('dashboard_menu_button')));
      await tester.pump();
      expect(tester.element(image), same(preparedImage));
      expect(tester.element(requestsIcon), same(preparedRequestsIcon));
      expect(bundle.drawerLoads, preparedLoads);
      expect(tester.getTopLeft(icon).dy, initialHomeTop);
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(find.byType(AppDrawer), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'drawer searches services and closes before requesting navigation',
    (tester) async {
      String? selected;
      await render(tester, subject(onService: (value) => selected = value));
      await tap(tester, find.byKey(const Key('dashboard_menu_button')));
      final drawer = tester.widget<AppDrawer>(find.byType(AppDrawer));
      expect(drawer.items.map((item) => item.id), [
        'home',
        'modern',
        'cards',
        'cheques',
        'transfers',
        'loans',
        'deposits',
        'wallet',
        'identity',
        'requests',
      ]);
      expect(
        tester.getSize(find.byKey(const Key('app_drawer_panel'))).width,
        295,
      );
      final search = find.descendant(
        of: find.byType(AppSearchField),
        matching: find.byType(TextField),
      );
      await tester.enterText(search, 'صدور رسالت');
      await tester.pumpAndSettle();
      expect(
        find.byKey(const Key('app_drawer_sub_item_card-issue')),
        findsOneWidget,
      );
      expect(find.byKey(const Key('app_drawer_item_wallet')), findsNothing);
      await tap(
        tester,
        find.byKey(const Key('app_drawer_sub_item_card-issue')),
      );
      expect(selected, 'card-issue');
      expect(find.byType(AppDrawer), findsNothing);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      await tap(tester, find.byKey(const Key('dashboard_menu_button')));
      expect(tester.widget<AppDrawer>(find.byType(AppDrawer)).items.length, 10);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.byType(AppDrawer), findsNothing);
      expect(find.byType(DashboardBankServices), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'drawer dismissal preserves the active tab and Home returns to dashboard',
    (tester) async {
      await render(tester, subject());
      await tap(
        tester,
        find.descendant(
          of: find.byType(AppPrimaryNavigation),
          matching: find.text(S.current.dashboardCardsTab),
        ),
      );
      await tap(tester, find.byKey(const Key('dashboard_menu_button')));
      expect(
        tester.widget<AppDrawer>(find.byType(AppDrawer)).expandedItemId,
        isNull,
      );
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.text(S.current.cardsMyTitle), findsOneWidget);
      await tap(tester, find.byKey(const Key('dashboard_menu_button')));
      await tap(tester, find.byKey(const Key('app_drawer_close')));
      expect(find.text(S.current.cardsMyTitle), findsOneWidget);
      await tap(tester, find.byKey(const Key('dashboard_menu_button')));
      await tester.tapAt(const Offset(10, 400));
      await tester.pumpAndSettle();
      expect(find.byType(AppDrawer), findsNothing);
      expect(find.text(S.current.cardsMyTitle), findsOneWidget);
      await tap(tester, find.byKey(const Key('dashboard_menu_button')));
      await tap(tester, find.byKey(const Key('app_drawer_item_home')));
      expect(find.byType(DashboardBankServices), findsOneWidget);
      await tap(tester, find.byKey(const Key('dashboard_menu_button')));
      await tap(tester, find.byKey(const Key('app_drawer_item_requests')));
      expect(find.byType(AppDrawer), findsNothing);
      expect(find.byType(RequestReportsScreen), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('dashboard header long presses do not display tooltips', (
    tester,
  ) async {
    await render(tester, subject());
    for (final label in [
      S.current.profileLabel,
      S.current.notificationsLabel,
      S.current.servicesMenuLabel,
    ]) {
      final action = find.descendant(
        of: find.byType(AppTopBar),
        matching: find.byWidgetPredicate(
          (widget) => widget is AppButton && widget.tooltip == label,
        ),
      );
      final gesture = await tester.startGesture(tester.getCenter(action));
      await tester.pump(const Duration(seconds: 1));
      expect(find.text(label), findsNothing);
      await gesture.cancel();
      await tester.pump();
    }
    expect(find.byType(AppDrawer), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'new dashboard renders in RTL with wallet, Reso, services and navigation',
    (tester) async {
      await render(tester, subject());
      expect(find.byType(AppWalletCard), findsOneWidget);
      expect(find.text('به رِسو بسپار!'), findsOneWidget);
      expect(find.text('خدمات بانک رسالت'), findsOneWidget);
      expect(dashboardButton(S.current.dashboardConfirm), findsNothing);
      expect(
        tester.getSize(
          find
              .descendant(
                of: find.byType(DashboardResoBanner),
                matching: find.byWidgetPredicate(
                  (widget) => widget is SizedBox && widget.height != null,
                ),
              )
              .first,
        ),
        const Size(343, 194),
      );
      expect(
        tester.getSize(find.byKey(const Key('dashboard_header'))).height,
        64,
      );
      final assistant = tester.getCenter(
        find.byKey(const Key('app_service_grid_icon_assistant')),
      );
      final sms = tester.getCenter(
        find.byKey(const Key('app_service_grid_icon_deposit-sms')),
      );
      expect(assistant.dx, greaterThan(sms.dx));
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'empty favorites editing shows only Add and disables confirmation',
    (tester) async {
      await render(tester, subject());
      await tap(tester, dashboardButton(S.current.dashboardAddFavorites));
      expect(dashboardSemantic(S.current.dashboardAddService), findsOneWidget);
      expect(
        find.byWidgetPredicate(
          (widget) =>
              widget is AppServiceGridItemView &&
              widget.item.id.startsWith('favorite-'),
        ),
        findsNothing,
      );
      expect(
        tester
            .widget<AppButton>(dashboardButton(S.current.dashboardConfirm))
            .isActive,
        isFalse,
      );
      expect(
        tester.getCenter(dashboardSemantic(S.current.dashboardAddService)).dx,
        greaterThan(250),
      );
      await tap(tester, dashboardSemantic(S.current.dashboardAddService));
      await tester.enterText(
        find.descendant(
          of: find.byType(AppSearchField),
          matching: find.byType(TextField),
        ),
        'برآورد',
      );
      await tester.pumpAndSettle();
      await tap(
        tester,
        find.byWidgetPredicate(
          (widget) =>
              widget is DashboardServiceOption &&
              widget.service.id == 'loan-estimate',
        ),
      );
      expect(
        tester
            .widget<AppButton>(dashboardButton(S.current.dashboardConfirm))
            .isActive,
        isTrue,
      );
      await tap(tester, dashboardButton(S.current.dashboardCancel));
      await tap(tester, dashboardButton(S.current.dashboardAddFavorites));
      expect(
        tester
            .widget<AppButton>(dashboardButton(S.current.dashboardConfirm))
            .isActive,
        isFalse,
      );
    },
  );

  testWidgets(
    'adding, removing and cancelling shortcuts preserves committed favorites',
    (tester) async {
      List<String>? saved;
      await render(
        tester,
        subject(favorites: ['card-issue'], onChanged: (value) => saved = value),
      );
      await tap(
        tester,
        find.byWidgetPredicate(
          (widget) =>
              widget is AppButton &&
              (widget.label == S.current.dashboardEdit ||
                  widget.label == S.current.dashboardAddFavorites),
        ),
      );
      await tap(
        tester,
        dashboardSemantic(
          '${S.current.dashboardRemoveService} ${DashboardService.issue.label()}',
        ),
      );
      await tap(tester, dashboardSemantic(S.current.dashboardAddService));
      await tester.enterText(
        find.descendant(
          of: find.byType(AppSearchField),
          matching: find.byType(TextField),
        ),
        'برآورد',
      );
      await tester.pumpAndSettle();
      await tap(
        tester,
        find.byWidgetPredicate(
          (widget) =>
              widget is DashboardServiceOption &&
              widget.service.id == 'loan-estimate',
        ),
      );
      expect(
        find.byKey(const Key('app_service_grid_icon_favorite-loan-estimate')),
        findsOneWidget,
      );
      await tap(tester, dashboardButton(S.current.dashboardCancel));
      expect(
        find.byKey(const Key('app_service_grid_icon_favorite-card-issue')),
        findsOneWidget,
      );
      expect(
        find.byKey(const Key('app_service_grid_icon_favorite-loan-estimate')),
        findsNothing,
      );
      expect(saved, isNull);
    },
  );

  testWidgets(
    'confirm saves shortcuts and eight selections hide add and show the limit',
    (tester) async {
      List<String>? saved;
      await render(
        tester,
        subject(
          favorites: [
            'card-issue',
            'card-password',
            'card-block',
            'deposit-sms',
            'deposit-statement',
            'deposit-certificate',
            'deposit-representative',
          ],
          onChanged: (value) => saved = value,
        ),
      );
      await tap(
        tester,
        find.byWidgetPredicate(
          (widget) =>
              widget is AppButton &&
              (widget.label == S.current.dashboardEdit ||
                  widget.label == S.current.dashboardAddFavorites),
        ),
      );
      await tap(tester, dashboardSemantic(S.current.dashboardAddService));
      await tester.enterText(
        find.descendant(
          of: find.byType(AppSearchField),
          matching: find.byType(TextField),
        ),
        'برآورد',
      );
      await tester.pumpAndSettle();
      await tap(
        tester,
        find.byWidgetPredicate(
          (widget) =>
              widget is DashboardServiceOption &&
              widget.service.id == 'loan-estimate',
        ),
      );
      expect(dashboardSemantic(S.current.dashboardAddService), findsNothing);
      expect(find.text(S.current.dashboardFavoritesLimit), findsOneWidget);
      await tap(tester, dashboardButton(S.current.dashboardConfirm));
      expect(saved, [
        'card-issue',
        'card-password',
        'card-block',
        'deposit-sms',
        'deposit-statement',
        'deposit-certificate',
        'deposit-representative',
        'loan-estimate',
      ]);
      expect(dashboardButton(S.current.dashboardConfirm), findsNothing);
      expect(
        find.byKey(const Key('app_service_grid_icon_favorite-loan-estimate')),
        findsOneWidget,
      );
    },
  );

  testWidgets('reset requires confirmation and cancel retains the edit draft', (
    tester,
  ) async {
    List<String>? saved;
    await render(
      tester,
      subject(favorites: ['card-issue'], onChanged: (value) => saved = value),
    );
    await tap(
      tester,
      find.byWidgetPredicate(
        (widget) =>
            widget is AppButton &&
            (widget.label == S.current.dashboardEdit ||
                widget.label == S.current.dashboardAddFavorites),
      ),
    );
    await tap(tester, dashboardButton(S.current.dashboardResetTitle));
    expect(find.text('بازنشانی تنظیمات'), findsNWidgets(2));
    await tap(tester, dashboardResetButton(S.current.dashboardCancel));
    expect(
      dashboardSemantic(
        '${S.current.dashboardRemoveService} ${DashboardService.issue.label()}',
      ),
      findsOneWidget,
    );
    expect(saved, isNull);
    await tap(tester, dashboardButton(S.current.dashboardResetTitle));
    await tap(tester, dashboardResetButton(S.current.dashboardResetConfirm));
    expect(saved, isEmpty);
    expect(dashboardButton(S.current.dashboardConfirm), findsNothing);
    expect(
      find.byKey(const Key('app_service_grid_icon_favorite-card-issue')),
      findsNothing,
    );
  });

  testWidgets(
    'catalog search handles no results, clear and duplicate selection',
    (tester) async {
      await render(tester, subject(favorites: ['card-issue']));
      await tap(
        tester,
        find.byWidgetPredicate(
          (widget) =>
              widget is AppButton &&
              (widget.label == S.current.dashboardEdit ||
                  widget.label == S.current.dashboardAddFavorites),
        ),
      );
      await tap(tester, dashboardSemantic(S.current.dashboardAddService));
      final field = find.descendant(
        of: find.byType(AppSearchField),
        matching: find.byType(TextField),
      );
      await tester.enterText(field, 'xxxxxxxx');
      await tester.pumpAndSettle();
      expect(find.text('خدمتی پیدا نشد'), findsOneWidget);
      await tester.enterText(field, '');
      await tester.pumpAndSettle();
      await tap(
        tester,
        find.byWidgetPredicate(
          (widget) =>
              widget is DashboardServiceOption &&
              widget.service.id == 'card-issue',
        ),
      );
      expect(find.byType(DashboardServicesSheet), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('fixed services and the assistant prompt emit Home effects', (
    tester,
  ) async {
    String? service;
    String? prompt;
    await render(
      tester,
      subject(
        onService: (value) => service = value,
        onPrompt: (value) => prompt = value,
      ),
    );
    await tap(tester, find.byKey(Key('app_service_grid_icon_card-password')));
    expect(service, 'card-password');
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await tester.enterText(
      find.descendant(
        of: find.byType(AppTextField),
        matching: find.byType(TextField),
      ),
      '  سوال من  ',
    );
    // Render the Cubit-driven enabled state before tapping the send action.
    await tester.pump();
    final sendAction = find.ancestor(
      of: dashboardSemantic(S.current.dashboardSendPrompt),
      matching: find.byType(InkWell),
    );
    await tester.ensureVisible(sendAction);
    await tester.pumpAndSettle();
    expect(sendAction.hitTestable(), findsOneWidget);
    await tap(tester, sendAction.hitTestable());
    expect(prompt, 'سوال من');
  });

  testWidgets(
    'small screen and enlarged text keep editing and sheets scrollable',
    (tester) async {
      await render(
        tester,
        subject(
          textScale: 1.5,
          favorites: [
            'card-issue',
            'card-password',
            'card-block',
            'loan-estimate',
          ],
        ),
        size: const Size(320, 640),
      );
      await tap(
        tester,
        find.byWidgetPredicate(
          (widget) =>
              widget is AppButton &&
              (widget.label == S.current.dashboardEdit ||
                  widget.label == S.current.dashboardAddFavorites),
        ),
      );
      await tap(tester, dashboardButton(S.current.dashboardConfirm));
      await tap(tester, find.byKey(Key('dashboard_menu_button')));
      expect(find.byType(AppDrawer), findsOneWidget);
      await tap(tester, find.byKey(Key('app_drawer_close')));
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'view all restores the full catalogue and opens an already favorite service',
    (tester) async {
      await render(tester, subject(favorites: ['requests-list']));
      await tap(tester, dashboardButton(S.current.dashboardViewAll));
      expect(find.byType(DashboardAllServicesScreen), findsOneWidget);
      expect(find.byType(DashboardServicesSheet), findsNothing);
      final requestOption = find.byKey(
        const Key('app_service_grid_icon_all-requests-list'),
      );
      await tap(tester, requestOption);
      expect(find.byType(RequestReportsScreen), findsOneWidget);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.byType(DashboardAllServicesScreen), findsOneWidget);
      expect(find.byType(DashboardServicesSheet), findsNothing);
    },
  );
  testWidgets(
    'service groups collapse and Arabic search variants match Persian labels',
    (tester) async {
      await render(tester, subject());
      await tap(
        tester,
        find.byWidgetPredicate(
          (widget) =>
              widget is AppButton &&
              widget.label == S.current.dashboardAddFavorites,
        ),
      );
      await tap(tester, dashboardSemantic(S.current.dashboardAddService));
      await tap(
        tester,
        find.byWidgetPredicate(
          (widget) =>
              widget is DashboardCategoryHeading &&
              widget.category == DashboardCategory.cards,
        ),
      );
      expect(
        find.byWidgetPredicate(
          (widget) =>
              widget is DashboardServiceOption &&
              widget.service.id == 'card-issue',
        ),
        findsNothing,
      );
      await tap(
        tester,
        find.byWidgetPredicate(
          (widget) =>
              widget is DashboardCategoryHeading &&
              widget.category == DashboardCategory.cards,
        ),
      );
      expect(
        find.byWidgetPredicate(
          (widget) =>
              widget is DashboardServiceOption &&
              widget.service.id == 'card-issue',
        ),
        findsOneWidget,
      );
      await tester.enterText(
        find.descendant(
          of: find.byType(AppSearchField),
          matching: find.byType(TextField),
        ),
        'تغيير',
      );
      await tester.pumpAndSettle();
      expect(
        find.byWidgetPredicate(
          (widget) =>
              widget is DashboardServiceOption &&
              widget.service.id == 'card-deposit',
        ),
        findsOneWidget,
      );
      expect(
        find.byWidgetPredicate(
          (widget) =>
              widget is DashboardServiceOption &&
              widget.service.id == 'wallet-deposit',
        ),
        findsOneWidget,
      );
      expect(
        find.byWidgetPredicate(
          (widget) =>
              widget is DashboardServiceOption &&
              widget.service.id == 'identity-phone',
        ),
        findsOneWidget,
      );
      expect(
        find.byWidgetPredicate(
          (widget) =>
              widget is DashboardServiceOption &&
              widget.service.id == 'identity-change',
        ),
        findsOneWidget,
      );
      final clear = find.byType(AppSearchField);
      final clearButton = find.descendant(
        of: clear,
        matching: find.byType(IconButton),
      );
      await tester.tap(clearButton);
      await tester.pumpAndSettle();
      expect(
        find.byWidgetPredicate(
          (widget) =>
              widget is DashboardCategoryHeading &&
              widget.category == DashboardCategory.modern,
        ),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'catalogue search and collapse do not replace the favorite picker',
    (tester) async {
      await render(tester, subject(favorites: ['card-issue']));
      await tap(tester, dashboardButton(S.current.dashboardViewAll));
      final search = find.descendant(
        of: find.byType(AppSearchField),
        matching: find.byType(TextField),
      );
      await tester.enterText(search, 'خدمات رمز');
      await tester.pumpAndSettle();
      expect(
        find.byKey(const Key('app_service_grid_icon_all-card-password')),
        findsOneWidget,
      );
      expect(
        find.byWidgetPredicate(
          (widget) =>
              widget is DashboardCategoryHeading &&
              widget.category == DashboardCategory.modern,
        ),
        findsNothing,
      );
      await tester.enterText(search, '');
      await tester.pumpAndSettle();
      final cardsHeading = find.byWidgetPredicate(
        (widget) =>
            widget is DashboardCategoryHeading &&
            widget.category == DashboardCategory.cards,
      );
      await tap(tester, cardsHeading);
      expect(
        find.byKey(const Key('app_service_grid_icon_all-card-issue')),
        findsNothing,
      );
      await tap(tester, cardsHeading);
      expect(
        find.byKey(const Key('app_service_grid_icon_all-card-issue')),
        findsOneWidget,
      );
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      await tap(tester, dashboardButton(S.current.dashboardEdit));
      await tap(tester, dashboardSemantic(S.current.dashboardAddService));
      expect(find.byType(DashboardServicesSheet), findsOneWidget);
      final favorite = tester.widget<DashboardServiceOption>(
        find.byWidgetPredicate(
          (widget) =>
              widget is DashboardServiceOption &&
              widget.service == DashboardService.issue,
        ),
      );
      expect(favorite.enabled, isFalse);
    },
  );

  testWidgets('every services-sheet header closes and reopens its own items', (
    tester,
  ) async {
    await render(tester, subject());
    await tap(tester, dashboardButton(S.current.dashboardAddFavorites));
    await tap(tester, dashboardSemantic(S.current.dashboardAddService));
    for (final category in DashboardCategory.values) {
      final heading = find.byWidgetPredicate(
        (widget) =>
            widget is DashboardCategoryHeading && widget.category == category,
      );
      expect(tester.widget<DashboardCategoryHeading>(heading).active, isTrue);
      await tap(tester, heading);
      expect(
        tester.widget<DashboardCategoryHeading>(heading).collapsed,
        isTrue,
      );
      final firstOption = find.byWidgetPredicate(
        (widget) =>
            widget is DashboardServiceOption &&
            widget.service == category.services.first,
      );
      expect(firstOption, findsNothing);
      await tap(tester, heading);
      expect(
        tester.widget<DashboardCategoryHeading>(heading).collapsed,
        isFalse,
      );
      expect(firstOption, findsOneWidget);
    }
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'collapsed categories have equal gaps including cheque and transfers',
    (tester) async {
      await render(tester, subject());
      await tap(tester, dashboardButton(S.current.dashboardAddFavorites));
      await tap(tester, dashboardSemantic(S.current.dashboardAddService));
      for (final category in DashboardCategory.values) {
        await tap(
          tester,
          find.byWidgetPredicate(
            (widget) =>
                widget is DashboardCategoryHeading &&
                widget.category == category,
          ),
        );
      }
      Rect? previous;
      for (final category in DashboardCategory.values) {
        final rect = tester.getRect(
          find.byWidgetPredicate(
            (widget) =>
                widget is DashboardCategoryHeading &&
                widget.category == category,
          ),
        );
        if (previous != null) {
          expect(
            rect.top - previous.bottom,
            closeTo(20, .01),
            reason: category.name,
          );
        }
        previous = rect;
      }
      expect(tester.takeException(), isNull);
    },
  );

  for (final config in [
    (width: 375.0, scale: 1.0, inset: 0.0),
    (width: 320.0, scale: 1.15, inset: 34.0),
  ]) {
    testWidgets(
      'all primary tabs end 16px above a stable navigation at ${config.width}/${config.scale}/${config.inset}',
      (tester) async {
        tester.view.padding = FakeViewPadding(bottom: config.inset);
        tester.view.viewPadding = FakeViewPadding(bottom: config.inset);
        addTearDown(tester.view.resetPadding);
        addTearDown(tester.view.resetViewPadding);
        await render(
          tester,
          subject(textScale: config.scale, favorites: ['card-issue']),
          size: Size(config.width, 640),
        );
        Rect? navigationRect;
        Size? selectedSize;
        for (final tab in AppPrimaryTab.values) {
          final navigation = find.byType(AppPrimaryNavigation);
          final button = find
              .descendant(of: navigation, matching: find.byType(InkWell))
              .at(tab.index);
          await tester.tap(button);
          await tester.pumpAndSettle();
          final scroll = tester
              .stateList<ScrollableState>(
                find.descendant(
                  of: find.byType(SingleChildScrollView),
                  matching: find.byType(Scrollable),
                ),
              )
              .where((state) => state.position.axis == Axis.vertical)
              .single;
          expect(
            scroll.position.maxScrollExtent,
            greaterThan(0),
            reason: tab.name,
          );
          scroll.position.jumpTo(scroll.position.maxScrollExtent);
          await tester.pumpAndSettle();
          final last = tab == AppPrimaryTab.dashboard
              ? find.byType(DashboardBankServices)
              : find.byType(AppServiceGridCard).last;
          final currentRect = tester.getRect(navigation);
          expect(
            currentRect.top - tester.getRect(last).bottom,
            closeTo(16, .01),
            reason: tab.name,
          );
          navigationRect ??= currentRect;
          expect(currentRect, navigationRect, reason: tab.name);
          final currentSize = tester.getSize(button);
          selectedSize ??= currentSize;
          expect(currentSize, selectedSize, reason: tab.name);
        }
        expect(tester.takeException(), isNull);
      },
    );
  }

  testWidgets('drawer opens by dragging left from the right edge', (
    tester,
  ) async {
    await render(tester, subject(), size: const Size(375, 800));
    expect(find.byType(AppDrawer), findsNothing);

    // A tiny drag below the threshold leaves the drawer closed.
    await tester.dragFrom(const Offset(368, 350), const Offset(-8, 0));
    await tester.pumpAndSettle();
    expect(find.byType(AppDrawer), findsNothing);

    // Dragging left from the right edge opens the drawer.
    await tester.dragFrom(const Offset(368, 350), const Offset(-60, 0));
    await tester.pumpAndSettle();
    expect(find.byType(AppDrawer), findsOneWidget);
    expect(
      tester.getTopRight(find.byKey(const Key('app_drawer_panel'))).dx,
      375,
    );

    await tester.tap(find.byKey(const Key('app_drawer_close')));
    await tester.pumpAndSettle();
    expect(find.byType(AppDrawer), findsNothing);

    // A fast leftward fling from the right edge also opens the drawer.
    await tester.flingFrom(const Offset(368, 350), const Offset(-40, 0), 800);
    await tester.pumpAndSettle();
    expect(find.byType(AppDrawer), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'right-edge drag opens drawer on cards tab without blocking carousel swipes',
    (tester) async {
      await render(tester, subject(), size: const Size(375, 800));
      await tap(
        tester,
        find.descendant(
          of: find.byType(AppPrimaryNavigation),
          matching: find.text(S.current.dashboardCardsTab),
        ),
      );
      expect(find.byType(AppDrawer), findsNothing);

      await tester.dragFrom(const Offset(368, 220), const Offset(-200, 0));
      await tester.pumpAndSettle();
      expect(find.byType(AppDrawer), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}

class DrawerCountingAssetBundle extends CachingAssetBundle {
  final drawerLoads = <String, int>{};

  @override
  Future<ByteData> load(String key) {
    if (key.contains('/drawer_') ||
        key.endsWith('icon_wallet_20_gray600.svg')) {
      drawerLoads.update(key, (count) => count + 1, ifAbsent: () => 1);
    }
    return rootBundle.load(key);
  }
}
