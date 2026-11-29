import 'dart:async';

import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:pishkhan_mobile/core/di/injection_container.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/core/flow/service_registry.dart';
import 'package:pishkhan_mobile/core/result/failure.dart';
import 'package:pishkhan_mobile/core/result/result.dart';
import 'package:pishkhan_mobile/core/router/app_router.dart';
import 'package:pishkhan_mobile/core/router/app_routes.dart';
import 'package:pishkhan_mobile/core/router/router_session.dart';
import 'package:pishkhan_mobile/features/loans/data/repositories/mock_loan_application_repository.dart';
import 'package:pishkhan_mobile/features/loans/domain/entities/loan_application.dart';
import 'package:pishkhan_mobile/features/loans/presentation/request/cubit/loan_request_cubit.dart';
import 'package:pishkhan_mobile/features/loans/presentation/request/screens/loan_request_screen.dart';
import 'package:pishkhan_mobile/features/loans/presentation/request/widgets/loan_assessment.dart';
import 'package:pishkhan_mobile/features/loans/presentation/request/widgets/loan_credit_scale.dart';
import 'package:pishkhan_mobile/features/loans/presentation/request/widgets/loan_installments_sheet.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import 'loan_preview_support.dart';
import 'loan_test_dependencies.dart';

class EstimateRepository extends MockLoanApplicationRepository {
  EstimateRepository() : super(delay: Duration.zero);
  final inputs = <LoanQuoteInput>[];
  final pending = <Completer<Result<LoanQuote>>>[];
  bool holdQuotes = false;
  bool failQuote = false;

  @override
  Future<Result<LoanQuote>> quote(LoanQuoteInput input) {
    inputs.add(input);
    if (holdQuotes) {
      final completer = Completer<Result<LoanQuote>>();
      pending.add(completer);
      return completer.future;
    }
    if (failQuote) {
      return Future.value(const Err(DataFailure('loan.quote.failed')));
    }
    return super.quote(input);
  }

  Future<Result<LoanQuote>> resolve(LoanQuoteInput input) => super.quote(input);
}

