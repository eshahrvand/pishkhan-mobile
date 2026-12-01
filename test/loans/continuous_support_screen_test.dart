import 'dart:async';

import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:pishkhan_mobile/core/di/injection_container.dart';
import 'package:pishkhan_mobile/core/flow/service_registry.dart';
import 'package:pishkhan_mobile/core/router/app_router.dart';
import 'package:pishkhan_mobile/core/router/app_routes.dart';
import 'package:pishkhan_mobile/core/router/router_session.dart';
import 'package:pishkhan_mobile/features/loans/domain/entities/continuous_support.dart';
import 'package:pishkhan_mobile/features/loans/presentation/continuous_support/cubit/continuous_support_cubit.dart';
import 'package:pishkhan_mobile/features/loans/presentation/continuous_support/screens/continuous_support_screen.dart';
import 'package:pishkhan_mobile/features/loans/presentation/continuous_support/widgets/continuous_footer.dart';
import 'package:pishkhan_mobile/features/loans/presentation/continuous_support/widgets/continuous_date_sheet.dart';
import 'package:pishkhan_mobile/features/loans/presentation/continuous_support/widgets/continuous_time_sheet.dart';
import 'package:pishkhan_mobile/features/loans/presentation/continuous_support/widgets/continuous_picker_field.dart';
import 'package:pishkhan_mobile/features/loans/presentation/continuous_support_reports/cubit/continuous_support_reports_cubit.dart';
import 'package:pishkhan_mobile/features/loans/presentation/continuous_support_reports/widgets/continuous_reports_list.dart';
import 'package:pishkhan_mobile/features/loans/presentation/continuous_support_reports/widgets/continuous_cancellation_sheet.dart';
import 'package:pishkhan_mobile/features/loans/presentation/continuous_support_reports/widgets/continuous_plan_details_sheet.dart';
import 'package:pishkhan_mobile/features/loans/presentation/shared/widgets/loan_service_result_sheet.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import 'continuous_test_support.dart';
import 'loan_preview_support.dart';

