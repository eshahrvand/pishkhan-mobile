import 'dart:async';

import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pishkhan_mobile/core/di/injection_container.dart';
import 'package:pishkhan_mobile/core/result/failure.dart';
import 'package:pishkhan_mobile/core/result/result.dart';
import 'package:pishkhan_mobile/core/router/app_router.dart';
import 'package:pishkhan_mobile/core/router/app_routes.dart';
import 'package:pishkhan_mobile/core/router/router_session.dart';
import 'package:pishkhan_mobile/core/security/access_token_store.dart';
import 'package:pishkhan_mobile/core/security/customer_session_store.dart';
import 'package:pishkhan_mobile/features/auth/domain/entities/session_account.dart';
import 'package:pishkhan_mobile/features/auth/domain/repositories/auth_repository.dart';
import 'package:pishkhan_mobile/features/auth/domain/repositories/session_repository.dart';
import 'package:pishkhan_mobile/features/auth/presentation/login/screens/auth_screen.dart';
import 'package:pishkhan_mobile/features/auth/presentation/session/widgets/logout_confirmation_sheet.dart';
import 'package:pishkhan_mobile/shared/widgets/app_drawer_navigation.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import '../support/auth_test_dependencies.dart';
import '../deposits/certificate_test_support.dart' show loadCertificateFonts;

class SessionProbe implements SessionRepository {
  SessionProbe(this.tokens);
  final AccessTokenStore tokens;
  int calls = 0;
  Completer<void>? hold;
  bool fail = false;
  @override
  Future<Result<SessionAccount>> fetchAccount() async => const Success(
    SessionAccount(
      name: 'کاربر نمونه',
      mobile: '09120000000',
      version: '1.2.3+4',
    ),
  );
  @override
  Future<Result<void>> signOut() async {
    calls++;
    await hold?.future;
    if (fail) return const Err(DataFailure('session.logout_failed'));
    await tokens.clear();
    return const Success(null);
  }
}

