import 'package:pishkhan_mobile/features/loans/presentation/guarantee_documents/widgets/guarantee_documents_content.dart';

import 'dart:async';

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
import 'package:pishkhan_mobile/core/requests/submitted_request_store.dart';
import 'package:pishkhan_mobile/core/result/result.dart';
import 'package:pishkhan_mobile/core/router/app_router.dart';
import 'package:pishkhan_mobile/core/router/app_routes.dart';
import 'package:pishkhan_mobile/core/router/router_session.dart';
import 'package:pishkhan_mobile/features/loans/data/repositories/mock_guarantee_documents_repository.dart';
import 'package:pishkhan_mobile/features/loans/domain/entities/guarantee_document.dart';
import 'package:pishkhan_mobile/features/loans/domain/repositories/guarantee_documents_repository.dart';
import 'package:pishkhan_mobile/features/loans/presentation/guarantee_documents/cubit/guarantee_documents_cubit.dart';
import 'package:pishkhan_mobile/features/loans/presentation/guarantee_documents/screens/guarantee_documents_screen.dart';
import 'package:pishkhan_mobile/features/loans/presentation/guarantee_documents/widgets/guarantee_document_card.dart';
import 'package:pishkhan_mobile/features/loans/presentation/guarantee_documents/widgets/guarantee_document_tabs.dart';
import 'package:pishkhan_mobile/features/loans/presentation/guarantee_documents/widgets/guarantee_manual_sheet.dart';
import 'package:pishkhan_mobile/features/loans/presentation/shared/widgets/loan_service_result_sheet.dart';
import 'package:pishkhan_mobile/features/requests/data/repositories/mock_request_reports_repository.dart';
import 'package:pishkhan_mobile/features/requests/domain/entities/request_report.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import 'loan_preview_support.dart';

class DocumentsRepository extends MockGuaranteeDocumentsRepository {
  DocumentsRepository(super.requests, {super.readyCount, super.now})
    : super(delay: Duration.zero);
  int fetchCount = 0;
  bool failCatalog = false;
  bool loseResponse = false;
  Completer<void>? holdInquiry;
  Completer<void>? holdSubmission;
  final inquiries = <(GuaranteeDocumentType, String)>[];
  final inputs = <GuaranteeReturnRequest>[];
  @override
  Future<Result<GuaranteeDocumentCatalog>> fetchCatalog() async {
    fetchCount++;
    if (failCatalog) {
      throw StateError('offline');
    }
    return await super.fetchCatalog();
  }

  @override
  Future<Result<GuaranteeDocumentInquiry>> inquire(
    GuaranteeDocumentType type,
    String identifier,
  ) async {
    inquiries.add((type, identifier));
    await holdInquiry?.future;
    return await super.inquire(type, identifier);
  }

  @override
  Future<Result<GuaranteeReturnReceipt>> submit(
    GuaranteeReturnRequest request,
  ) async {
    inputs.add(request);
    await holdSubmission?.future;
    final result = await super.submit(request);
    if (loseResponse) {
      loseResponse = false;
      throw StateError('response lost after commit');
    }
    return result;
  }
}

Future<void> installDocuments(DocumentsRepository repository) async {
  await getIt.reset();
  configureDependencies();
  await getIt.unregister<SubmittedRequestStore>();
  getIt.registerSingleton<SubmittedRequestStore>(repository.requests);
  await getIt.unregister<GuaranteeDocumentsRepository>();
  getIt.registerSingleton<GuaranteeDocumentsRepository>(repository);
}

