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
import 'package:pishkhan_mobile/core/result/result.dart';
import 'package:pishkhan_mobile/core/router/app_router.dart';
import 'package:pishkhan_mobile/core/router/app_routes.dart';
import 'package:pishkhan_mobile/core/router/router_session.dart';
import 'package:pishkhan_mobile/features/loans/data/repositories/mock_support_reports_repository.dart';
import 'package:pishkhan_mobile/features/loans/domain/entities/support_report.dart';
import 'package:pishkhan_mobile/features/loans/domain/repositories/support_reports_repository.dart';
import 'package:pishkhan_mobile/features/loans/presentation/support_reports/cubit/support_reports_cubit.dart';
import 'package:pishkhan_mobile/features/loans/presentation/support_reports/screens/support_reports_screen.dart';
import 'package:pishkhan_mobile/features/loans/presentation/support_reports/widgets/support_report_card.dart';
import 'package:pishkhan_mobile/features/loans/presentation/support_reports/widgets/support_report_return_sheet.dart';
import 'package:pishkhan_mobile/features/loans/presentation/support_reports/widgets/support_reports_list.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import 'loan_preview_support.dart';

final bankTime = DateTime.utc(2026, 5, 3, 9, 2);

class SupportReportsProbe extends MockSupportReportsRepository {
  SupportReportsProbe() : super(delay: Duration.zero, now: () => bankTime);
  bool empty = false;
  bool failFetch = false;
  bool failReturn = false;
  bool loseResponse = false;
  SupportReport? reply;
  int fetches = 0;
  Completer<void>? pendingReturn;
  final requests = <SupportReturnRequest>[];
  @override
  Future<Result<SupportReportCatalog>> fetchReports() async {
    fetches++;
    if (failFetch) {
      throw StateError('offline');
    }
    final result = await super.fetchReports();
    final catalog = (result as Success<SupportReportCatalog>).data;
    return empty
        ? Success(
            SupportReportCatalog(
              reports: [],
              bankTime: catalog.bankTime,
              eligibleSince: catalog.eligibleSince,
              eligibleUntil: catalog.eligibleUntil,
            ),
          )
        : result;
  }

  @override
  Future<Result<SupportReport>> returnSupport(
    SupportReturnRequest request,
  ) async {
    requests.add(request);
    await pendingReturn?.future;
    if (failReturn) {
      throw StateError('offline');
    }
    if (reply != null) {
      return Success(reply!);
    }
    final result = await super.returnSupport(request);
    if (loseResponse) {
      loseResponse = false;
      throw StateError('response-lost');
    }
    return result;
  }
}

Future<void> installSupportReports(SupportReportsProbe repository) async {
  configureDependencies();
  await getIt.unregister<SupportReportsRepository>();
  getIt.registerSingleton<SupportReportsRepository>(repository);
}

SupportReport sampleReport({
  String id = 'test',
  SupportReportDirection direction = SupportReportDirection.received,
  DateTime? date,
  int amount = 50000000,
  bool canReturn = true,
  SupportReportStatus status = SupportReportStatus.active,
}) => SupportReport(
  id: id,
  direction: direction,
  counterpartyName: 'علی راد',
  myDeposit: '10.12345678.1',
  otherDeposit: '10.87654321.4',
  amountRial: amount,
  months: 10,
  transferredAt: date ?? bankTime.subtract(const Duration(days: 1)),
  status: status,
  canReturn: canReturn,
);

