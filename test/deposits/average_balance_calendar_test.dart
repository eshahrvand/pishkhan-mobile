import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pishkhan_mobile/core/di/injection_container.dart';
import 'package:pishkhan_mobile/features/deposits/data/repositories/mock_deposit_certificates_repository.dart';
import 'package:pishkhan_mobile/features/deposits/domain/entities/certificate_data.dart';
import 'package:pishkhan_mobile/features/deposits/domain/repositories/deposit_certificates_repository.dart';
import 'package:pishkhan_mobile/features/deposits/presentation/average_balance/cubit/average_balance_cubit.dart';
import 'package:pishkhan_mobile/features/deposits/presentation/average_balance/screens/average_balance_screen.dart';
import 'package:pishkhan_mobile/features/deposits/presentation/average_balance/widgets/average_balance_date_field.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import 'certificate_test_support.dart';

// These keys belong to the package's existing date-cell identity contract.
Finder calendarDay(DateTime date) =>
    find.byKey(ValueKey('calendar-day-${date.toIso8601String()}'));

void main() {
  setUpAll(loadCertificateFonts);
  setUp(() {
    configureDependencies();
    getIt.unregister<DepositCertificatesRepository>();
    getIt.registerSingleton<DepositCertificatesRepository>(
      MockDepositCertificatesRepository(),
    );
  });
  tearDown(() => getIt.reset());

  final catalog = MockDepositCertificatesRepository.examples;
  AverageBalanceState conditions() => AverageBalanceState.initial(
    deposit: catalog.deposits.first,
    language: CertificateLanguage.persian,
    turnover: StatementTurnover.averageBalance,
    fromDate: DateTime.utc(2026, 11, 22),
    toDate: DateTime.utc(2026, 12, 1),
  );

  testWidgets(
    'range selection is staged, confirmed atomically and retained after dismissal',
    (tester) async {
      await mountCertificate(
        tester,
        AverageBalanceScreen(initialState: conditions()),
      );
      final cubit = tester
          .element(find.byType(AppStepper))
          .read<AverageBalanceCubit>();
      await tester.ensureVisible(find.byType(AverageBalanceDateField).first);
      await tester.tap(find.byType(AverageBalanceDateField).first);
      await tester.pumpAndSettle();
      expect(
        tester.widget<AppCalendar>(find.byType(AppCalendar)).mode,
        AppCalendarMode.range,
      );
      expect(cubit.state.calendarRequest, isNull);
      await tester.tap(calendarDay(DateTime.utc(2026, 11, 23)));
      await tester.pumpAndSettle();
      expect(cubit.state.fromDate, DateTime.utc(2026, 11, 22));
      expect(
        tester
            .widget<AppButton>(
              find.widgetWithText(AppButton, S.current.calendarConfirm),
            )
            .onPressed,
        isNull,
      );
      await tester.tap(calendarDay(DateTime.utc(2026, 11, 25)));
      await tester.pumpAndSettle();
      expect(cubit.state.toDate, DateTime.utc(2026, 12, 1));
      await tester.tap(
        find.widgetWithText(AppButton, S.current.calendarConfirm),
      );
      await tester.pumpAndSettle();
      expect(cubit.state.fromDate, DateTime.utc(2026, 11, 23));
      expect(cubit.state.toDate, DateTime.utc(2026, 11, 25));
      expect(cubit.state.isDateRangeValid, isTrue);
      await tester.ensureVisible(find.byType(AverageBalanceDateField).last);
      await tester.tap(find.byType(AverageBalanceDateField).last);
      await tester.pumpAndSettle();
      expect(
        tester.widget<AppCalendar>(find.byType(AppCalendar)).value,
        AppCalendarValue(
          start: DateTime.utc(2026, 11, 23),
          end: DateTime.utc(2026, 11, 25),
        ),
      );
      await tester.tap(find.widgetWithText(AppButton, S.current.calendarClear));
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<AppButton>(
              find.widgetWithText(AppButton, S.current.calendarConfirm),
            )
            .onPressed,
        isNull,
      );
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.byType(AppCalendar), findsNothing);
      expect(cubit.state.fromDate, DateTime.utc(2026, 11, 23));
      expect(cubit.state.toDate, DateTime.utc(2026, 11, 25));
      expect(tester.takeException(), isNull);
    },
  );

  for (final locale in ['en', 'ar']) {
    testWidgets(
      '$locale package calendar uses localized labels on compact screens',
      (tester) async {
        await mountCertificate(
          tester,
          AverageBalanceScreen(initialState: conditions()),
          locale: locale,
          size: const Size(320, 812),
          scale: 1.5,
        );
        await tester.ensureVisible(find.byType(AverageBalanceDateField).first);
        await tester.tap(find.byType(AverageBalanceDateField).first);
        await tester.pumpAndSettle();
        expect(find.text(S.current.calendarRangeTitle), findsOneWidget);
        expect(
          tester
              .widget<AppCalendar>(find.byType(AppCalendar))
              .labels
              .monthNames
              .first,
          S.current.calendarFarvardin,
        );
        expect(tester.takeException(), isNull);
        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();
      },
    );
  }
}
