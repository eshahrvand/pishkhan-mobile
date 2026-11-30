import 'dart:async';
import 'dart:convert';

import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:pishkhan_mobile/core/di/injection_container.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/core/flow/service_registry.dart';
import 'package:pishkhan_mobile/core/platform/selected_document.dart';
import 'package:pishkhan_mobile/core/requests/submitted_request_store.dart';
import 'package:pishkhan_mobile/core/result/result.dart';
import 'package:pishkhan_mobile/core/router/app_router.dart';
import 'package:pishkhan_mobile/core/router/app_routes.dart';
import 'package:pishkhan_mobile/core/router/router_session.dart';
import 'package:pishkhan_mobile/features/loans/data/repositories/mock_supporter_repository.dart';
import 'package:pishkhan_mobile/features/loans/domain/entities/supporter.dart';
import 'package:pishkhan_mobile/features/loans/domain/entities/supporter_csv.dart';
import 'package:pishkhan_mobile/features/loans/domain/repositories/supporter_repository.dart';
import 'package:pishkhan_mobile/features/loans/presentation/supporter/cubit/supporter_cubit.dart';
import 'package:pishkhan_mobile/features/loans/presentation/supporter/screens/supporter_screen.dart';
import 'package:pishkhan_mobile/features/loans/presentation/supporter/widgets/supporter_content.dart';
import 'package:pishkhan_mobile/features/loans/presentation/supporter/widgets/supporter_manual_sheet.dart';
import 'package:pishkhan_mobile/features/loans/presentation/supporter/widgets/supporter_csv_sheet.dart';
import 'package:pishkhan_mobile/features/loans/presentation/supporter/widgets/supporter_recipient_card.dart';
import 'package:pishkhan_mobile/features/loans/presentation/supporter/widgets/supporter_recipients_sheet.dart';
import 'package:pishkhan_mobile/features/loans/presentation/shared/widgets/loan_service_result_sheet.dart';
import 'package:pishkhan_mobile/features/requests/data/repositories/mock_request_reports_repository.dart';
import 'package:pishkhan_mobile/features/requests/domain/entities/request_report.dart';
import 'package:pishkhan_mobile/features/requests/presentation/reports/screens/request_reports_screen.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import 'loan_preview_support.dart';

class SupporterRepositoryProbe extends MockSupporterRepository {
  SupporterRepositoryProbe(super.requests) : super(delay: Duration.zero);
  bool loseResponse = false;
  bool failCatalog = false;
  Completer<void>? inquiryPending;
  Completer<void>? submissionPending;
  final submitted = <SupporterRequest>[];
  @override
  Future<Result<SupporterCatalog>> fetchCatalog() async {
    if (failCatalog) throw StateError('offline');
    return super.fetchCatalog();
  }

  @override
  Future<Result<SupporterIdentity>> inquire(
    SupporterIdentityInput input,
  ) async {
    await inquiryPending?.future;
    return super.inquire(input);
  }

  @override
  Future<Result<SupporterReceipt>> submit(SupporterRequest request) async {
    submitted.add(request);
    await submissionPending?.future;
    final result = await super.submit(request);
    if (loseResponse) {
      loseResponse = false;
      throw StateError('lost-response');
    }
    return result;
  }
}

Future<void> installSupporter(SupporterRepositoryProbe repository) async {
  configureDependencies();
  await getIt.unregister<SupporterRepository>();
  getIt.registerSingleton<SupporterRepository>(repository);
  await getIt.unregister<SubmittedRequestStore>();
  getIt.registerSingleton<SubmittedRequestStore>(repository.requests);
}

Uint8List csv(String text) => Uint8List.fromList(utf8.encode(text));
const header = 'deposit_number,national_id,amount_rial,months\n';
const firstRow = '10.234567.1,0081234562,1000000000,10\n';