void main() {
  setUpAll(() async {
    await loadLoanFonts();
    await S.load(const Locale('fa'));
  });
  tearDown(() => getIt.reset());
  Future<SupportReportsCubit> ready(SupportReportsProbe repository) async {
    await installSupportReports(repository);
    final cubit = SupportReportsCubit();
    addTearDown(cubit.close);
    await cubit.fetchReports();
    return cubit;
  }

  test('filter uses supplied bank bounds inclusively, excludes recent/old/future, sorts each direction', () {
    final start = bankTime.subtract(const Duration(days: 90));
    final end = bankTime.subtract(const Duration(hours: 3));
    final catalog = SupportReportCatalog(
      bankTime: bankTime,
      eligibleSince: start,
      eligibleUntil: end,
      reports: [
        sampleReport(
          id: 'old',
          date: start.subtract(const Duration(microseconds: 1)),
        ),
        sampleReport(id: 'start', date: start),
        sampleReport(id: 'end', date: end),
        sampleReport(
          id: 'recent',
          date: end.add(const Duration(microseconds: 1)),
        ),
        sampleReport(
          id: 'future',
          date: bankTime.add(const Duration(hours: 1)),
        ),
        sampleReport(id: 'sent', direction: SupportReportDirection.sent),
      ],
    );
    expect(
      visibleSupportReports(
        catalog,
        SupportReportDirection.received,
      ).map((r) => r.id),
      ['end', 'start'],
    );
    expect(
      visibleSupportReports(catalog, SupportReportDirection.sent).single.id,
      'sent',
    );
  });
  test(
    'switching tabs is local and refresh preserves selected direction',
    () async {
      final repository = SupportReportsProbe();
      final cubit = await ready(repository);
      expect(cubit.state.visibleReports.length, 2);
      expect(cubit.state.tab, SupportReportDirection.received);
      cubit.selectTab(SupportReportDirection.sent);
      expect(repository.fetches, 1);
      expect(
        cubit.state.visibleReports.every(
          (r) => r.direction == SupportReportDirection.sent && !r.canReturn,
        ),
        isTrue,
      );
      await cubit.fetchReports();
      expect(cubit.state.tab, SupportReportDirection.sent);
      expect(repository.fetches, 2);
    },
  );
  test('opening a confirmation never returns credit; success updates only the matching row and survives refresh', () async {
    final repository = SupportReportsProbe();
    final cubit = await ready(repository);
    final first = cubit.state.visibleReports.first;
    final second = cubit.state.visibleReports.last;
    cubit.requestReturn(first);
    cubit.consumeInteraction();
    expect(repository.requests, isEmpty);
    await cubit.submitReturn();
    expect(cubit.state.canConfirmReturn, isFalse);
    expect(cubit.state.effect, SupportReportsEffect.closeConfirmation);
    expect(
      cubit.state.visibleReports.first.status,
      SupportReportStatus.returned,
    );
    expect(cubit.state.visibleReports.first.canReturn, isFalse);
    expect(cubit.state.visibleReports.last, second);
    expect(repository.requests.single.report, first);
    await cubit.fetchReports();
    expect(
      cubit.state.visibleReports.first.status,
      SupportReportStatus.returned,
    );
    cubit.selectTab(SupportReportDirection.sent);
    cubit.selectTab(SupportReportDirection.received);
    expect(
      cubit.state.visibleReports.first.status,
      SupportReportStatus.returned,
    );
  });
  test('lost response retries the same idempotent request; next recipient receives a distinct key', () async {
    final repository = SupportReportsProbe()..loseResponse = true;
    final cubit = await ready(repository);
    cubit.requestReturn(cubit.state.visibleReports.first);
    cubit.consumeInteraction();
    await cubit.submitReturn();
    final message = cubit.state.message;
    expect(cubit.state.returnStatus, RequestStatus.failure);
    expect(cubit.state.visibleReports.first.status, SupportReportStatus.active);
    await cubit.submitReturn();
    expect(repository.requests[0], repository.requests[1]);
    expect(cubit.state.message, message);
    expect(cubit.state.effect, SupportReportsEffect.closeConfirmation);
    cubit.consumeInteraction();
    cubit.requestReturn(cubit.state.visibleReports.last);
    cubit.consumeInteraction();
    await cubit.submitReturn();
    expect(
      repository.requests.last.idempotencyKey,
      isNot(repository.requests.first.idempotencyKey),
    );
    expect(
      cubit.state.visibleReports.every(
        (r) => r.status == SupportReportStatus.returned,
      ),
      isTrue,
    );
  });
  test('repeated failure uses terminal status transitions, retry success retains old message and effects work', () async {
    final repository = SupportReportsProbe()..failReturn = true;
    final cubit = await ready(repository);
    cubit.requestReturn(cubit.state.visibleReports.first);
    cubit.consumeInteraction();
    await cubit.submitReturn();
    final message = cubit.state.message;
    final statuses = <RequestStatus>[];
    final subscription = cubit.stream.listen(
      (s) => statuses.add(s.returnStatus),
    );
    await cubit.submitReturn();
    await Future<void>.delayed(Duration.zero);
    expect(statuses, [RequestStatus.loading, RequestStatus.failure]);
    expect(cubit.state.message, message);
    expect(cubit.state.catalogStatus, RequestStatus.success);
    expect(cubit.state.canConfirmReturn, isTrue);
    cubit.requestHelp();
    expect(cubit.state.effect, SupportReportsEffect.help);
    cubit.consumeInteraction();
    repository.failReturn = false;
    await cubit.submitReturn();
    expect(cubit.state.message, message);
    expect(cubit.state.effect, SupportReportsEffect.closeConfirmation);
    await subscription.cancel();
  });
  test('catalog failures retain selected direction and recover without changing return status', () async {
    final repository = SupportReportsProbe();
    final cubit = await ready(repository);
    cubit.selectTab(SupportReportDirection.sent);
    repository.failFetch = true;
    await cubit.fetchReports();
    expect(cubit.state.catalogStatus, RequestStatus.failure);
    expect(cubit.state.returnStatus, RequestStatus.initial);
    final message = cubit.state.message;
    repository.failFetch = false;
    await cubit.fetchReports();
    expect(cubit.state.tab, SupportReportDirection.sent);
    expect(cubit.state.message, message);
  });
  test('server rejects outgoing returns, altered amounts, expired credit, stale and reused-key altered snapshots', () async {
    var now = bankTime;
    final repository = MockSupportReportsRepository(
      delay: Duration.zero,
      now: () => now,
    );
    final catalog =
        (await repository.fetchReports() as Success<SupportReportCatalog>).data;
    SupportReturnRequest request(SupportReport report, String key) =>
        SupportReturnRequest(report: report, idempotencyKey: key);
    expect(
      await repository.returnSupport(request(catalog.reports[2], 'outgoing')),
      isA<Err<SupportReport>>(),
    );
    final original = catalog.reports.first;
    expect(
      await repository.returnSupport(
        request(sampleReport(id: original.id, amount: 99999999), 'altered'),
      ),
      isA<Err<SupportReport>>(),
    );
    final returned = await repository.returnSupport(request(original, 'one'));
    expect(returned, isA<Success<SupportReport>>());
    expect(
      await repository.returnSupport(request(original, 'two')),
      isA<Err<SupportReport>>(),
    );
    expect(
      await repository.returnSupport(request(catalog.reports[1], 'one')),
      isA<Err<SupportReport>>(),
    );
    now = bankTime.add(const Duration(days: 91));
    expect(
      await repository.returnSupport(request(catalog.reports[1], 'expired')),
      isA<Err<SupportReport>>(),
    );
    final retry = await repository.returnSupport(
      request(original, 'one'),
    ) as Success<SupportReport>;
    expect(retry.data, (returned as Success<SupportReport>).data);
  });
  test(
    'mismatched return response never marks a different credit returned',
    () async {
      final repository = SupportReportsProbe()
        ..reply = sampleReport(
          id: 'wrong-id',
          status: SupportReportStatus.returned,
          canReturn: false,
        );
      final cubit = await ready(repository);
      final original = cubit.state.visibleReports.first;
      cubit.requestReturn(original);
      cubit.consumeInteraction();
      await cubit.submitReturn();
      expect(cubit.state.returnStatus, RequestStatus.failure);
      expect(cubit.state.visibleReports.first, original);
      expect(
        cubit.state.failure!.code,
        'support-report.return.identity_changed',
      );
    },
  );
  test('concurrent requests cannot return the same credit twice and re-entry retains result', () async {
    final repository = MockSupportReportsRepository(
      delay: Duration.zero,
      now: () => bankTime,
    );
    final catalog =
        (await repository.fetchReports() as Success<SupportReportCatalog>).data;
    final results = await Future.wait([
      for (final key in ['first', 'second'])
        repository.returnSupport(
          SupportReturnRequest(
            report: catalog.reports.first,
            idempotencyKey: key,
          ),
        ),
    ]);
    expect(results.whereType<Success<SupportReport>>().length, 1);
    final refreshed =
        (await repository.fetchReports() as Success<SupportReportCatalog>).data;
    expect(refreshed.reports.first.status, SupportReportStatus.returned);
  });

  Future<GoRouter> mount(
    WidgetTester tester,
    SupportReportsProbe repository, {
    Size size = const Size(375, 812),
    double scale = 1,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    tester.view.padding = const FakeViewPadding(top: 24, bottom: 40);
    tester.view.viewPadding = const FakeViewPadding(top: 24, bottom: 40);
    addTearDown(tester.view.reset);
    await installSupportReports(repository);
    final session = RouterSession(true);
    final router = createAppRouter(
      session: session,
      initialLocation: AppRoutes.home,
      homeBuilder: (context) => Scaffold(
        body: AppButton(
          label: 'reports-entry',
          onPressed: () =>
              ServiceRegistry.openCardService(context, 'loan-report'),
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
    await tester.tap(find.text('reports-entry'));
    await tester.pumpAndSettle();
    return router;
  }

  Future<void> tap(WidgetTester tester, String text) async {
    final finder = find.text(text).first;
    if (finder.hitTestable().evaluate().isEmpty) {
      await tester.ensureVisible(finder);
    }
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  SupportReportsCubit cubit(WidgetTester tester) => tester
      .element(find.byType(SupportReportsList))
      .read<SupportReportsCubit>();
  testWidgets(
    'both empty designs use existing illustration and keep correct tab after refresh',
    (tester) async {
      final repository = SupportReportsProbe()..empty = true;
      await mount(tester, repository);
      expect(find.text(S.current.supportReportsReceivedEmpty), findsOneWidget);
      await captureLoan(tester, 'support-reports-01-received-empty');
      await tap(tester, S.current.supportReportsSent);
      expect(find.text(S.current.supportReportsSentEmpty), findsOneWidget);
      await captureLoan(tester, 'support-reports-05-sent-empty');
      await tester.drag(find.byType(ListView), const Offset(0, 350));
      await tester.pumpAndSettle();
      expect(repository.fetches, 2);
      expect(cubit(tester).state.tab, SupportReportDirection.sent);
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets(
    'incoming list, cancel, confirmation and returned badge; outgoing is read only',
    (tester) async {
      final repository = SupportReportsProbe();
      await mount(tester, repository);
      expect(find.byType(SupportReportsScreen), findsOneWidget);
      expect(find.byType(SupportReportCard), findsNWidgets(2));
      await captureLoan(tester, 'support-reports-02-received');
      await tap(tester, S.current.supportReportsReturn);
      await captureLoan(tester, 'support-reports-03-confirm');
      expect(find.byType(SupportReportReturnSheet), findsOneWidget);
      await tap(tester, S.current.supporterCancel);
      expect(repository.requests, isEmpty);
      await tap(tester, S.current.supportReportsReturn);
      await tap(tester, S.current.supportReportsConfirmReturn);
      expect(find.byType(SupportReportReturnSheet), findsNothing);
      expect(find.text(S.current.supportReportsReturned), findsOneWidget);
      await captureLoan(tester, 'support-reports-04-returned');
      await tap(tester, S.current.supportReportsSent);
      await captureLoan(tester, 'support-reports-06-sent');
      expect(find.text(S.current.supportReportsReturn), findsNothing);
      expect(find.text(S.current.supportReportsReturned), findsOneWidget);
      expect(repository.fetches, 1);
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets(
    'return failure retains confirmation and retry closes it despite retained error message',
    (tester) async {
      final repository = SupportReportsProbe()..failReturn = true;
      await mount(tester, repository);
      await tap(tester, S.current.supportReportsReturn);
      await tap(tester, S.current.supportReportsConfirmReturn);
      expect(find.byType(SupportReportReturnSheet), findsOneWidget);
      final message = cubit(tester).state.message;
      repository.failReturn = false;
      await tap(tester, S.current.supportReportsConfirmReturn);
      expect(find.byType(SupportReportReturnSheet), findsNothing);
      expect(cubit(tester).state.message, message);
      expect(repository.requests.first, repository.requests.last);
    },
  );
  testWidgets(
    'pending return blocks cancel, system Back and repeated confirm',
    (tester) async {
      final repository = SupportReportsProbe()
        ..pendingReturn = Completer<void>();
      await mount(tester, repository);
      await tap(tester, S.current.supportReportsReturn);
      final position = tester.getCenter(
        find.text(S.current.supportReportsConfirmReturn),
      );
      await tester.tapAt(position);
      await tester.pump();
      await tester.tapAt(position);
      await tester.tap(find.text(S.current.supporterCancel));
      await tester.binding.handlePopRoute();
      await tester.pump();
      expect(find.byType(SupportReportReturnSheet), findsOneWidget);
      expect(repository.requests.length, 1);
      repository.pendingReturn!.complete();
      await tester.pumpAndSettle();
      expect(find.byType(SupportReportReturnSheet), findsNothing);
    },
  );
  testWidgets(
    'compact screen with large text retains reachable confirmation and tabs',
    (tester) async {
      await mount(
        tester,
        SupportReportsProbe(),
        size: const Size(320, 640),
        scale: 1.3,
      );
      expect(tester.takeException(), isNull);
      await captureLoan(tester, 'support-reports-compact');
      await tap(tester, S.current.supportReportsReturn);
      expect(tester.takeException(), isNull);
      await tap(tester, S.current.supporterCancel);
      await tap(tester, S.current.supportReportsSent);
      expect(find.byType(SupportReportCard), findsNWidgets(2));
      expect(tester.takeException(), isNull);
    },
  );
}
