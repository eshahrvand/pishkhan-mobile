import 'package:pishkhan_mobile/features/loans/presentation/guarantee_documents/screens/guarantee_documents_screen.dart';
import 'package:pishkhan_mobile/features/loans/presentation/correction/screens/loan_correction_screen.dart';
import 'package:pishkhan_mobile/features/loans/presentation/deferral/screens/loan_deferral_screen.dart';
import 'package:pishkhan_mobile/features/loans/presentation/request/screens/loan_request_screen.dart';

import '../../support/auth_test_dependencies.dart';

import 'package:pishkhan_mobile/features/dashboard/presentation/home/widgets/dashboard_home_panel.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../../support/auth_ui_finders.dart';

import 'package:pishkhan_mobile/core/di/injection_container.dart';

import 'package:pishkhan_mobile/core/router/app_routes.dart';
import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:pishkhan_mobile/core/router/app_router.dart';
import 'package:pishkhan_mobile/core/router/router_session.dart';
import 'package:pishkhan_mobile/features/auth/presentation/login/screens/auth_screen.dart';
import 'package:pishkhan_mobile/features/auth/presentation/login/cubit/auth_cubit.dart';
import 'package:pishkhan_mobile/features/cards/presentation/virtual_card_request/screens/virtual_card_request_screen.dart';
import 'package:pishkhan_mobile/features/launch/presentation/shared/widgets/route_unavailable_screen.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/features/launch/presentation/splash/screens/splash_screen.dart';
import 'package:pishkhan_mobile/features/dashboard/presentation/home/screens/dashboard_screen.dart';
import 'package:pishkhan_mobile/features/dashboard/presentation/home/cubit/home_cubit.dart';
import 'package:pishkhan_mobile/features/dashboard/presentation/shared/dashboard_tab.dart';

Widget app(GoRouter router) => MaterialApp.router(
  routerConfig: router,
  builder: (context, child) => MediaQuery(
    data: MediaQuery.of(context).copyWith(disableAnimations: true),
    child: child!,
  ),
  theme: AppTheme.light(),
  locale: const Locale('fa'),
  supportedLocales: S.delegate.supportedLocales,
  localizationsDelegates: const [
    S.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ],
);