void main() {
  setUpAll(loadLoanFonts);
  tearDown(() => getIt.reset());

  Future<LoanRequestCubit> estimate(EstimateRepository repository) async {
    await installLoanDependencies(repository);
    final cubit = LoanRequestCubit(isEstimateEntry: true);
    addTearDown(cubit.close);
    await cubit.fetchCatalog();
    return cubit;
  }

  test('estimate entry uses the request flow and waits for both explicit selections', () async {
    final repository = EstimateRepository();
    final cubit = await estimate(repository);
    expect(cubit.state.step, LoanApplicationStep.assessment);
    expect(cubit.state.isEstimateEntry, isTrue);
    expect(cubit.state.isAdvancedEstimate, isFalse);
    expect(cubit.state.isRepaymentSelected, isFalse);
    expect(cubit.state.assessment, isNull);
    await cubit.selectRepayment(LoanRepayment.installments);
    expect(repository.inputs, isEmpty);
    await cubit.selectDeposit(cubit.state.catalog!.deposits.first);
    expect(repository.inputs, hasLength(1));
    expect(cubit.state.canContinue, isTrue);
    expect(cubit.state.quoteStatus, RequestStatus.success);
  });

  test('deposit-first selection and mode switches use the same quote owner and clamp to normal credit', () async {
    final repository = EstimateRepository();
    final cubit = await estimate(repository);
    await cubit.selectDeposit(cubit.state.catalog!.deposits.first);
    expect(repository.inputs, isEmpty);
    await cubit.selectRepayment(LoanRepayment.installments);
    final normalMaximum = cubit.state.maximumRial;
    await cubit.updateAdvancedEstimate(true);
    expect(cubit.state.maximumRial, cubit.state.catalog!.maximumRial);
    await cubit.updateAmount(1);
    expect(cubit.state.amountRial, 5000000000);
    await cubit.updateAdvancedEstimate(false);
    expect(cubit.state.maximumRial, normalMaximum);
    expect(cubit.state.amountRial, normalMaximum);
    expect(cubit.state.amountPosition, 1);
    expect(cubit.state.quote!.input.amountRial, normalMaximum);
    await cubit.selectRepayment(LoanRepayment.lumpSum);
    await cubit.updateMonths(0);
    expect(cubit.state.minimumMonths, 4);
    expect(cubit.state.months, 4);
  });

  test(
    'overlapping mode and amount responses cannot replace the latest estimate',
    () async {
      final repository = EstimateRepository();
      final cubit = await estimate(repository);
      await cubit.selectDeposit(cubit.state.catalog!.deposits.first);
      await cubit.selectRepayment(LoanRepayment.installments);
      repository.holdQuotes = true;
      final advanced = cubit.updateAdvancedEstimate(true);
      final normal = cubit.updateAdvancedEstimate(false);
      expect(cubit.state.quoteStatus, RequestStatus.loading);
      expect(cubit.state.canContinue, isFalse);
      repository.pending[1].complete(
        await repository.resolve(repository.inputs.last),
      );
      await normal;
      final quote = cubit.state.quote;
      repository.pending[0].complete(
        await repository.resolve(repository.inputs[1]),
      );
      await advanced;
      expect(cubit.state.quote, same(quote));
      expect(cubit.state.isAdvancedEstimate, isFalse);
      expect(cubit.state.canContinue, isTrue);
    },
  );

  test(
    'retry retains failure text while independent guide effects still execute',
    () async {
      final repository = EstimateRepository();
      final cubit = await estimate(repository);
      await cubit.selectDeposit(cubit.state.catalog!.deposits.first);
      repository.failQuote = true;
      await cubit.selectRepayment(LoanRepayment.installments);
      final message = cubit.state.message;
      cubit.requestEstimateGuide();
      expect(cubit.state.effect, LoanRequestEffect.estimateGuide);
      cubit.consumeInteraction();
      await cubit.fetchQuote();
      expect(cubit.state.quoteStatus, RequestStatus.failure);
      repository.failQuote = false;
      await cubit.fetchQuote();
      expect(cubit.state.quoteStatus, RequestStatus.success);
      expect(cubit.state.message, message);
    },
  );

  test(
    'continue preserves the estimate and enters existing loan inquiries',
    () async {
      final cubit = await estimate(EstimateRepository());
      await cubit.selectDeposit(cubit.state.catalog!.deposits.first);
      await cubit.selectRepayment(LoanRepayment.installments);
      await cubit.updateMonths(.5);
      final quote = cubit.state.quote;
      await cubit.continueFlow();
      expect(cubit.state.step, LoanApplicationStep.inquiries);
      expect(cubit.state.quote, same(quote));
      expect(cubit.state.inquiryStatus, RequestStatus.success);
    },
  );

  test(
    'an existing application remains the owner when continuing an estimate',
    () async {
      final repository = EstimateRepository();
      final catalog =
          (await repository.fetchCatalog() as Success<LoanCatalog>).data;
      final quote = (await repository.resolve(
        LoanQuoteInput(
          deposit: catalog.deposits.first,
          amountRial: 500000000,
          months: 10,
          repayment: LoanRepayment.installments,
        ),
      ) as Success<LoanQuote>).data;
      await repository.inquire(quote).drain<void>();
      final saved = await repository.saveDraft(
        LoanDraft(
          id: quote.id,
          quote: quote,
          step: LoanApplicationStep.contract,
          insuranceSelected: false,
        ),
      );
      expect(saved, isA<Success<LoanDraft>>());
      final cubit = await estimate(repository);
      await cubit.selectDeposit(cubit.state.catalog!.deposits.first);
      await cubit.selectRepayment(LoanRepayment.installments);
      await cubit.continueFlow();
      expect(cubit.state.step, LoanApplicationStep.introduction);
      expect(cubit.state.catalog!.currentDraft!.id, quote.id);
      expect(cubit.state.inquiryStatus, RequestStatus.initial);
      expect(cubit.state.canContinue, isFalse);
      cubit.resumeRequest(cubit.state.catalog!.currentDraft!);
      expect(cubit.state.isAdvancedEstimate, isTrue);
      expect(cubit.state.maximumRial, cubit.state.catalog!.maximumRial);
      expect(cubit.state.quote!.id, quote.id);
    },
  );

  test('a deposit entry is resolved by the same request Cubit without an implicit repayment choice', () async {
    final repository = EstimateRepository();
    await installLoanDependencies(repository);
    final cubit = LoanRequestCubit(
      isEstimateEntry: true,
      initialDepositNumber: '10.10009753.1',
    );
    addTearDown(cubit.close);
    await cubit.fetchCatalog();
    expect(cubit.state.deposit!.number, '10.10009753.1');
    expect(cubit.state.isRepaymentSelected, isFalse);
    expect(repository.inputs, isEmpty);
    await cubit.selectRepayment(LoanRepayment.installments);
    expect(repository.inputs, hasLength(1));
  });

  test('empty estimate exits; selected form asks confirmation and cancellation preserves it', () async {
    final cubit = await estimate(EstimateRepository());
    cubit.requestBack();
    expect(cubit.state.effect, LoanRequestEffect.exit);
    cubit.consumeInteraction();
    await cubit.selectDeposit(cubit.state.catalog!.deposits.first);
    cubit.requestBack();
    expect(cubit.state.effect, LoanRequestEffect.confirmEstimateExit);
    cubit.consumeInteraction();
    cubit.applyEstimateExitResult(null);
    expect(cubit.state.deposit, isNotNull);
    expect(cubit.state.effect, isNull);
    cubit.applyEstimateExitResult(true);
    expect(cubit.state.effect, LoanRequestEffect.exit);
  });

  Future<GoRouter> mount(
    WidgetTester tester, {
    Size size = const Size(375, 944),
    bool menuEntry = true,
    EstimateRepository? repository,
    double textScale = 1,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    tester.view.padding = const FakeViewPadding(top: 24, bottom: 40);
    tester.view.viewPadding = const FakeViewPadding(top: 24, bottom: 40);
    addTearDown(tester.view.reset);
    await installLoanDependencies(repository ?? EstimateRepository());
    final session = RouterSession(true);
    final router = createAppRouter(
      session: session,
      initialLocation: AppRoutes.home,
      homeBuilder: (context) => Scaffold(
        body: Center(
          child: AppButton(
            label: 'estimate-entry',
            onPressed: () {
              ServiceRegistry.openCardService(context, 'loan-estimate');
            },
          ),
        ),
      ),
    );
    addTearDown(router.dispose);
    addTearDown(session.dispose);
    await tester.pumpWidget(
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
                .copyWith(textScaler: TextScaler.linear(textScale)),
            child: child!,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    if (menuEntry) {
      await tester.tap(find.text('estimate-entry'));
    } else {
      router.push<void>(AppRoutes.loanRequest);
    }
    await tester.pumpAndSettle();
    return router;
  }

  Future<void> selectInputs(WidgetTester tester) async {
    await tester.tap(find.byType(AppSelect<LoanDeposit>));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('10.10009753.1').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text(S.current.loanRequestInstallments));
    await tester.pumpAndSettle();
  }

  testWidgets(
    'menu entry shares request screen; initial, normal, advanced, both sheets and schedule render',
    (tester) async {
      final router = await mount(tester, size: const Size(375, 812));
      expect(
        router.routerDelegate.currentConfiguration.last.matchedLocation,
        AppRoutes.loanEstimate,
      );
      expect(find.byType(LoanRequestScreen), findsOneWidget);
      expect(find.byType(AppStepper), findsNothing);
      expect(find.byType(AppSlider), findsNothing);
      await captureLoan(tester, 'estimate_initial');
      await selectInputs(tester);
      expect(find.text(S.current.loanEstimateAdvanced), findsOneWidget);
      expect(find.byType(AppSlider), findsNWidgets(2));
      expect(find.byType(LoanCreditScale), findsNothing);
      tester.view.physicalSize = const Size(375, 944);
      await tester.pumpAndSettle();
      await captureLoan(tester, 'estimate_normal');
      await tester.tap(find.byType(AppToggle));
      await tester.pumpAndSettle();
      expect(find.byType(LoanCreditScale), findsOneWidget);
      tester.view.physicalSize = const Size(375, 1380);
      await tester.pumpAndSettle();
      await captureLoan(tester, 'estimate_advanced');
      tester.view.physicalSize = const Size(375, 812);
      await tester.pumpAndSettle();
      final cubit = tester
          .element(find.byType(LoanAssessment))
          .read<LoanRequestCubit>();
      cubit.requestEstimateGuide();
      await tester.pumpAndSettle();
      expect(find.text(S.current.loanEstimateGuideTitle), findsOneWidget);
      await captureLoan(tester, 'estimate_guide');
      await tester.tap(find.text(S.current.loanEstimateUnderstood));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip(S.current.loanEstimateDisclaimerTitle));
      await tester.pumpAndSettle();
      expect(find.text(S.current.loanEstimateDisclaimer), findsOneWidget);
      await captureLoan(tester, 'estimate_disclaimer');
      await tester.tap(find.text(S.current.loanEstimateUnderstood));
      await tester.pumpAndSettle();
      cubit.requestInstallments();
      await tester.pumpAndSettle();
      expect(find.byType(LoanInstallmentsSheet), findsOneWidget);
      Navigator.of(tester.element(find.byType(LoanInstallmentsSheet))).pop();
      await tester.pumpAndSettle();
      await tester.tap(find.text(S.current.loanEstimateContinue));
      await tester.pumpAndSettle();
      expect(cubit.state.step, LoanApplicationStep.inquiries);
      expect(find.byType(AppStepper), findsOneWidget);
      expect(find.byType(AppToggle), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'ordinary request entry keeps its introduction and has no advanced switch',
    (tester) async {
      await mount(tester, menuEntry: false);
      final context = tester.element(
        find.text(S.current.loanRequestTitle).last,
      );
      await context.read<LoanRequestCubit>().continueFlow();
      await tester.pumpAndSettle();
      expect(find.byType(AppStepper), findsOneWidget);
      expect(find.byType(AppToggle), findsNothing);
    },
  );

  testWidgets(
    'pending quote blocks both back paths and latest mode remains interactive afterwards',
    (tester) async {
      final repository = EstimateRepository();
      final router = await mount(tester, repository: repository);
      await selectInputs(tester);
      repository.holdQuotes = true;
      await tester.tap(find.byType(AppToggle));
      await tester.pump();
      await tester.tap(find.byTooltip(S.current.backLabel));
      await tester.binding.handlePopRoute();
      await tester.pump();
      expect(
        router.routerDelegate.currentConfiguration.last.matchedLocation,
        AppRoutes.loanEstimate,
      );
      expect(find.text(S.current.loanEstimateUnderstood), findsNothing);
      repository.pending.single.complete(
        await repository.resolve(repository.inputs.last),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'compact screen with enlarged text keeps estimate controls reachable',
    (tester) async {
      await mount(tester, size: const Size(320, 700), textScale: 1.5);
      await selectInputs(tester);
      await tester.ensureVisible(find.byType(AppToggle));
      await tester.tap(find.byType(AppToggle));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.byType(LoanCreditScale));
      await tester.pumpAndSettle();
      expect(find.byType(LoanCreditScale), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