void main() {
  setUpAll(() async {
    await loadLoanFonts();
    await S.load(const Locale('fa'));
  });
  tearDown(() => getIt.reset());
  Future<GuaranteeDocumentsCubit> ready(DocumentsRepository repository) async {
    await installDocuments(repository);
    final cubit = GuaranteeDocumentsCubit();
    addTearDown(cubit.close);
    await cubit.fetchDocuments();
    return cubit;
  }

  test(
    'tabs use one catalog and preserve ready selection and consent',
    () async {
      final repository = DocumentsRepository(SubmittedRequestStore());
      final cubit = await ready(repository);
      cubit.toggleDocument(cubit.state.catalog!.ready.first);
      cubit.updateTermsAcceptance(true);
      cubit.selectTab(GuaranteeDocumentTab.active);
      expect(cubit.state.showFooter, isFalse);
      expect(
        cubit.state.visibleDocuments.every(
          (document) => document.status == GuaranteeDocumentStatus.inUse,
        ),
        isTrue,
      );
      cubit.selectTab(GuaranteeDocumentTab.history);
      expect(
        cubit.state.visibleDocuments.map((document) => document.status).toSet(),
        GuaranteeDocumentStatus.values.toSet(),
      );
      cubit.selectTab(GuaranteeDocumentTab.ready);
      expect(cubit.state.selectedDocuments, hasLength(1));
      expect(cubit.state.canSubmit, isTrue);
      expect(repository.fetchCount, 1);
      cubit.requestDetails(cubit.state.catalog!.ready.last);
      expect(
        cubit.state.selectedDocuments.single,
        cubit.state.catalog!.ready.first,
      );
    },
  );
  test(
    'multiple selection and terms gate one canonical batch, replay and reports',
    () async {
      final journal = SubmittedRequestStore();
      final repository = DocumentsRepository(journal)..loseResponse = true;
      final cubit = await ready(repository);
      cubit.toggleDocument(cubit.state.catalog!.ready.last);
      expect(cubit.state.canSubmit, isFalse);
      cubit.toggleDocument(cubit.state.catalog!.ready.first);
      cubit.updateTermsAcceptance(true);
      await cubit.submitSelectedDocuments();
      expect(cubit.state.submissionStatus, RequestStatus.failure);
      final failure = cubit.state.failure;
      await cubit.submitSelectedDocuments();
      expect(repository.inputs.first, repository.inputs.last);
      expect(journal.records, hasLength(1));
      expect(journal.records.single.itemIds, hasLength(2));
      expect(cubit.state.failure, failure);
      expect(cubit.state.effect, GuaranteeDocumentsEffect.receipt);
      expect(cubit.state.canSubmit, isFalse);
      final reports = MockRequestReportsRepository(submittedRequests: journal);
      final reportCatalog =
          (await reports.fetchReports() as Success<RequestReportCatalog>).data;
      final report = reportCatalog.reports.firstWhere(
        (item) => item.trackingId == cubit.state.receipt!.trackingId,
      );
      expect(report.type, ReportRequestType.guaranteeReturn);
      final pending =
          (await repository.fetchCatalog() as Success<GuaranteeDocumentCatalog>)
              .data;
      expect(pending.ready, isEmpty);
      expect(
        pending.history
            .where((doc) => journal.records.single.itemIds.contains(doc.id))
            .every((doc) => doc.status == GuaranteeDocumentStatus.underReview),
        isTrue,
      );
      await reports.cancelRequest(
        trackingId: report.trackingId,
        idempotencyKey: 'cancel-guarantee',
      );
      expect(
        (await repository.fetchCatalog() as Success<GuaranteeDocumentCatalog>)
            .data
            .ready,
        hasLength(2),
      );
    },
  );
  test('manual inquiry, edit and new inquiry require renewed consent and a new identity', () async {
    final repository = DocumentsRepository(SubmittedRequestStore())
      ..loseResponse = true;
    final cubit = await ready(repository);
    cubit.updateIdentifier('123');
    expect(cubit.state.canInquire, isFalse);
    cubit.validateIdentifier();
    expect(cubit.state.isIdentifierError, isTrue);
    cubit.updateIdentifier('1234567890123456');
    expect(cubit.state.isIdentifierError, isFalse);
    await cubit.inquireDocument();
    expect(cubit.state.manualStep, GuaranteeManualStep.review);
    cubit.updateManualTermsAcceptance(true);
    await cubit.submitManualDocument();
    expect(cubit.state.submissionStatus, RequestStatus.failure);
    cubit.editManualDocument();
    cubit.updateIdentifier('6234567890123456');
    await cubit.inquireDocument();
    expect(cubit.state.manualTermsAccepted, isFalse);
    expect(cubit.state.canSubmitManual, isFalse);
    cubit.updateManualTermsAcceptance(true);
    await cubit.submitManualDocument();
    expect(
      repository.inputs.first.idempotencyKey,
      isNot(repository.inputs.last.idempotencyKey),
    );
    expect(cubit.state.effect, GuaranteeDocumentsEffect.manualSubmitted);
    cubit.consumeInteraction();
    cubit.applyManualResult(GuaranteeManualResult.submitted);
    expect(cubit.state.effect, GuaranteeDocumentsEffect.receipt);
  });
  test(
    'manual replay after lost response keeps the inquiry token and key',
    () async {
      final repository = DocumentsRepository(SubmittedRequestStore())
        ..loseResponse = true;
      final cubit = await ready(repository);
      cubit.updateIdentifier('6234567890123456');
      await cubit.inquireDocument();
      cubit.updateManualTermsAcceptance(true);
      await cubit.submitManualDocument();
      await cubit.submitManualDocument();
      expect(repository.inputs.first, repository.inputs.last);
      expect(repository.requests.records, hasLength(1));
    },
  );
  test('active, returned and already requested documents cannot be manually returned', () async {
    final cubit = await ready(DocumentsRepository(SubmittedRequestStore()));
    for (final number in [
      '2234567890123456',
      '4234567890123456',
      '3234567890123456',
    ]) {
      cubit.editManualDocument();
      cubit.updateIdentifier(number);
      await cubit.inquireDocument();
      cubit.updateManualTermsAcceptance(true);
      expect(cubit.state.isManualReturnable, isFalse);
      expect(cubit.state.canSubmitManual, isFalse);
    }
  });
  test('digital note uses its existing syntax and preserves document type in inquiry', () async {
    final repository = DocumentsRepository(SubmittedRequestStore());
    final cubit = await ready(repository);
    cubit.updateIdentifier('12345678');
    expect(cubit.state.canInquire, isFalse);
    cubit.selectManualType(GuaranteeDocumentType.digitalNote);
    expect(cubit.state.canInquire, isTrue);
    await cubit.inquireDocument();
    expect(repository.inquiries.single, (
      GuaranteeDocumentType.digitalNote,
      '12345678',
    ));
    expect(
      cubit.state.inquiry!.document.type,
      GuaranteeDocumentType.digitalNote,
    );
  });
  test('expired or forged inquiry, active documents, stale terms and duplicate IDs are rejected', () async {
    var clock = DateTime.utc(2026, 11, 29);
    final repository = DocumentsRepository(
      SubmittedRequestStore(),
      now: () => clock,
    );
    final catalog =
        (await repository.fetchCatalog() as Success<GuaranteeDocumentCatalog>)
            .data;
    final inquiry = (await repository.inquire(
      GuaranteeDocumentType.electronicCheque,
      '6234567890123456',
    ) as Success<GuaranteeDocumentInquiry>).data;
    GuaranteeReturnRequest manual(
      String key,
      String token,
      GuaranteeDocument document,
    ) => GuaranteeReturnRequest(
      documents: [document],
      consentVersion: catalog.consentVersion,
      source: GuaranteeReturnSource.manual,
      inquiryToken: token,
      idempotencyKey: key,
    );
    expect(
      await repository.submit(manual('forged', 'missing', inquiry.document)),
      isA<Err<GuaranteeReturnReceipt>>(),
    );
    clock = clock.add(const Duration(minutes: 6));
    expect(
      await repository.submit(
        manual('expired', inquiry.token, inquiry.document),
      ),
      isA<Err<GuaranteeReturnReceipt>>(),
    );
    GuaranteeReturnRequest listed(
      List<GuaranteeDocument> docs,
      String key,
      String version,
    ) => GuaranteeReturnRequest(
      documents: docs,
      consentVersion: version,
      source: GuaranteeReturnSource.list,
      idempotencyKey: key,
    );
    expect(
      await repository.submit(
        listed(catalog.active, 'active', catalog.consentVersion),
      ),
      isA<Err<GuaranteeReturnReceipt>>(),
    );
    expect(
      await repository.submit(
        listed(
          [catalog.ready.first, catalog.ready.first],
          'duplicate',
          catalog.consentVersion,
        ),
      ),
      isA<Err<GuaranteeReturnReceipt>>(),
    );
    expect(
      await repository.submit(listed(catalog.ready, 'stale', 'old')),
      isA<Err<GuaranteeReturnReceipt>>(),
    );
    expect(
      await repository.submit(
        listed(catalog.ready, 'valid', catalog.consentVersion),
      ),
      isA<Success<GuaranteeReturnReceipt>>(),
    );
    expect(
      await repository.submit(
        listed([catalog.ready.first], 'valid', catalog.consentVersion),
      ),
      isA<Err<GuaranteeReturnReceipt>>(),
    );
  });
  test('retrying the same catalog failure retains feedback and independent effects still execute', () async {
    final repository = DocumentsRepository(SubmittedRequestStore())
      ..failCatalog = true;
    final cubit = await ready(repository);
    final message = cubit.state.message;
    await cubit.fetchDocuments();
    expect(cubit.state.catalogStatus, RequestStatus.failure);
    expect(cubit.state.message, message);
    cubit.requestHelp();
    expect(cubit.state.effect, GuaranteeDocumentsEffect.help);
    cubit.consumeInteraction();
    repository.failCatalog = false;
    await cubit.fetchDocuments();
    expect(cubit.state.catalogStatus, RequestStatus.success);
    cubit.requestTerms();
    expect(cubit.state.effect, GuaranteeDocumentsEffect.termsUnavailable);
  });

  Future<GoRouter> mount(
    WidgetTester tester,
    DocumentsRepository repository, {
    Size size = const Size(375, 812),
    double scale = 1,
    bool dashboard = false,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    tester.view.padding = const FakeViewPadding(top: 24, bottom: 40);
    tester.view.viewPadding = const FakeViewPadding(top: 24, bottom: 40);
    addTearDown(tester.view.reset);
    await installDocuments(repository);
    final session = RouterSession(true);
    final router = createAppRouter(
      session: session,
      initialLocation: AppRoutes.home,
      homeBuilder: dashboard
          ? null
          : (context) => Scaffold(
              body: AppButton(
                label: 'documents-entry',
                onPressed: () => ServiceRegistry.openCardService(
                  context,
                  'loan-guarantee-documents',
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
            data: MediaQuery.of(context).copyWith(
              textScaler: TextScaler.linear(scale),
              disableAnimations: true,
            ),
            child: child!,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    if (!dashboard) {
      await tester.tap(find.text('documents-entry'));
      await tester.pumpAndSettle();
    }
    return router;
  }

  Future<void> openManual(WidgetTester tester) async {
    if (find
        .text(S.current.guaranteeManualAction)
        .hitTestable()
        .evaluate()
        .isEmpty) {
      await tester.scrollUntilVisible(
        find.text(S.current.guaranteeManualAction),
        200,
        scrollable: find
            .descendant(
              of: find.byType(GuaranteeDocumentsContent),
              matching: find.byType(Scrollable),
            )
            .first,
      );
    }
    await tester.pumpAndSettle();
    await tester.tap(find.text(S.current.guaranteeManualAction));
    await tester.pumpAndSettle();
  }

  testWidgets(
    'empty and all manual stages, edit, renewed consent, receipt and actual reports',
    (tester) async {
      final repository = DocumentsRepository(
        SubmittedRequestStore(),
        readyCount: 0,
      );
      final router = await mount(tester, repository);
      expect(find.text(S.current.guaranteeEmpty), findsOneWidget);
      expect(find.text(S.current.loanCorrectionSubmit), findsNothing);
      await captureLoan(tester, 'guarantee_empty');
      await openManual(tester);
      await captureLoan(tester, 'guarantee_manual_empty');
      await tester.enterText(find.byType(TextField), '۱۲۳۴۵۶۷۸۹۰۱۲۳۴۵۶');
      await tester.pumpAndSettle();
      await captureLoan(tester, 'guarantee_manual_filled');
      await tester.tap(find.text(S.current.guaranteeInquire));
      await tester.pumpAndSettle();
      expect(repository.inquiries.single.$2, '1234567890123456');
      await captureLoan(tester, 'guarantee_manual_review');
      await tester.tap(find.byTooltip(S.current.guaranteeEdit));
      await tester.pumpAndSettle();
      await captureLoan(tester, 'guarantee_manual_edit');
      await tester.tap(find.byTooltip(S.current.guaranteeClearIdentifier));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), '1234567890123456');
      await tester.pumpAndSettle();
      await captureLoan(tester, 'guarantee_manual_refilled');
      await tester.tap(find.text(S.current.guaranteeInquire));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(AppCheckbox));
      await tester.pumpAndSettle();
      await captureLoan(tester, 'guarantee_manual_accepted');
      await tester.tap(find.text(S.current.guaranteeSubmitManual));
      await tester.pumpAndSettle();
      expect(find.byType(GuaranteeManualSheet), findsNothing);
      expect(find.byType(LoanServiceResultSheet), findsOneWidget);
      await captureLoan(tester, 'guarantee_manual_receipt');
      String? copied;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'Clipboard.setData') {
            copied = (call.arguments as Map)['text'] as String;
          }
          return null;
        },
      );
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform,
          null,
        ),
      );
      await tester.tap(find.byTooltip(S.current.loanDeferralCopy));
      await tester.pumpAndSettle();
      expect(copied, repository.requests.records.single.trackingId);
      await tester.tap(find.text(S.current.guaranteeReports));
      await tester.pumpAndSettle();
      expect(
        router.routeInformationProvider.value.uri.path,
        AppRoutes.requestReports,
      );
      expect(
        find.textContaining(
          CurrencyFormatter.toPersianDigits(
            repository.requests.records.single.trackingId,
          ),
        ),
        findsWidgets,
      );
    },
  );
  testWidgets('multiple ready documents, select both and submit one batch', (
    tester,
  ) async {
    final repository = DocumentsRepository(SubmittedRequestStore());
    final router = await mount(tester, repository);
    await captureLoan(tester, 'guarantee_ready');
    await tester.tap(find.byType(GuaranteeDocumentCard).first);
    await tester.tap(find.byType(GuaranteeDocumentCard).last);
    await tester.tap(find.byType(AppCheckbox).last);
    await tester.pumpAndSettle();
    await captureLoan(tester, 'guarantee_selected');
    await tester.tap(find.text(S.current.loanCorrectionSubmit));
    await tester.pumpAndSettle();
    expect(repository.inputs.single.documents, hasLength(2));
    await captureLoan(tester, 'guarantee_list_receipt');
    router.pop();
    await tester.pumpAndSettle();
    expect(router.routeInformationProvider.value.uri.path, AppRoutes.home);
  });
  testWidgets(
    'active and history tabs are read-only; fixed tabs reset scrolling and preserve ready selection',
    (tester) async {
      final repository = DocumentsRepository(SubmittedRequestStore());
      await mount(tester, repository, size: const Size(375, 914));
      await tester.tap(find.text(S.current.guaranteeActiveTab));
      await tester.pumpAndSettle();
      expect(find.text(S.current.loanCorrectionSubmit), findsNothing);
      expect(find.byType(AppCheckbox), findsNothing);
      await tester.tap(find.byType(GuaranteeDocumentCard).first);
      await tester.pumpAndSettle();
      final cubit = tester
          .element(find.byType(GuaranteeDocumentCard).first)
          .read<GuaranteeDocumentsCubit>();
      expect(cubit.state.selectedDocuments, isEmpty);
      await captureLoan(tester, 'guarantee_active');
      await tester.tap(find.text(S.current.guaranteeHistoryTab));
      await tester.pumpAndSettle();
      await captureLoan(tester, 'guarantee_history');
      expect(find.byType(GuaranteeDocumentCard), findsNWidgets(5));
      await tester.drag(find.byType(ListView).first, const Offset(0, -500));
      await tester.pumpAndSettle();
      await tester.tap(find.text(S.current.guaranteeReadyTab));
      await tester.pumpAndSettle();
      expect(
        find.text(S.current.guaranteeReadyIntro).hitTestable(),
        findsOneWidget,
      );
      expect(repository.fetchCount, 1);
    },
  );
  testWidgets(
    'pending inquiry and submission block close, back, edits and duplicate taps',
    (tester) async {
      final repository =
          DocumentsRepository(SubmittedRequestStore(), readyCount: 0)
            ..holdInquiry = Completer<void>()
            ..holdSubmission = Completer<void>();
      await mount(tester, repository);
      await openManual(tester);
      await tester.enterText(find.byType(TextField), '1234567890123456');
      await tester.pumpAndSettle();
      final queryPoint = tester.getCenter(
        find.text(S.current.guaranteeInquire),
      );
      await tester.tapAt(queryPoint);
      await tester.pump();
      await tester.tapAt(queryPoint);
      await tester.binding.handlePopRoute();
      await tester.tapAt(const Offset(10, 150));
      await tester.pump();
      expect(find.byType(GuaranteeManualSheet), findsOneWidget);
      expect(repository.inquiries, hasLength(1));
      repository.holdInquiry!.complete();
      await tester.pumpAndSettle();
      await tester.tap(find.byType(AppCheckbox));
      await tester.pumpAndSettle();
      final submitPoint = tester.getCenter(
        find.text(S.current.guaranteeSubmitManual),
      );
      await tester.tapAt(submitPoint);
      await tester.pump();
      await tester.tapAt(submitPoint);
      await tester.binding.handlePopRoute();
      await tester.tapAt(const Offset(10, 150));
      await tester.pump();
      expect(find.byType(GuaranteeManualSheet), findsOneWidget);
      expect(repository.inputs, hasLength(1));
      repository.holdSubmission!.complete();
      await tester.pumpAndSettle();
      expect(find.byType(LoanServiceResultSheet), findsOneWidget);
    },
  );
  testWidgets(
    'catalog failure retries and compact enlarged manual form remains reachable with keyboard',
    (tester) async {
      final repository = DocumentsRepository(SubmittedRequestStore())
        ..failCatalog = true;
      await mount(tester, repository, size: const Size(320, 812), scale: 1.5);
      repository.failCatalog = false;
      await tester.tap(find.text(S.current.loanDeferralRetry));
      await tester.pumpAndSettle();
      await openManual(tester);
      tester.view.viewInsets = const FakeViewPadding(bottom: 250);
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), '1234567890123456');
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text(S.current.guaranteeInquire));
      await tester.tap(find.text(S.current.guaranteeInquire));
      await tester.pumpAndSettle();
      tester.view.viewInsets = const FakeViewPadding();
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text(S.current.guaranteeSubmitManual));
      expect(find.text(S.current.guaranteeSubmitManual), findsOneWidget);
    },
  );
  testWidgets(
    'loan catalog exposes the new service and opens its provider-owned flow',
    (tester) async {
      await mount(
        tester,
        DocumentsRepository(SubmittedRequestStore()),
        dashboard: true,
        size: const Size(390, 844),
      );
      await tester.tap(find.byKey(const Key('dashboard_menu_button')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('app_drawer_item_loans')));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text(S.current.guaranteeTitle));
      await tester.tap(find.text(S.current.guaranteeTitle));
      await tester.pumpAndSettle();
      expect(find.byType(GuaranteeDocumentsScreen), findsOneWidget);
      expect(find.byType(GuaranteeDocumentTabs), findsOneWidget);
    },
  );
}