void main() {
  setUp(configureAuthTestDependencies);
  tearDown(() => getIt.reset());
  setUpAll(() async {
    final loader = FontLoader(AppTypography.defaultFontFamily);
    loader.addFont(
      rootBundle.load(
        'packages/avp_ui/assets/fonts/IRANYekanXFaNum-Regular.ttf',
      ),
    );
    await loader.load();
  });
  test('all implemented paths are unique and module-prefixed', () {
    final session = RouterSession();
    final router = createAppRouter(session: session);
    addTearDown(() {
      router.dispose();
      session.dispose();
    });
    final routes = router.configuration.routes.cast<GoRoute>();
    final paths = routes.map((r) => r.path).toList();
    const modulePaths = {
      '/wallet/': [
        AppRoutes.walletOverview,
        AppRoutes.walletCharge,
        AppRoutes.walletWithdraw,
        AppRoutes.walletTransfer,
        AppRoutes.walletLinkedDeposit,
        AppRoutes.walletTransactions,
      ],
      '/modern-banking/': [
        AppRoutes.mobileBank,
        AppRoutes.mobileBankPasswordRecovery,
        AppRoutes.mobileBankPasswordGuide,
        AppRoutes.mobileBankTransferLimits,
        AppRoutes.mobileBankDeactivation,
      ],
      '/loans/': [
        AppRoutes.continuousSupport,
        AppRoutes.continuousSupportReports,
        AppRoutes.installmentDebit,
        AppRoutes.supportReports,
        AppRoutes.supporter,
        AppRoutes.depositCredit,
        AppRoutes.loanRequest,
        AppRoutes.loanEstimate,
        AppRoutes.loanDeferral,
        AppRoutes.loanCorrection,
        AppRoutes.guaranteeDocuments,
      ],
      '/launch/': [AppRoutes.splash],
      '/dashboard/': [AppRoutes.home, AppRoutes.allServices],
      '/transfers/': [AppRoutes.onSiteTransfer],
      '/requests/': [AppRoutes.requestReports],
      '/auth/': [AppRoutes.login],
      '/cards/': [
        AppRoutes.blockCard,
        AppRoutes.unblockCard,
        AppRoutes.cardPasswords,
        AppRoutes.cardList,
        AppRoutes.cardIssuance,
        AppRoutes.virtualCardRequest,
        AppRoutes.changeCardDeposit,
        AppRoutes.expiredGiftBalance,
      ],
      '/profile/': [
        AppRoutes.messages,
        AppRoutes.messageDetail,
        AppRoutes.changePhone,
        AppRoutes.addresses,
        AppRoutes.jobInformation,
      ],
      '/cheque/': [
        AppRoutes.chequeClearance,
        AppRoutes.chequeBook,
        AppRoutes.chequeCancellation,
      ],
      '/deposits/': [
        AppRoutes.depositList,
        AppRoutes.averageBalance,
        AppRoutes.financialCertificate,
        AppRoutes.introduceAgent,
        AppRoutes.agentSettings,
        AppRoutes.closeSurplusDeposits,
        AppRoutes.depositMandate,
        AppRoutes.blockDeposit,
        AppRoutes.unblockDeposit,
      ],
    };
    final declaredPaths = modulePaths.values.expand((paths) => paths).toList();
    expect(paths, unorderedEquals(declaredPaths));
    expect(paths.toSet().length, paths.length);
    expect(declaredPaths.toSet().length, declaredPaths.length);
    for (final module in modulePaths.entries) {
      for (final path in module.value) {
        expect(path.startsWith(module.key), isTrue, reason: path);
      }
    }
  });
  test(
    'return destination accepts implemented local routes and rejects tampering',
    () {
      for (final value in [
        AppRoutes.loanRequest,
        AppRoutes.walletOverview,
        AppRoutes.walletCharge,
        AppRoutes.walletWithdraw,
        AppRoutes.walletTransfer,
        AppRoutes.walletLinkedDeposit,
        AppRoutes.walletTransactions,
        AppRoutes.mobileBank,
        AppRoutes.mobileBankPasswordRecovery,
        AppRoutes.mobileBankPasswordGuide,
        AppRoutes.mobileBankTransferLimits,
        AppRoutes.mobileBankDeactivation,
        AppRoutes.virtualCardRequest,
        AppRoutes.cardPasswords,
        AppRoutes.blockCard,
        AppRoutes.unblockCard,
        AppRoutes.changeCardDeposit,
        AppRoutes.expiredGiftBalance,
        AppRoutes.depositList,
        '/cards/list?category=virtual',
        AppRoutes.depositMandate,
        AppRoutes.blockDeposit,
        AppRoutes.unblockDeposit,
        AppRoutes.chequeClearance,
        AppRoutes.chequeBook,
        AppRoutes.chequeCancellation,
        AppRoutes.closeSurplusDeposits,
        AppRoutes.agentSettings,
        AppRoutes.introduceAgent,
        '/profile/messages/security-id',
        AppRoutes.allServices,
        AppRoutes.changePhone,
        AppRoutes.addresses,
        AppRoutes.jobInformation,
      ]) {
        expect(validatedReturnLocation(value), value);
      }
      for (final value in [
        null,
        '',
        'https://evil.example/cards/list',
        '//evil.example/cards/list',
        AppRoutes.login,
        '/unknown',
        '/cards/list?category=virtual&category=gift',
        '/cards/list?category=unsupported',
        '/dashboard/home?token=secret',
        '/cards/list#bad',
      ]) {
        expect(validatedReturnLocation(value), AppRoutes.home, reason: value);
      }
    },
  );
  for (final authenticated in [false, true]) {
    testWidgets(
      authenticated
          ? 'authenticated start reaches dashboard home after splash'
          : 'unauthenticated start reaches login after splash',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1;
        final session = RouterSession(authenticated);
        final router = createAppRouter(
          session: session,
          homeBuilder: (_) => const DashboardScreen(),
        );
        addTearDown(() {
          router.dispose();
          session.dispose();
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });
        await tester.pumpWidget(app(router));
        expect(find.byType(SplashScreen), findsOneWidget);
        await tester.pumpAndSettle();
        expect(find.byType(SplashScreen), findsNothing);
        expect(
          router.routeInformationProvider.value.uri.path,
          authenticated ? AppRoutes.home : AppRoutes.login,
        );
        expect(
          find.byType(authenticated ? DashboardScreen : AuthScreen),
          findsOneWidget,
        );
        expect(session.isAuthenticated, authenticated);
        if (!authenticated) {
          expect(
            router.routeInformationProvider.value.uri.queryParameters['from'],
            AppRoutes.home,
          );
        }
        await tester.pumpWidget(const SizedBox.shrink());
      },
    );
  }
  for (final (destination, screenType) in [
    (AppRoutes.virtualCardRequest, VirtualCardRequestScreen),
    (AppRoutes.loanRequest, LoanRequestScreen),
    (AppRoutes.loanEstimate, LoanRequestScreen),
    (AppRoutes.loanDeferral, LoanDeferralScreen),
    (AppRoutes.loanCorrection, LoanCorrectionScreen),
    (AppRoutes.guaranteeDocuments, GuaranteeDocumentsScreen),
  ]) {
    testWidgets(
      '$destination survives login; logout closes the protected flow',
      (tester) async {
        final session = RouterSession();
        final router = createAppRouter(
          session: session,
          initialLocation: destination,
          homeBuilder: (_) => const Scaffold(body: Text('Home')),
        );
        addTearDown(() {
          router.dispose();
          session.dispose();
        });
        await tester.pumpWidget(app(router));
        await tester.pumpAndSettle();
        router.go(
          destination,
          extra: destination == AppRoutes.virtualCardRequest
              ? const CardRouteArguments(initialDepositNumber: '10.123.1')
              : null,
        );
        await tester.pumpAndSettle();
        expect(router.routeInformationProvider.value.uri.path, AppRoutes.login);
        expect(
          router.routeInformationProvider.value.uri.queryParameters['from'],
          destination,
        );
        final cubit = tester
            .element(find.byType(BlocBuilder<AuthCubit, AuthState>).first)
            .read<AuthCubit>();
        cubit.updateNationalId('0081234562');
        cubit.updatePhoneNumber('09121234567');
        cubit.updateCaptcha('123456');
        await cubit.submitOtpRequest();
        cubit.updateOtp('123456');
        await tester.pumpAndSettle();
        await tester.tap(authControl(tester, 'submit_otp_button'));
        await tester.pumpAndSettle();
        expect(session.isAuthenticated, isTrue);
        expect(router.routeInformationProvider.value.uri.path, destination);
        expect(find.byType(screenType), findsOneWidget);
        if (destination == AppRoutes.virtualCardRequest) {
          expect(
            tester
                .widget<VirtualCardRequestScreen>(find.byType(screenType))
                .initialDepositNumber,
            '10.123.1',
          );
        }
        expect(router.canPop(), isFalse);
        session.signOut();
        await tester.pumpAndSettle();
        expect(find.byType(AuthScreen), findsOneWidget);
        expect(find.byType(screenType), findsNothing);
        await tester.pumpWidget(const SizedBox.shrink());
      },
    );
  }
  testWidgets('unsupported URL has a recoverable screen', (tester) async {
    final session = RouterSession(true);
    final router = createAppRouter(
      session: session,
      initialLocation: '/missing',
      homeBuilder: (_) => const Scaffold(body: Text('Home')),
    );
    addTearDown(() {
      router.dispose();
      session.dispose();
    });
    await tester.pumpWidget(app(router));
    await tester.pumpAndSettle();
    expect(find.byType(RouteUnavailableScreen), findsOneWidget);
    await tester.tap(find.byType(AppButton));
    await tester.pumpAndSettle();
    expect(find.text('Home'), findsOneWidget);
    expect(router.canPop(), isFalse);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets(
    'Home route disposes its Provider-owned Cubit and creates fresh state on reentry',
    (tester) async {
      final session = RouterSession(true);
      final router = createAppRouter(
        session: session,
        initialLocation: AppRoutes.home,
      );
      addTearDown(() {
        router.dispose();
        session.dispose();
      });
      await tester.pumpWidget(app(router));
      await tester.pumpAndSettle();
      final first = tester
          .element(find.byType(DashboardHomePanel))
          .read<HomeCubit>();
      first.selectTab(AppPrimaryTab.cards);
      await tester.pumpAndSettle();
      session.signOut();
      await tester.pumpAndSettle();
      expect(first.isClosed, isTrue);
      session.signIn();
      router.go(AppRoutes.home);
      await tester.pumpAndSettle();
      final second = tester
          .element(find.byType(DashboardHomePanel))
          .read<HomeCubit>();
      expect(identical(first, second), isFalse);
      expect(second.state.selectedTab, AppPrimaryTab.dashboard);
      await tester.pumpWidget(const SizedBox.shrink());
      expect(second.isClosed, isTrue);
    },
  );
}
