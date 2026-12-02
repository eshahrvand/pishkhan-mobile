import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pishkhan_mobile/core/di/injection_container.dart';
import 'package:pishkhan_mobile/core/router/app_router.dart';
import 'package:pishkhan_mobile/core/router/app_routes.dart';
import 'package:pishkhan_mobile/core/router/router_session.dart';
import 'package:pishkhan_mobile/core/security/access_token_store.dart';
import 'package:pishkhan_mobile/core/security/customer_session_store.dart';
import 'package:pishkhan_mobile/features/auth/presentation/login/screens/auth_screen.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import '../../support/auth_test_dependencies.dart';

void main() {
  setUp(configureAuthTestDependencies);
  tearDown(() => getIt.reset());
  testWidgets(
    'expiry redirects a protected page and its open modal to login without stale return data',
    (tester) async {
      var time = DateTime.utc(2026, 12, 2, 10);
      final tokens = AccessTokenStore(now: () => time);
      await getIt.unregister<AccessTokenStore>();
      getIt.registerSingleton(tokens);
      final session = RouterSession.managed();
      addTearDown(session.dispose);
      await tokens.replace(
        'final-token',
        customer: SessionCustomer(
          firstName: 'Sample',
          lastName: 'Customer',
          nationalCode: '0081234562',
          mobile: '09120000000',
        ),
      );
      await session.signIn();
      final router = createAppRouter(
        session: session,
        initialLocation: AppRoutes.home,
        homeBuilder: (context) => Scaffold(
          body: TextButton(
            onPressed: () => showModalBottomSheet<void>(
              context: context,
              builder: (_) => const Text('private-sheet'),
            ),
            child: const Text('open-private-sheet'),
          ),
        ),
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(
        MaterialApp.router(
          routerConfig: router,
          theme: AppTheme.light(),
          locale: const Locale('fa'),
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
      await tester.tap(find.text('open-private-sheet'));
      await tester.pumpAndSettle();
      time = time.add(const Duration(minutes: 29, seconds: 59));
      await tester.pump(const Duration(minutes: 29, seconds: 59));
      expect(session.isAuthenticated, isTrue);
      expect(find.text('private-sheet'), findsOneWidget);
      time = time.add(const Duration(seconds: 1));
      await tester.pump(const Duration(seconds: 2));
      await tester.pumpAndSettle();
      expect(session.isAuthenticated, isFalse);
      expect(tokens.customerSessionStore.customer, isNull);
      expect(find.byType(AuthScreen), findsOneWidget);
      expect(find.text('private-sheet'), findsNothing);
      expect(session.pendingExtra, isNull);
      expect(router.routeInformationProvider.value.uri.path, AppRoutes.login);
      expect(router.routeInformationProvider.value.uri.query, isEmpty);
    },
  );

  test(
    'resume check expires an overdue session without waiting for the timer',
    () async {
      var time = DateTime.utc(2026, 12, 2, 10);
      final tokens = AccessTokenStore(now: () => time);
      await getIt.unregister<AccessTokenStore>();
      getIt.registerSingleton(tokens);
      final session = RouterSession.managed();
      addTearDown(session.dispose);
      await tokens.replace('final-token');
      await session.signIn();
      time = time.add(const Duration(minutes: 31));
      await session.checkExpiration();
      expect(session.isAuthenticated, isFalse);
      expect(tokens.accessToken, isNull);
    },
  );
}
