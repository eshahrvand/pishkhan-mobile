import 'package:pishkhan_mobile/features/loans/presentation/continuous_support/screens/continuous_support_screen.dart';
import 'package:pishkhan_mobile/features/loans/presentation/continuous_support_reports/screens/continuous_support_reports_screen.dart';
import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:pishkhan_mobile/core/di/injection_container.dart';
import 'package:pishkhan_mobile/core/router/app_routes.dart';
import 'package:pishkhan_mobile/features/dashboard/presentation/home/screens/dashboard_screen.dart';
import 'package:pishkhan_mobile/features/dashboard/presentation/home/widgets/dashboard_drawer.dart';
import 'package:pishkhan_mobile/features/dashboard/presentation/shared/dashboard_drawer_group.dart';
import 'package:pishkhan_mobile/features/dashboard/presentation/shared/dashboard_services.dart';
import 'package:pishkhan_mobile/features/loans/presentation/request/screens/loan_request_screen.dart';
import 'package:pishkhan_mobile/features/loans/presentation/deferral/screens/loan_deferral_screen.dart';
import 'package:pishkhan_mobile/features/loans/presentation/correction/screens/loan_correction_screen.dart';
import 'package:pishkhan_mobile/features/loans/presentation/guarantee_documents/screens/guarantee_documents_screen.dart';
import 'package:pishkhan_mobile/features/loans/presentation/deposit_credit/screens/deposit_credit_screen.dart';
import 'package:pishkhan_mobile/features/loans/presentation/supporter/screens/supporter_screen.dart';
import 'package:pishkhan_mobile/features/loans/presentation/support_reports/screens/support_reports_screen.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/features/loans/presentation/installment_debit/screens/installment_debit_screen.dart';
import 'package:pishkhan_mobile/shared/widgets/app_drawer.dart';

import '../deposits/certificate_test_support.dart';