void main() {
  setUpAll(() async {
    await loadLoanFonts();
    await S.load(const Locale('fa'));
  });
  tearDown(() => getIt.reset());
  Future<GoRouter> mount(
    WidgetTester t,
    ContinuousProbe r, {
    bool reports = false,
    Size size = const Size(375, 812),
    double scale = 1,
  }) async {
    t.view.physicalSize = size;
    t.view.devicePixelRatio = 1;
    t.view.padding = const FakeViewPadding(top: 24, bottom: 40);
    t.view.viewPadding = const FakeViewPadding(top: 24, bottom: 40);
    addTearDown(t.view.reset);
    await installContinuous(r);
    final session = RouterSession(true);
    final router = createAppRouter(
      session: session,
      initialLocation: AppRoutes.home,
      homeBuilder: (context) => Scaffold(
        body: AppButton(
          label: 'continuous-entry',
          onPressed: () => ServiceRegistry.openCardService(
            context,
            reports
                ? 'loan-continuous-support-reports'
                : 'loan-continuous-support',
          ),
        ),
      ),
    );
    addTearDown(router.dispose);
    addTearDown(session.dispose);
    await t.pumpWidget(
      RepaintBoundary(
        key: loanPreviewKey,
        child: MaterialApp.router(
          routerConfig: router,
          theme: AppTheme.light(),
          locale: const Locale('fa'),
          debugShowCheckedModeBanner: false,
          supportedLocales: S.delegate.supportedLocales,
          localizationsDelegates: const [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: TextScaler.linear(scale)),
            child: child!,
          ),
        ),
      ),
    );
    await t.pumpAndSettle();
    await t.tap(find.text('continuous-entry'));
    await t.pumpAndSettle();
    return router;
  }

  Future<void> tap(WidgetTester t, String text) async {
    final textFinder = find.text(text).first;
    final field = find.ancestor(
      of: textFinder,
      matching: find.byType(ContinuousPickerField),
    );
    final f = field.evaluate().isEmpty ? textFinder : field;
    if (f.hitTestable().evaluate().isEmpty) {
      await t.ensureVisible(f);
    }
    await t.tap(f);
    await t.pumpAndSettle();
  }

  Future<void> capture(WidgetTester t, String node, {double? height}) async {
    if (height != null) {
      t.view.physicalSize = Size(375, height);
      await t.pumpAndSettle();
    }
    for (final scroll in t.widgetList<SingleChildScrollView>(
      find.byType(SingleChildScrollView),
    )) {
      if (scroll.controller?.hasClients == true) {
        scroll.controller!.jumpTo(0);
      }
    }
    await t.pumpAndSettle();
    await captureLoan(t, 'continuous-$node');
    expect(t.takeException(), isNull);
  }

  ContinuousSupportCubit createCubit(WidgetTester t) =>
      t.element(find.byType(ContinuousFooter)).read<ContinuousSupportCubit>();
  ContinuousSupportReportsCubit reportCubit(WidgetTester t) => t
      .element(find.byType(ContinuousReportsList))
      .read<ContinuousSupportReportsCubit>();
  Future<void> fillIdentity(WidgetTester t) async {
    await tap(t, S.current.continuousSourceHint);
    await tap(t, CurrencyFormatter.toPersianDigits('10.10009753.1'));
    await t.enterText(find.byType(TextField).first, '10.12345678.8');
    await t.enterText(find.byType(TextField).last, '0081234562');
    await t.pumpAndSettle();
  }

  Future<void> confirmDateTime(WidgetTester t) async {
    await tap(t, S.current.continuousDateHint);
    expect(find.byType(ContinuousDateSheet), findsOneWidget);
    final date = find.descendant(
      of: find.byType(ContinuousDateSheet),
      matching: find.byType(TextField),
    );
    await t.enterText(date, '۱۴۰۵/۰۹/۰۱');
    await t.pumpAndSettle();
    await tap(t, S.current.continuousApply);
    expect(find.byType(ContinuousDateSheet), findsNothing);
    await tap(t, S.current.continuousTimeHint);
    expect(find.byType(ContinuousTimeSheet), findsOneWidget);
    final time = find.descendant(
      of: find.byType(ContinuousTimeSheet),
      matching: find.byType(TextField),
    );
    await t.enterText(time, '00:00');
    await t.pumpAndSettle();
    await tap(t, S.current.continuousApply);
    expect(find.byType(ContinuousTimeSheet), findsNothing);
  }

  testWidgets(
    'ordinary recipient: real selects, inquiry, schedule, SMS consent, receipt copy and request reports',
    (t) async {
      String? copied;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(SystemChannels.platform, (call) async {
            if (call.method == 'Clipboard.setData') {
              copied = (call.arguments as Map)['text'] as String;
            }
            return null;
          });
      addTearDown(
        () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(SystemChannels.platform, null),
      );
      final r = ContinuousProbe();
      final router = await mount(t, r);
      expect(find.byType(ContinuousSupportScreen), findsOneWidget);
      expect(find.byType(AppStepper), findsOneWidget);
      await capture(t, '45689');
      await fillIdentity(t);
      await capture(t, '46904');
      await tap(t, S.current.debitInquire);
      await capture(t, '46927');
      await tap(t, S.current.loanRequestNext);
      await capture(t, '46960', height: 926);
      final c = createCubit(t);
      c.updateAmount('100000000');
      c.updateMonths('10');
      c.updateCount('12');
      await t.pumpAndSettle();
      await confirmDateTime(t);
      await capture(t, '47025', height: 1016);
      await tap(t, S.current.loanRequestNext);
      await capture(t, '47116', height: 922);
      expect(c.state.description, isEmpty);
      expect(c.state.smsEnabled, isFalse);
      await t.tap(find.byType(AppCheckbox).first);
      await t.tap(find.byType(AppCheckbox).last);
      await t.pumpAndSettle();
      await capture(t, '47339');
      expect(c.state.smsEnabled, isTrue);
      await tap(t, S.current.loanCorrectionSubmit);
      expect(find.byType(LoanServiceResultSheet), findsOneWidget);
      await capture(t, '47418', height: 812);
      final copy = find.byTooltip(S.current.loanDeferralCopy);
      await t.tap(copy);
      await t.pumpAndSettle();
      expect(copied, c.state.receipt!.trackingId);
      await tap(t, S.current.depositCreditReports);
      expect(
        router.routerDelegate.currentConfiguration.last.matchedLocation,
        AppRoutes.requestReports,
      );
      expect(r.submissions.length, 1);
      expect(t.takeException(), isNull);
    },
  );
  testWidgets(
    'special organization uses same controlled stepper, all-credit schedule and optional SMS',
    (t) async {
      await mount(t, ContinuousProbe());
      await tap(t, S.current.continuousOrdinary);
      await tap(t, S.current.continuousOrganization);
      await capture(t, '46793');
      await tap(t, S.current.continuousSourceHint);
      await tap(t, CurrencyFormatter.toPersianDigits('10.10009753.1'));
      await tap(t, S.current.continuousOrganizationHint);
      await tap(t, 'خیریه محک');
      await capture(t, '46811');
      await tap(t, S.current.loanRequestNext);
      final c = createCubit(t);
      c.updateCount('12');
      await t.pumpAndSettle();
      await confirmDateTime(t);
      await capture(t, '46830');
      await tap(t, S.current.loanRequestNext);
      await capture(t, '47195', height: 922);
      await t.tap(find.byType(AppCheckbox).first);
      await t.tap(find.byType(AppCheckbox).last);
      await t.pumpAndSettle();
      await capture(t, '47267');
      expect(c.state.canSubmit, isTrue);
      expect(c.state.description, isEmpty);
    },
  );
  testWidgets('empty three month report uses original empty illustration', (
    t,
  ) async {
    await mount(t, ContinuousProbe(seeded: false), reports: true);
    expect(find.text(S.current.continuousReportsEmpty), findsOneWidget);
    await capture(t, '45710');
  });
  testWidgets(
    'reports: one cancellation, complete details, cancel all and read-only completed plan details',
    (t) async {
      final r = ContinuousProbe();
      await mount(t, r, reports: true);
      await capture(t, '45747');
      await tap(t, S.current.reportDetails);
      await capture(t, '45853');
      final c = reportCubit(t);
      final completed = c.state.visibleOccurrences
          .where((x) => x.status == ContinuousOccurrenceStatus.transferred)
          .toList();
      await tap(t, S.current.continuousCancelOne);
      expect(
        find.byType(ContinuousOccurrenceCancellationSheet),
        findsOneWidget,
      );
      await capture(t, '46206');
      await tap(t, S.current.supporterCancel);
      expect(r.occurrenceCalls, isEmpty);
      await tap(t, S.current.continuousCancelOne);
      await tap(t, S.current.continuousCancelOneConfirm);
      expect(find.byType(ContinuousOccurrenceCancellationSheet), findsNothing);
      await capture(t, '45960');
      await tap(t, S.current.reportDetails);
      expect(find.byType(ContinuousPlanDetailsSheet), findsOneWidget);
      await capture(t, '46321');
      await tap(t, S.current.continuousCancelPlan);
      expect(find.byType(ContinuousPlanDetailsSheet), findsNothing);
      expect(find.byType(ContinuousPlanCancellationSheet), findsOneWidget);
      await capture(t, '46678');
      await tap(t, S.current.continuousCancelPlanConfirm);
      await capture(t, '46076');
      expect(c.state.selectedPlan!.canCancel, isFalse);
      expect(
        c.state.visibleOccurrences.where(
          (x) => x.status == ContinuousOccurrenceStatus.transferred,
        ),
        completed,
      );
      await tap(t, S.current.reportDetails);
      await capture(t, '46501');
      expect(find.text(S.current.continuousCancelPlan), findsNothing);
      expect(t.takeException(), isNull);
    },
  );
  testWidgets(
    'inquiry and submission failures retain independent effects and retry closes receipt correctly',
    (t) async {
      final r = ContinuousProbe()..failInquiry = true;
      await mount(t, r);
      await fillIdentity(t);
      await tap(t, S.current.debitInquire);
      final c = createCubit(t);
      expect(c.state.message, isNotNull);
      r.failInquiry = false;
      await tap(t, S.current.debitInquire);
      await tap(t, S.current.loanRequestNext);
      fillContinuousSchedule(c);
      await t.pumpAndSettle();
      await tap(t, S.current.loanRequestNext);
      c.updateTermsAcceptance(true);
      r.failSubmit = true;
      await t.pumpAndSettle();
      await tap(t, S.current.loanCorrectionSubmit);
      final message = c.state.message;
      r.failSubmit = false;
      await tap(t, S.current.loanCorrectionSubmit);
      expect(find.byType(LoanServiceResultSheet), findsOneWidget);
      expect(c.state.message, message);
      expect(r.submissions.first, r.submissions.last);
      await tap(t, S.current.backLabel);
      expect(find.byType(ContinuousSupportScreen), findsNothing);
    },
  );
  testWidgets(
    'pending create blocks repeated submit, back and fields; consent is independent of SMS',
    (t) async {
      final r = ContinuousProbe()..submitHold = Completer<void>();
      await mount(t, r);
      final c = createCubit(t);
      await t.runAsync(() => ordinaryContinuousIdentity(c));
      c.continueStep();
      fillContinuousSchedule(c);
      c.continueStep();
      c.updateTermsAcceptance(true);
      await t.pumpAndSettle();
      expect(c.state.smsEnabled, isFalse);
      final pos = t.getCenter(find.text(S.current.loanCorrectionSubmit));
      await t.tapAt(pos);
      await t.pump();
      await t.tapAt(pos);
      await t.binding.handlePopRoute();
      await t.pump();
      expect(r.submissions.length, 1);
      expect(c.state.step, ContinuousStep.review);
      r.submitHold!.complete();
      await t.pumpAndSettle();
      expect(find.byType(LoanServiceResultSheet), findsOneWidget);
    },
  );
  testWidgets(
    'pending occurrence cancellation blocks Cancel, Back and duplicate taps; failure remains retryable',
    (t) async {
      final r = ContinuousProbe()
        ..occurrenceHold = Completer<void>()
        ..failOccurrence = true;
      await mount(t, r, reports: true);
      await tap(t, S.current.reportDetails);
      await tap(t, S.current.continuousCancelOne);
      final pos = t.getCenter(find.text(S.current.continuousCancelOneConfirm));
      await t.tapAt(pos);
      await t.pump();
      await t.tapAt(pos);
      await t.tap(find.text(S.current.supporterCancel));
      await t.binding.handlePopRoute();
      await t.pump();
      expect(
        find.byType(ContinuousOccurrenceCancellationSheet),
        findsOneWidget,
      );
      expect(r.occurrenceCalls.length, 1);
      r.occurrenceHold!.complete();
      await t.pumpAndSettle();
      expect(
        find.byType(ContinuousOccurrenceCancellationSheet),
        findsOneWidget,
      );
      r.failOccurrence = false;
      await tap(t, S.current.continuousCancelOneConfirm);
      expect(find.byType(ContinuousOccurrenceCancellationSheet), findsNothing);
      expect(r.occurrenceCalls.first, r.occurrenceCalls.last);
    },
  );
  testWidgets(
    'pending whole-plan cancellation blocks Back, Cancel and repeated confirm',
    (t) async {
      final r = ContinuousProbe()..planHold = Completer<void>();
      await mount(t, r, reports: true);
      await tap(t, S.current.reportDetails);
      await tap(t, S.current.reportDetails);
      await tap(t, S.current.continuousCancelPlan);
      final position = t.getCenter(
        find.text(S.current.continuousCancelPlanConfirm),
      );
      await t.tapAt(position);
      await t.pump();
      await t.tapAt(position);
      await t.tap(find.text(S.current.supporterCancel));
      await t.binding.handlePopRoute();
      await t.pump();
      expect(find.byType(ContinuousPlanCancellationSheet), findsOneWidget);
      expect(r.planCalls.length, 1);
      r.planHold!.complete();
      await t.pumpAndSettle();
      expect(find.byType(ContinuousPlanCancellationSheet), findsNothing);
    },
  );
  testWidgets(
    'compact large-text report details scroll to their cancellation control',
    (t) async {
      await mount(
        t,
        ContinuousProbe(),
        reports: true,
        size: const Size(320, 640),
        scale: 1.3,
      );
      await tap(t, S.current.reportDetails);
      await tap(t, S.current.reportDetails);
      await capture(t, 'compact-report-details');
      await tap(t, S.current.continuousCancelPlan);
      await capture(t, 'compact-report-confirm');
      await tap(t, S.current.supporterCancel);
      expect(t.takeException(), isNull);
    },
  );
  testWidgets('compact large-text form and keyboard remain usable', (t) async {
    await mount(t, ContinuousProbe(), size: const Size(320, 640), scale: 1.3);
    t.view.viewInsets = const FakeViewPadding(bottom: 220);
    await t.pumpAndSettle();
    await fillIdentity(t);
    await tap(t, S.current.debitInquire);
    final c = createCubit(t);
    expect(c.state.canContinue, isTrue);
    t.view.viewInsets = const FakeViewPadding();
    await t.pumpAndSettle();
    await tap(t, S.current.loanRequestNext);
    fillContinuousSchedule(c);
    await t.pumpAndSettle();
    await capture(t, 'compact-schedule');
    await tap(t, S.current.loanRequestNext);
    await capture(t, 'compact-review');
    c.updateTermsAcceptance(true);
    await t.pumpAndSettle();
    expect(c.state.canSubmit, isTrue);
    expect(t.takeException(), isNull);
  });
}
