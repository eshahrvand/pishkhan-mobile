import 'package:pishkhan_mobile/generated/l10n.dart';

enum AppPrimaryTab {
  dashboard,
  cards,
  deposits,
  loans;

  String label() => switch (this) {
    dashboard => S.current.dashboardTab,
    cards => S.current.dashboardCardsTab,
    deposits => S.current.dashboardDepositsTab,
    loans => S.current.dashboardLoansTab,
  };
}
