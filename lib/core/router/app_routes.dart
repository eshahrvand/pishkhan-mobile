/// Route paths and URL builders. This file has no feature dependencies.
abstract final class AppRoutes {
  static const blockCard = '/cards/block';
  static const unblockCard = '/cards/unblock';
  static const splash = '/launch/splash';

  static const continuousSupport = '/loans/continuous-support';
  static const continuousSupportReports = '/loans/continuous-support-reports';
  static const installmentDebit = '/loans/installment-debit';
  static const loanRequest = '/loans/request';
  static const guaranteeDocuments = '/loans/guarantee-documents';
  static const supportReports = '/loans/support-reports';
  static const supporter = '/loans/supporter';
  static const depositCredit = '/loans/deposit-credit';
  static const loanCorrection = '/loans/installment-correction';
  static const loanDeferral = '/loans/deferral';
  static const loanEstimate = '/loans/estimate';

  static const home = '/dashboard/home';
  static const allServices = '/dashboard/services';
  static const requestReports = '/requests/reports';

  static const walletOverview = '/wallet/overview';
  static const walletCharge = '/wallet/charge';
  static const walletWithdraw = '/wallet/withdraw';
  static const walletTransfer = '/wallet/transfer';
  static const walletLinkedDeposit = '/wallet/linked-deposit';
  static const walletTransactions = '/wallet/transactions';

  static const login = '/auth/login';

  static const mobileBank = '/modern-banking/mobile';
  static const mobileBankPasswordRecovery =
      '/modern-banking/mobile/password-recovery';
  static const mobileBankPasswordGuide =
      '/modern-banking/mobile/password-guide';
  static const mobileBankTransferLimits =
      '/modern-banking/mobile/transfer-limits';
  static const mobileBankDeactivation = '/modern-banking/mobile/deactivation';

  static const cardPasswords = '/cards/password-services';
  static const cardList = '/cards/list';
  static const cardIssuance = '/cards/issuance';
  static const virtualCardRequest = '/cards/virtual-request';
  static const changeCardDeposit = '/cards/change-deposit';
  static const expiredGiftBalance = '/cards/expired-gift-balance';

  static const depositList = '/deposits/list';
  static const averageBalance = '/deposits/average-balance';
  static const financialCertificate = '/deposits/financial-certificate';
  static const introduceAgent = '/deposits/introduce-representative';
  static const agentSettings = '/deposits/representation-settings';
  static const closeSurplusDeposits = '/deposits/close-surplus-deposits';
  static const blockDeposit = '/deposits/block';
  static const unblockDeposit = '/deposits/unblock';
  // Keep the existing public URL when renaming the flow implementation.
  static const depositMandate = '/deposits/proxy';

  static const onSiteTransfer = '/transfers/on-site';

  static const chequeCancellation = '/cheque/cancellation';
  static const chequeBook = '/cheque/book-issuance';
  static const chequeClearance = '/cheque/clearance';

  static const changePhone = '/profile/change-phone';
  static const addresses = '/profile/addresses';
  static const jobInformation = '/profile/occupations';
  static const messages = '/profile/messages';
  static const messageDetail = '/profile/messages/:messageId';

  static String cardListLocation(String category) =>
      Uri(path: cardList, queryParameters: {'category': category}).toString();

  static String messageDetailLocation(String id) =>
      '$messages/${Uri.encodeComponent(id)}';
}