void main() {
  setUpAll(() async {
    await loadLoanFonts();
    await S.load(const Locale('fa'));
  });
  tearDown(() => getIt.reset());
  Future<SupporterCubit> ready({
    SupporterRepositoryProbe? repository,
    String? initial,
  }) async {
    await installSupporter(
      repository ?? SupporterRepositoryProbe(SubmittedRequestStore()),
    );
    final cubit = SupporterCubit(initialDepositNumber: initial);
    addTearDown(cubit.close);
    await cubit.fetchDeposits();
    return cubit;
  }

  Future<void> addRecipient(SupporterCubit cubit, {int index = 0}) async {
    cubit.requestManualRecipient();
    cubit.consumeInteraction();
    cubit.updateRecipientDeposit(
      MockSupporterRepository.identities[index].depositNumber,
    );
    cubit.updateRecipientNationalId(
      MockSupporterRepository.identities[index].nationalId,
    );
    await cubit.inquireRecipient();
    cubit.commitRecipient();
    cubit.consumeInteraction();
  }

  test(
    'source entry, changed source and Back retain only applicable recipients',
    () async {
      final cubit = await ready(
        initial: MockSupporterRepository.deposits.first.number,
      );
      expect(cubit.state.canContinue, isTrue);
      cubit.continueStep();
      await addRecipient(cubit);
      final recipients = cubit.state.recipients;
      cubit.continueStep();
      cubit.updateDescription('اختیاری');
      cubit.requestBack();
      expect(cubit.state.recipients, recipients);
      cubit.requestBack();
      cubit.selectSource(cubit.state.source!);
      cubit.continueStep();
      expect(cubit.state.recipients, recipients);
      cubit.requestBack();
      cubit.selectSource(cubit.state.catalog!.deposits.last);
      expect(cubit.state.recipients, isEmpty);
      expect(cubit.state.remainingRial, 3000000000);
      cubit.continueStep();
      expect(cubit.state.canContinue, isFalse);
    },
  );
  test('validates normalized inputs, rejects source, duplicate and invalid national checksum', () async {
    final cubit = await ready(
      initial: MockSupporterRepository.deposits.first.number,
    );
    cubit.continueStep();
    cubit.requestManualRecipient();
    cubit.updateRecipientDeposit('۱۰.۲۳۴۵۶۷.۱');
    cubit.updateRecipientNationalId('۰۰۸۱۲۳۴۵۶۲');
    expect(cubit.state.canInquire, isTrue);
    cubit.updateRecipientNationalId('0081234560');
    expect(cubit.state.canInquire, isFalse);
    cubit.updateRecipientDeposit(cubit.state.source!.number);
    expect(cubit.state.depositIssue, SupporterDepositIssue.sameSource);
    await addRecipient(cubit);
    cubit.requestManualRecipient();
    cubit.updateRecipientDeposit(
      MockSupporterRepository.identities.first.depositNumber,
    );
    expect(cubit.state.depositIssue, SupporterDepositIssue.duplicate);
  });
  test('manual inquiry alone never adds; amount/month sliders clamp, all uses ten months; editing refunds own credit', () async {
    final cubit = await ready(
      initial: MockSupporterRepository.deposits.first.number,
    );
    cubit.continueStep();
    cubit.requestManualRecipient();
    cubit.updateRecipientDeposit('10.234567.1');
    cubit.updateRecipientNationalId('0081234562');
    await cubit.inquireRecipient();
    expect(cubit.state.recipients, isEmpty);
    cubit.updateAmount(-1);
    expect(cubit.state.editorAmountRial, 1000000);
    cubit.updateAmount(2);
    expect(cubit.state.editorAmountRial, 5000000000);
    cubit.updateMonths(2);
    expect(cubit.state.editorMonths, 60);
    cubit.selectTransferMode(SupporterTransferMode.all);
    expect(cubit.state.editorMonths, 10);
    cubit.commitRecipient();
    expect(cubit.state.canAddRecipient, isFalse);
    cubit.requestEditRecipient(cubit.state.recipients.single);
    expect(cubit.state.editorAvailableRial, 5000000000);
    cubit.selectTransferMode(SupporterTransferMode.amount);
    cubit.updateMonths(0);
    cubit.commitRecipient();
    expect(cubit.state.recipients.single.months, 1);
    expect(cubit.state.remainingRial, 4000000000);
  });
  test('different durations sum amounts directly; deletion cancel and nested editor confirmation', () async {
    final cubit = await ready(
      initial: MockSupporterRepository.deposits.first.number,
    );
    cubit.continueStep();
    await addRecipient(cubit);
    await addRecipient(cubit, index: 1);
    cubit.requestEditRecipient(cubit.state.recipients.last);
    cubit.updateMonths(1);
    cubit.commitRecipient();
    expect(cubit.state.totalRial, 2000000000);
    expect(cubit.state.periodTotals.map((p) => p.months), [10, 60]);
    cubit.consumeInteraction();
    cubit.requestDeleteRecipient(cubit.state.recipients.first);
    cubit.consumeInteraction();
    cubit.applyDeleteConfirmation(false);
    expect(cubit.state.recipients.length, 2);
    cubit.requestEditRecipient(cubit.state.recipients.last);
    cubit.consumeInteraction();
    cubit.requestDeleteEditedRecipient();
    cubit.consumeInteraction();
    cubit.applyDeleteConfirmation(true);
    expect(cubit.state.effect, SupporterEffect.closeEditor);
    expect(cubit.state.totalRial, 1000000000);
  });
  test('editing all credit after deleting another recipient uses newly available credit without committing on cancel', () async {
    final cubit = await ready(
      initial: MockSupporterRepository.deposits.first.number,
    );
    cubit.continueStep();
    await addRecipient(cubit);
    await addRecipient(cubit, index: 1);
    cubit.requestEditRecipient(cubit.state.recipients.last);
    cubit.selectTransferMode(SupporterTransferMode.all);
    cubit.commitRecipient();
    cubit.consumeInteraction();
    expect(cubit.state.recipients.last.amountRial, 4000000000);
    cubit.requestDeleteRecipient(cubit.state.recipients.first);
    cubit.consumeInteraction();
    cubit.applyDeleteConfirmation(true);
    cubit.requestEditRecipient(cubit.state.recipients.single);
    expect(cubit.state.editorAmountRial, 5000000000);
    expect(cubit.state.recipients.single.amountRial, 4000000000);
  });
  test(
    'failure status retries independently and keeps prepared message',
    () async {
      final repository = SupporterRepositoryProbe(SubmittedRequestStore())
        ..failCatalog = true;
      final cubit = await ready(repository: repository);
      expect(cubit.state.catalogStatus, RequestStatus.failure);
      final message = cubit.state.message;
      final statuses = <RequestStatus>[];
      final subscription = cubit.stream.listen(
        (s) => statuses.add(s.catalogStatus),
      );
      await cubit.fetchDeposits();
      await Future<void>.delayed(Duration.zero);
      expect(statuses, [RequestStatus.loading, RequestStatus.failure]);
      expect(cubit.state.message, message);
      repository.failCatalog = false;
      await cubit.fetchDeposits();
      expect(cubit.state.message, message);
      await subscription.cancel();
    },
  );
  test('CSV template preserves leading zeroes, CRLF, BOM, quoted fields and mixed periods', () {
    final catalog = SupporterCatalog(deposits: [], consentVersion: 'test');
    final rows = parseSupporterCsv(
      'TEST.CSV',
      csv('\uFEFF$header"10.234567.1","0081234562","1,000,000,000",10\r\n'),
      catalog,
    );
    expect(rows.single.input.nationalId, '0081234562');
    expect(rows.single.amountRial, 1000000000);
    expect(
      parseSupporterCsv(
        'template.csv',
        supporterTemplateBytes(),
        catalog,
      ).length,
      2,
    );
  });
  for (final invalid in <String>[
    '',
    header,
    'wrong\n$firstRow',
    '"deposit_number,national_id,amount_rial,months"\n$firstRow',
    '${header}10.234567.1,0081234562,"1,,000,000",10',
    '$header$firstRow$firstRow',
    '${header}10.234567.1,0081234560,1000000000,10',
    '${header}10.234567.1,0081234562,-1,10',
    '${header}10.234567.1,0081234562,1000001,10',
    '${header}10.234567.1,0081234562,1000000000,0',
    '${header}10.234567.1,0081234562,1000000000,61',
    '$header"unterminated',
    '$header"10.234567.1"x,0081234562,1000000000,10',
  ].indexed) {
    test('CSV rejects invalid schema or banking data ${invalid.$1}', () {
      expect(
        () => parseSupporterCsv(
          'x.csv',
          csv(invalid.$2),
          SupporterCatalog(deposits: [], consentVersion: 'x'),
        ),
        throwsFormatException,
      );
    });
  }
  test('CSV actual 100KB limit and file extension enforced', () {
    final catalog = SupporterCatalog(deposits: [], consentVersion: 'x');
    final text = '$header$firstRow';
    final padded = text.padRight(supporterCsvMaximumBytes, '\n');
    expect(parseSupporterCsv('x.csv', csv(padded), catalog).length, 1);
    expect(
      () => parseSupporterCsv('x.csv', csv('$padded\n'), catalog),
      throwsFormatException,
    );
    expect(
      () => parseSupporterCsv('x.xls', csv(text), catalog),
      throwsFormatException,
    );
  });
  test('CSV import atomic, rejects duplicate/self/unknown, routes excessive sum to business sheet', () async {
    final cubit = await ready(
      initial: MockSupporterRepository.deposits.first.number,
    );
    cubit.continueStep();
    Future<void> import(String text) async {
      cubit.applyCsvSelection(
        SelectedDocument(name: 'x.csv', bytes: csv(text)),
        cubit.state.csvReadRequestId,
      );
      await cubit.reviewCsv();
    }

    await import(
      '$header${cubit.state.source!.number},0081234562,1000000000,10',
    );
    expect(cubit.state.importStatus, RequestStatus.failure);
    expect(cubit.state.recipients, isEmpty);
    await import('${header}10.234567.1,0081234562,6000000000,10');
    expect(cubit.state.csvResult, SupporterCsvResult.overLimit);
    expect(cubit.state.recipients, isEmpty);
    cubit.consumeInteraction();
    cubit.applyCsvResult(cubit.state.csvResult);
    expect(cubit.state.effect, SupporterEffect.csvLimit);
    cubit.consumeInteraction();
    cubit.applyCsvLimitResult(true);
    expect(cubit.state.csvBytes, isNull);
    await import('$header${firstRow}10.999999.2,0081234570,1000000000,12');
    expect(cubit.state.importStatus, RequestStatus.failure);
    expect(cubit.state.recipients, isEmpty);
    await import(supporterCsvTemplate);
    expect(cubit.state.totalRial, 2000000000);
    await import('$header$firstRow');
    expect(cubit.state.importStatus, RequestStatus.failure);
    expect(cubit.state.recipients.length, 2);
  });
  test(
    'clear/replacement ignores late real file progress and completion',
    () async {
      final cubit = await ready();
      cubit.requestCsvPicker();
      final old = cubit.state.csvReadRequestId;
      cubit.applyCsvProgress(
        name: 'x.csv',
        size: 100,
        read: 40,
        requestId: old,
      );
      expect(cubit.state.csvProgress, .4);
      expect(cubit.state.canReviewCsv, isFalse);
      cubit.clearCsv();
      cubit.applyCsvProgress(
        name: 'late.csv',
        size: 100,
        read: 90,
        requestId: old,
      );
      cubit.applyCsvSelection(
        SelectedDocument(name: 'late.csv', bytes: supporterTemplateBytes()),
        old,
      );
      expect(cubit.state.csvName, isNull);
      expect(cubit.state.canReviewCsv, isFalse);
      cubit.requestCsvPicker();
      final id = cubit.state.csvReadRequestId;
      cubit.applyCsvSelection(
        SelectedDocument(name: 'template.csv', bytes: supporterTemplateBytes()),
        id,
      );
      expect(cubit.state.csvProgress, 1);
      expect(cubit.state.canReviewCsv, isTrue);
      cubit.requestCsvPicker();
      cubit.applyCsvSelection(null, cubit.state.csvReadRequestId);
      expect(cubit.state.csvName, 'template.csv');
      expect(cubit.state.canReviewCsv, isTrue);
    },
  );
  test('lost submit response retries one idempotent request and report, optional description and retained failure', () async {
    final journal = SubmittedRequestStore();
    final repository = SupporterRepositoryProbe(journal)..loseResponse = true;
    final cubit = await ready(
      repository: repository,
      initial: MockSupporterRepository.deposits.first.number,
    );
    cubit.continueStep();
    await addRecipient(cubit);
    cubit.continueStep();
    cubit.updateTermsAcceptance(true);
    expect(cubit.state.canSubmit, isTrue);
    expect(cubit.state.description, isEmpty);
    await cubit.submitRequest();
    final failure = cubit.state.failure;
    expect(cubit.state.submissionStatus, RequestStatus.failure);
    await cubit.submitRequest();
    expect(repository.submitted.first, repository.submitted.last);
    expect(journal.records.length, 1);
    expect(cubit.state.failure, failure);
    expect(cubit.state.canSubmit, isFalse);
    final result = await MockRequestReportsRepository(
      submittedRequests: journal,
    ).fetchReports();
    expect(
      (result as Success<RequestReportCatalog>).data.reports.any(
        (r) =>
            r.type == ReportRequestType.supporter &&
            r.trackingId == journal.records.single.trackingId,
      ),
      isTrue,
    );
  });
  test('pending requests cannot overspend concurrently, cancellation releases credit', () async {
    final journal = SubmittedRequestStore();
    final repository = SupporterRepositoryProbe(journal);
    SupporterRequest request(String key) => SupporterRequest(
      source: MockSupporterRepository.deposits.first,
      recipients: [
        SupporterRecipient(
          identity: MockSupporterRepository.identities.first,
          amountRial: 4000000000,
          months: 10,
        ),
      ],
      description: '',
      consentVersion: 'demo-supporter-v1',
      idempotencyKey: key,
    );
    final results = await Future.wait([
      repository.submit(request('one')),
      repository.submit(request('two')),
    ]);
    expect(results.whereType<Success<SupporterReceipt>>().length, 1);
    expect(journal.records.length, 1);
    final reserved =
        (await repository.fetchCatalog() as Success<SupporterCatalog>).data;
    expect(reserved.deposits.first.creditRial, 1000000000);
    journal.cancel(journal.records.single.trackingId);
    final released =
        (await repository.fetchCatalog() as Success<SupporterCatalog>).data;
    expect(released.deposits.first.creditRial, 5000000000);
    expect(
      await repository.submit(request('three')),
      isA<Success<SupporterReceipt>>(),
    );
  });

  Future<GoRouter> mount(
    WidgetTester tester,
    SupporterRepositoryProbe repository, {
    Size size = const Size(375, 812),
    double scale = 1,
    bool preselect = true,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    tester.view.padding = const FakeViewPadding(top: 24, bottom: 40);
    tester.view.viewPadding = const FakeViewPadding(top: 24, bottom: 40);
    addTearDown(tester.view.reset);
    await installSupporter(repository);
    final session = RouterSession(true);
    final router = createAppRouter(
      session: session,
      initialLocation: AppRoutes.home,
      homeBuilder: (context) => Scaffold(
        body: AppButton(
          label: 'supporter-entry',
          onPressed: () => ServiceRegistry.openCardService(
            context,
            'loan-introduce',
            initialDepositNumber: preselect
                ? MockSupporterRepository.deposits.first.number
                : null,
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
                .copyWith(textScaler: TextScaler.linear(scale)),
            child: child!,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('supporter-entry'));
    await tester.pumpAndSettle();
    return router;
  }

  Future<void> tap(WidgetTester tester, String text) async {
    final finder = find.text(text).last;
    if (finder.hitTestable().evaluate().isEmpty) {
      await tester.ensureVisible(finder);
    }
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  SupporterCubit screenCubit(WidgetTester tester) =>
      tester.element(find.byType(SupporterContent)).read<SupporterCubit>();
  testWidgets(
    'source dropdown uses existing stepper and moves to recipient entry',
    (tester) async {
      await mount(
        tester,
        SupporterRepositoryProbe(SubmittedRequestStore()),
        preselect: false,
      );
      expect(find.byType(SupporterScreen), findsOneWidget);
      expect(find.byType(AppStepper), findsOneWidget);
      await captureLoan(tester, 'supporter-01-source');
      await tap(tester, S.current.supporterDepositHint);
      await tap(tester, MockSupporterRepository.deposits.first.number);
      await captureLoan(tester, 'supporter-02-selected');
      expect(
        screenCubit(tester).state.source,
        MockSupporterRepository.deposits.first,
      );
      await tap(tester, S.current.depositCreditNext);
      await captureLoan(tester, 'supporter-03-empty-recipients');
      expect(find.text(S.current.supporterManual), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets(
    'manual inquiry, both allocation modes, edit/delete, review details, optional text and receipt reports',
    (tester) async {
      final journal = SubmittedRequestStore();
      await mount(tester, SupporterRepositoryProbe(journal));
      await tap(tester, S.current.depositCreditNext);
      await tap(tester, S.current.supporterManual);
      await captureLoan(tester, 'supporter-04-manual-empty');
      await tester.enterText(find.byType(TextField).at(0), '10.234567.1');
      await tester.enterText(find.byType(TextField).at(1), '0081234562');
      await tester.pumpAndSettle();
      await captureLoan(tester, 'supporter-05-manual-filled');
      await tap(tester, S.current.supporterInquire);
      await captureLoan(tester, 'supporter-06-allocation');
      await tap(tester, S.current.supporterAll);
      await captureLoan(tester, 'supporter-07-all-credit');
      await tap(tester, S.current.supporterSpecified);
      await tap(tester, S.current.supporterSave);
      expect(find.byType(SupporterManualSheet), findsNothing);
      await captureLoan(tester, 'supporter-08-recipient');
      await tester.tap(find.byTooltip(S.current.supporterEdit));
      await tester.pumpAndSettle();
      await captureLoan(tester, 'supporter-09-edit');
      await tap(tester, S.current.supporterCancel);
      await tester.tap(find.byTooltip(S.current.supporterDelete));
      await tester.pumpAndSettle();
      await captureLoan(tester, 'supporter-10-delete');
      await tap(tester, S.current.supporterCancel);
      await tap(tester, S.current.supporterAddNew);
      await tester.enterText(find.byType(TextField).at(0), '10.234567.2');
      await tester.enterText(find.byType(TextField).at(1), '0081234570');
      await tester.pumpAndSettle();
      await tap(tester, S.current.supporterInquire);
      screenCubit(tester).updateMonths(11 / 59);
      await tester.pumpAndSettle();
      await tap(tester, S.current.supporterSave);
      await captureLoan(tester, 'supporter-11-multiple');
      expect(find.byType(SupporterRecipientCard), findsNWidgets(2));
      await tap(tester, S.current.depositCreditContinue);
      await captureLoan(tester, 'supporter-12-review');
      expect(find.byType(AppCheckbox), findsOneWidget);
      await tap(tester, S.current.supporterDetails);
      await captureLoan(tester, 'supporter-13-details');
      expect(find.byType(SupporterRecipientsSheet), findsOneWidget);
      Navigator.of(tester.element(find.byType(SupporterRecipientsSheet))).pop();
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'انتقال اعتبار');
      await tester.pumpAndSettle();
      await tester.tap(find.byType(AppCheckbox));
      await tester.pumpAndSettle();
      await captureLoan(tester, 'supporter-14-accepted');
      await tap(tester, S.current.loanCorrectionSubmit);
      await captureLoan(tester, 'supporter-15-receipt');
      expect(find.byType(LoanServiceResultSheet), findsOneWidget);
      expect(journal.records.length, 1);
      await tap(tester, S.current.depositCreditReports);
      expect(find.byType(RequestReportsScreen), findsOneWidget);
      expect(
        find.text(
          CurrencyFormatter.toPersianDigits(journal.records.single.trackingId),
        ),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets(
    'CSV picker, actual progress, completed review, excessive sum retry and atomic import',
    (tester) async {
      const channel = MethodChannel('pishkhan/csv_documents');
      final selected = Completer<Map<String, Object?>>();
      var bytes = csv('${header}10.234567.1,0081234562,6000000000,10');
      var first = true;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (call) async {
            if (call.method == 'pickCsv') {
              if (first) {
                first = false;
                return selected.future;
              }
              return {'name': 'recipients.csv', 'bytes': bytes};
            }
            return null;
          });
      addTearDown(
        () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(channel, null),
      );
      await mount(tester, SupporterRepositoryProbe(SubmittedRequestStore()));
      await tap(tester, S.current.depositCreditNext);
      await tap(tester, S.current.supporterCsv);
      await captureLoan(tester, 'supporter-csv-01-empty');
      await tester.tap(find.text(S.current.supporterUploadAction));
      await tester.pump();
      final cubit = screenCubit(tester);
      cubit.applyCsvProgress(
        name: 'recipients.csv',
        size: bytes.length,
        read: (bytes.length * .4).round(),
        requestId: cubit.state.csvReadRequestId,
      );
      await tester.pump();
      await captureLoan(tester, 'supporter-csv-02-progress');
      selected.complete({'name': 'recipients.csv', 'bytes': bytes});
      await tester.pumpAndSettle();
      await captureLoan(tester, 'supporter-csv-03-complete');
      await tap(tester, S.current.supporterReviewCsv);
      await captureLoan(tester, 'supporter-csv-04-over-limit');
      expect(find.text(S.current.supporterCsvLimitTitle), findsOneWidget);
      await tap(tester, S.current.supporterRetryCsv);
      expect(find.byType(SupporterCsvSheet), findsOneWidget);
      bytes = supporterTemplateBytes();
      await tap(tester, S.current.supporterUploadAction);
      await tap(tester, S.current.supporterReviewCsv);
      expect(find.byType(SupporterCsvSheet), findsNothing);
      expect(cubit.state.totalRial, 2000000000);
      expect(find.byType(SupporterRecipientCard), findsNWidgets(2));
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets(
    'small screen with larger text and keyboard keeps sheet actions reachable',
    (tester) async {
      await mount(
        tester,
        SupporterRepositoryProbe(SubmittedRequestStore()),
        size: const Size(320, 640),
        scale: 1.3,
      );
      await tap(tester, S.current.depositCreditNext);
      await tap(tester, S.current.supporterManual);
      tester.view.viewInsets = const FakeViewPadding(bottom: 240);
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).at(0), '10.234567.1');
      await tester.enterText(find.byType(TextField).at(1), '0081234562');
      await tester.pumpAndSettle();
      await tap(tester, S.current.supporterInquire);
      await tap(tester, S.current.supporterSave);
      expect(find.byType(SupporterManualSheet), findsNothing);
    },
  );
  testWidgets('pending inquiry/submission block back and repeated taps', (
    tester,
  ) async {
    final repository = SupporterRepositoryProbe(SubmittedRequestStore())
      ..inquiryPending = Completer<void>();
    await mount(tester, repository);
    await tap(tester, S.current.depositCreditNext);
    await tap(tester, S.current.supporterManual);
    await tester.enterText(find.byType(TextField).at(0), '10.234567.1');
    await tester.enterText(find.byType(TextField).at(1), '0081234562');
    await tester.pumpAndSettle();
    await tester.tap(find.text(S.current.supporterInquire));
    await tester.pump();
    await tester.binding.handlePopRoute();
    await tester.pump();
    expect(find.byType(SupporterManualSheet), findsOneWidget);
    repository.inquiryPending!.complete();
    await tester.pumpAndSettle();
    await tap(tester, S.current.supporterSave);
    await tap(tester, S.current.depositCreditContinue);
    await tester.tap(find.byType(AppCheckbox));
    await tester.pumpAndSettle();
    repository.submissionPending = Completer<void>();
    final position = tester.getCenter(
      find.text(S.current.loanCorrectionSubmit),
    );
    await tester.tapAt(position);
    await tester.pump();
    await tester.tapAt(position);
    await tester.binding.handlePopRoute();
    await tester.pump();
    expect(repository.submitted.length, 1);
    expect(find.byType(SupporterScreen), findsOneWidget);
    repository.submissionPending!.complete();
    await tester.pumpAndSettle();
    expect(find.byType(LoanServiceResultSheet), findsOneWidget);
  });
}