void main() {
  setUp(configureDependencies);
  tearDown(() => getIt.reset());
  setUpAll(loadCertificateFonts);

  Future<void> openLoans(WidgetTester tester) async {
    tester.binding.platformDispatcher.accessibilityFeaturesTestValue =
        FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(
      tester.binding.platformDispatcher.clearAccessibilityFeaturesTestValue,
    );
    await mountCertificate(tester, const DashboardScreen());
    await tester.tap(find.byKey(const Key('dashboard_menu_button')));
    await tester.pumpAndSettle();
    final section = find.descendant(
      of: find.byType(AppDrawer),
      matching: find.text(S.current.dashboardLoansTab),
    );
    await tester.ensureVisible(section);
    await tester.tap(section);
    await tester.pumpAndSettle();
  }

  const destinations = [
    (
      DashboardService.continuousSupport,
      AppRoutes.continuousSupport,
      ContinuousSupportScreen,
    ),
    (
      DashboardService.continuousSupportReports,
      AppRoutes.continuousSupportReports,
      ContinuousSupportReportsScreen,
    ),
    (
      DashboardService.loanDeposit,
      AppRoutes.installmentDebit,
      InstallmentDebitScreen,
    ),
    (DashboardService.requestLoan, AppRoutes.loanRequest, LoanRequestScreen),
    (DashboardService.estimate, AppRoutes.loanEstimate, LoanRequestScreen),
    (DashboardService.deferLoan, AppRoutes.loanDeferral, LoanDeferralScreen),
    (
      DashboardService.correctInstallments,
      AppRoutes.loanCorrection,
      LoanCorrectionScreen,
    ),
    (
      DashboardService.guaranteeDocuments,
      AppRoutes.guaranteeDocuments,
      GuaranteeDocumentsScreen,
    ),
    (
      DashboardService.consolidation,
      AppRoutes.depositCredit,
      DepositCreditScreen,
    ),
    (DashboardService.introduce, AppRoutes.supporter, SupporterScreen),
    (
      DashboardService.loanReport,
      AppRoutes.supportReports,
      SupportReportsScreen,
    ),
  ];

  testWidgets(
    'drawer contains every loan service once, including the eleven implemented flows',
    (tester) async {
      await openLoans(tester);
      final drawer = tester.widget<AppDrawer>(find.byType(AppDrawer));
      final group = drawer.items.whereType<DashboardDrawerItem>().singleWhere(
        (item) => item.section == DashboardDrawerSection.loans,
      );
      expect(group.children.map((item) => item.id), [
        'loan-request',
        'loan-list',
        'loan-introduce',
        'loan-consolidate',
        'loan-report',
        'loan-estimate',
        'loan-defer',
        'loan-correct-installments',
        'loan-guarantee-documents',
        'loan-deposit',
        'loan-continuous-support',
        'loan-continuous-support-reports',
      ]);
      expect(
        group.children.map((item) => item.id).toSet().length,
        group.children.length,
      );
      for (final (service, _, _) in destinations) {
        expect(
          group.children.singleWhere((item) => item.id == service.id).label,
          dashboardDrawerServiceLabel(service),
        );
      }
      expect(DashboardService.introduce.label(), 'حامی باش');
      expect(DashboardService.loanReport.label(), 'گزارش حمایت');
      expect(DashboardService.consolidation.label(), 'مدیریت اعتبار سپرده');
      await captureCertificate(tester, 'loans-drawer-complete');
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
    },
  );

  for (final (service, route, screenType) in destinations) {
    testWidgets(
      'loan drawer opens ${service.id} at its implemented destination',
      (tester) async {
        await openLoans(tester);
        final router = GoRouter.of(
          tester.element(find.byType(DashboardDrawer)),
        );
        final item = find.descendant(
          of: find.byType(AppDrawer),
          matching: find.text(dashboardDrawerServiceLabel(service)),
        );
        await tester.ensureVisible(item);
        await tester.tap(item);
        await tester.pumpAndSettle();
        expect(find.byType(AppDrawer), findsNothing);
        expect(
          router.routerDelegate.currentConfiguration.last.matchedLocation,
          route,
        );
        expect(find.byType(screenType), findsOneWidget);
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox.shrink());
      },
    );
  }

  testWidgets(
    'every implemented loan destination remains discoverable through drawer search',
    (tester) async {
      await openLoans(tester);
      final search = find.descendant(
        of: find.byType(AppSearchField),
        matching: find.byType(TextField),
      );
      for (final (service, _, _) in destinations) {
        await tester.enterText(search, dashboardDrawerServiceLabel(service));
        await tester.pumpAndSettle();
        final drawer = tester.widget<AppDrawer>(find.byType(AppDrawer));
        expect(
          drawer.items
              .singleWhere((item) => item.id == 'loans')
              .children
              .map((item) => item.id),
          contains(service.id),
          reason: service.id,
        );
      }
      await tester.enterText(search, '');
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<AppDrawer>(find.byType(AppDrawer))
            .items
            .singleWhere((item) => item.id == 'loans')
            .children
            .length,
        12,
      );
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
    },
  );

  for (final service in [DashboardService.myLoans]) {
    testWidgets(
      '${service.id} is present but honestly reports its existing unavailable status',
      (tester) async {
        await openLoans(tester);
        final router = GoRouter.of(
          tester.element(find.byType(DashboardDrawer)),
        );
        final item = find.descendant(
          of: find.byType(AppDrawer),
          matching: find.text(dashboardDrawerServiceLabel(service)),
        );
        await tester.ensureVisible(item);
        await tester.tap(item);
        await tester.pumpAndSettle();
        expect(find.byType(AppDrawer), findsNothing);
        expect(
          router.routerDelegate.currentConfiguration.last.matchedLocation,
          AppRoutes.home,
        );
        expect(find.text(S.current.cardFeatureUnavailable), findsOneWidget);
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox.shrink());
      },
    );
  }
}