void main() {
  setUp(configureAuthTestDependencies);
  tearDown(() => getIt.reset());
  setUpAll(loadCertificateFonts);
  Future<SessionProbe> mount(WidgetTester tester) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    tester.binding.platformDispatcher.accessibilityFeaturesTestValue =
        FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(
      tester.binding.platformDispatcher.clearAccessibilityFeaturesTestValue,
    );
    final tokens = AccessTokenStore();
    await getIt.unregister<AccessTokenStore>();
    getIt.registerSingleton(tokens);
    await getIt.unregister<AuthRepository>();
    getIt.registerSingleton<AuthRepository>(FakeAuthRepository(tokens: tokens));
    final probe = SessionProbe(tokens);
    await getIt.unregister<SessionRepository>();
    getIt.registerSingleton<SessionRepository>(probe);
    await tokens.replace(
      'final-token',
      customer: SessionCustomer(
        firstName: 'Sample',
        lastName: 'Customer',
        nationalCode: '0081234562',
        mobile: '09120000000',
      ),
    );
    final session = RouterSession.managed();
    addTearDown(session.dispose);
    await session.signIn();
    final router = createAppRouter(
      session: session,
      initialLocation: AppRoutes.home,
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      MaterialApp.router(
        routerConfig: router,
        theme: AppTheme.light(),
        locale: const Locale('fa'),
        builder: (context, child) =>
            Directionality(textDirection: TextDirection.rtl, child: child!),
        localizationsDelegates: const [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: S.delegate.supportedLocales,
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('dashboard_menu_button')));
    await tester.pumpAndSettle();
    return probe;
  }

  Finder logout() => find.byWidgetPredicate(
    (widget) => widget is AppButton && widget.tooltip == S.current.logoutLabel,
  );
  Finder confirm() => find.byWidgetPredicate(
    (widget) =>
        widget is AppButton && widget.label == S.current.logoutConfirmLabel,
  );
  Finder cancel() => find.byWidgetPredicate(
    (widget) => widget is AppButton && widget.label == S.current.backLabel,
  );

  testWidgets(
    'account and logout stay pinned while navigation scrolls; Cancel and dismissal keep the session',
    (tester) async {
      final probe = await mount(tester);
      expect(find.text('کاربر نمونه'), findsOneWidget);
      expect(find.text('09120000000'), findsOneWidget);
      expect(find.text(S.current.appVersion('1.2.3+4')), findsNothing);
      expect(
        tester.getTopLeft(find.text('09120000000')).dy,
        greaterThan(tester.getTopLeft(find.text('کاربر نمونه')).dy),
      );
      final position = tester.getCenter(logout());
      await tester.drag(
        find.byType(AppDrawerNavigation),
        const Offset(0, -450),
      );
      await tester.pumpAndSettle();
      expect(tester.getCenter(logout()), position);
      await tester.tap(logout());
      await tester.pumpAndSettle();
      expect(find.byType(LogoutConfirmationSheet), findsOneWidget);
      await tester.tap(find.text(S.current.backLabel).last);
      await tester.pumpAndSettle();
      expect(probe.calls, 0);
      await tester.tap(logout());
      await tester.pumpAndSettle();
      await tester.tapAt(const Offset(8, 80));
      await tester.pumpAndSettle();
      expect(find.byType(LogoutConfirmationSheet), findsNothing);
      expect(probe.tokens.accessToken, 'final-token');
      expect(probe.calls, 0);
      await probe.tokens.clear();
    },
  );
  testWidgets(
    'confirmation blocks duplicate taps and Back while pending, then clears the session and opens login',
    (tester) async {
      final probe = await mount(tester);
      probe.hold = Completer<void>();
      await tester.tap(logout());
      await tester.pumpAndSettle();
      await tester.tap(confirm());
      await tester.pump();
      expect(tester.widget<AppButton>(confirm()).isLoading, isTrue);
      await tester.tap(confirm());
      await tester.binding.handlePopRoute();
      await tester.pump();
      expect(probe.calls, 1);
      expect(find.byType(LogoutConfirmationSheet), findsOneWidget);
      probe.hold!.complete();
      await tester.pumpAndSettle();
      expect(probe.tokens.accessToken, isNull);
      expect(probe.tokens.customerSessionStore.customer, isNull);
      expect(find.byType(AuthScreen), findsOneWidget);
      expect(find.byType(LogoutConfirmationSheet), findsNothing);
    },
  );
  testWidgets(
    'failed logout keeps the confirmation retryable and does not claim success',
    (tester) async {
      final probe = await mount(tester);
      probe.fail = true;
      await tester.tap(logout());
      await tester.pumpAndSettle();
      await tester.tap(confirm());
      await tester.pumpAndSettle();
      expect(probe.tokens.accessToken, 'final-token');
      expect(find.byType(LogoutConfirmationSheet), findsOneWidget);
      expect(tester.widget<AppButton>(confirm()).isLoading, isFalse);
      probe.fail = false;
      await tester.tap(confirm());
      await tester.pumpAndSettle();
      expect(probe.calls, 2);
      expect(find.byType(AuthScreen), findsOneWidget);
    },
  );
  testWidgets(
    'logout sheet buttons have equal dimensions, AppButtonSize.lg typography and do not truncate',
    (tester) async {
      final probe = await mount(tester);
      tester.view.physicalSize = const Size(360, 800);
      tester.binding.platformDispatcher.textScaleFactorTestValue = 1.15;
      addTearDown(
        tester.binding.platformDispatcher.clearTextScaleFactorTestValue,
      );
      await tester.pumpAndSettle();

      await tester.tap(logout());
      await tester.pumpAndSettle();

      final sheet = find.byType(LogoutConfirmationSheet);
      final confirmTextFinder = find.descendant(
        of: sheet,
        matching: find.text(S.current.logoutConfirmLabel),
      );
      final cancelTextFinder = find.descendant(
        of: sheet,
        matching: find.text(S.current.backLabel),
      );
      expect(S.current.logoutConfirmLabel, 'خروج');
      expect(tester.getSize(confirm()), tester.getSize(cancel()));
      final confirmText = tester.widget<Text>(confirmTextFinder);
      final cancelText = tester.widget<Text>(cancelTextFinder);
      expect(confirmText.style?.fontSize, 14);
      expect(confirmText.style?.fontWeight, FontWeight.w600);
      expect(cancelText.style?.fontSize, 14);
      expect(cancelText.style?.fontWeight, FontWeight.w600);

      final confirmParagraph = tester.renderObject<RenderParagraph>(
        confirmTextFinder,
      );
      final cancelParagraph = tester.renderObject<RenderParagraph>(
        cancelTextFinder,
      );
      expect(confirmParagraph.didExceedMaxLines, isFalse);
      expect(cancelParagraph.didExceedMaxLines, isFalse);

      await probe.tokens.clear();
    },
  );
}
