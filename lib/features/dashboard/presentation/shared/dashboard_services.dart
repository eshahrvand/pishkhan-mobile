import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

// Localization stays in Presentation; Cubits receive searchable text as data.
Map<DashboardService, String> getDashboardServiceSearchLabels() {
  return {
    for (final service in DashboardService.values)
      service: service.catalogLabel(),
  };
}

enum DashboardService {
  assistant('assistant'),
  statement('deposit-statement'),
  certificate('deposit-certificate'),
  agent('deposit-representative'),
  sms('deposit-sms'),
  issue('card-issue'),
  password('card-password'),
  forgotPassword('card-pin-second-forgot'),
  changePassword('card-pin-second-change'),
  cardDeposit('card-deposit'),
  block('card-block'),
  requestLoan('loan-request'),
  estimate('loan-estimate'),
  introduce('loan-introduce'),
  consolidation('loan-consolidate'),
  loanDeposit('loan-deposit'),
  continuousSupport('loan-continuous-support'),
  continuousSupportReports('loan-continuous-support-reports'),
  phoneBank('modern-phone'),
  mobileBank('modern-mobile'),
  mobileBankPasswordRecovery('modern-mobile-password-recovery'),
  mobileBankPasswordGuide('modern-mobile-password-guide'),
  mobileBankTransferLimits('modern-mobile-transfer-limits'),
  mobileBankDeactivation('modern-mobile-deactivation'),
  internetBank('modern-internet'),
  cardsList('card-list'),
  virtualCard('card-virtual'),
  unblockCard('card-unblock'),
  expiredGift('card-expired-gift'),
  issueCheque('cheque-issue'),
  clearCheque('cheque-clear'),
  cancelCheque('cheque-cancel'),
  localTransfer('transfer-local'),
  myLoans('loan-list'),
  loanReport('loan-report'),
  correctInstallments('loan-correct-installments'),
  deferLoan('loan-defer'),
  depositsList('deposit-list'),
  openCurrent('deposit-open-current'),
  closeExtras('deposit-close-extras'),
  agentSettings('deposit-representation-settings'),
  depositMandate('deposit-proxy'),
  unblockDeposit('deposit-unblock'),
  blockDeposit('deposit-block'),
  walletInfo('wallet-info'),
  walletCharge('wallet-charge'),
  walletWithdraw('wallet-withdraw'),
  walletTransfer('wallet-transfer'),
  walletHistory('wallet-history'),
  walletDeposit('wallet-deposit'),
  changeIdentity('identity-change'),
  jobInformation('identity-occupation'),
  addresses('identity-addresses'),
  changePhone('identity-phone'),
  requests('requests-list'),
  guaranteeDocuments('loan-guarantee-documents');

  const DashboardService(this.id);
  final String id;
  static const fixed = [
    assistant,
    password,
    estimate,
    sms,
    block,
    statement,
    certificate,
    agent,
  ];
  static const modern = [mobileBank, internetBank, phoneBank];
  static const cards = [
    cardsList,
    issue,
    password,
    forgotPassword,
    changePassword,
    virtualCard,
    cardDeposit,
    expiredGift,
    block,
    unblockCard,
  ];
  static const cheques = [clearCheque, issueCheque, cancelCheque];
  static const transfers = [localTransfer];
  static const loans = [
    requestLoan,
    myLoans,
    introduce,
    consolidation,
    loanReport,
    estimate,
    deferLoan,
    correctInstallments,
    guaranteeDocuments,
    loanDeposit,
    continuousSupport,
    continuousSupportReports,
  ];
  static const deposits = [
    depositsList,
    openCurrent,
    statement,
    certificate,
    agent,
    agentSettings,
    sms,
    closeExtras,
    blockDeposit,
    unblockDeposit,
    depositMandate,
  ];
  static const wallets = [
    walletInfo,
    walletCharge,
    walletWithdraw,
    walletTransfer,
    walletDeposit,
    walletHistory,
  ];
  static const identities = [
    changePhone,
    addresses,
    jobInformation,
    changeIdentity,
  ];
  static const requestServices = [requests];

  String label() => switch (this) {
    assistant => S.current.dashboardAssistant,
    statement => S.current.balanceAverageStatement,
    certificate => S.current.financialCertificate,
    agent => S.current.introduceAgent,
    sms => S.current.smsSettings,
    issue => S.current.issueResalatCard,
    password => S.current.cardPasswordIssue,
    forgotPassword => S.current.passwordForgot,
    changePassword => S.current.passwordChange,
    cardDeposit => S.current.changeCardDeposit,
    block => S.current.blockCard,
    requestLoan => S.current.loanRequestTitle,
    estimate => S.current.loanEstimate,
    introduce => S.current.supporterTitle,
    consolidation => S.current.depositCreditMenu,
    loanDeposit => S.current.changeInstallmentDeposit,
    continuousSupport => S.current.continuousTitle,
    continuousSupportReports => S.current.continuousReportsTitle,
    phoneBank => S.current.dashboardPhoneBank,
    mobileBank => S.current.mobileBankSettings,
    mobileBankPasswordRecovery => S.current.modernRecoveryTitle,
    mobileBankPasswordGuide => S.current.passwordChange,
    mobileBankTransferLimits => S.current.modernLimitsTitle,
    mobileBankDeactivation => S.current.modernDeactivationTitle,
    internetBank => S.current.internetBankSettings,
    cardsList => S.current.dashboardCardsList,
    virtualCard => S.current.dashboardVirtualCard,
    unblockCard => S.current.dashboardUnblockCard,
    expiredGift => S.current.dashboardExpiredGift,
    issueCheque => S.current.issueChequeBook,
    clearCheque => S.current.dashboardClearCheque,
    cancelCheque => S.current.dashboardCancelCheque,
    localTransfer => S.current.dashboardLocalTransfer,
    myLoans => S.current.dashboardMyLoans,
    loanReport => S.current.supportReportsMenu,
    correctInstallments => S.current.dashboardCorrectInstallments,
    deferLoan => S.current.dashboardDeferLoan,
    depositsList => S.current.dashboardDepositsList,
    openCurrent => S.current.dashboardOpenCurrent,
    closeExtras => S.current.dashboardCloseExtras,
    agentSettings => S.current.dashboardAgentSettings,
    depositMandate => S.current.depositMandate,
    unblockDeposit => S.current.dashboardUnblockDeposit,
    blockDeposit => S.current.dashboardBlockDeposit,
    walletInfo => S.current.dashboardWalletInfo,
    walletCharge => S.current.dashboardWalletCharge,
    walletWithdraw => S.current.dashboardWalletWithdraw,
    walletTransfer => S.current.dashboardWalletTransfer,
    walletHistory => S.current.dashboardWalletHistory,
    walletDeposit => S.current.dashboardWalletDeposit,
    changeIdentity => S.current.dashboardChangeIdentity,
    jobInformation => S.current.dashboardJobInformation,
    addresses => S.current.dashboardAddresses,
    changePhone => S.current.dashboardChangePhone,
    requests => S.current.dashboardRequests,
    guaranteeDocuments => S.current.guaranteeTitle,
  };

  String catalogLabel() => switch (this) {
    password => S.current.cardPasswordIssue.replaceAll(RegExp(r' *\/ *'), '/'),
    mobileBank => S.current.mobileBank,
    internetBank => S.current.internetBank,
    loanDeposit => S.current.dashboardManageInstallments,
    requestLoan => S.current.loanRequestTitle,
    estimate => S.current.dashboardEstimateCredit,
    _ => label(),
  };

  String get catalogAsset => switch (this) {
    statement => '${AppConstants.baseImage}dashboard_catalog_statement.svg',
    certificate => '${AppConstants.baseImage}dashboard_catalog_certificate.svg',
    agent => '${AppConstants.baseImage}dashboard_catalog_agent.svg',
    issue => '${AppConstants.baseImage}dashboard_catalog_issue.svg',
    password ||
    forgotPassword ||
    changePassword => '${AppConstants.baseImage}dashboard_catalog_password.svg',
    cardDeposit =>
      '${AppConstants.baseImage}dashboard_catalog_card_deposit.svg',
    block => '${AppConstants.baseImage}dashboard_catalog_block.svg',
    requestLoan ||
    estimate => '${AppConstants.baseImage}dashboard_catalog_estimate.svg',
    introduce => '${AppConstants.baseImage}dashboard_catalog_introduce.svg',
    consolidation =>
      '${AppConstants.baseImage}dashboard_catalog_consolidation.svg',
    loanDeposit =>
      '${AppConstants.baseImage}dashboard_catalog_loan_deposit.svg',
    blockDeposit => '${AppConstants.baseImage}dashboard_catalog_agent.svg',
    requests => '${AppConstants.baseImage}dashboard_catalog_requests.svg',
    guaranteeDocuments => '${AppConstants.baseImage}loan_request_cheque.svg',
    assistant => '${AppConstants.baseImage}dashboard_assistant_star.svg',
    _ => '${AppConstants.baseImage}dashboard_catalog_more.svg',
  };

  String allServicesLabel() => switch (this) {
    password => S.current.dashboardPasswordServices,
    consolidation => S.current.depositCreditTitle,
    _ => catalogLabel(),
  };

  String get allServicesAsset => switch (this) {
    mobileBank => '${AppConstants.baseImage}dashboard_all_mobile.svg',
    internetBank => '${AppConstants.baseImage}dashboard_all_internet.svg',
    phoneBank => '${AppConstants.baseImage}dashboard_all_phone.svg',
    cardsList => '${AppConstants.baseImage}dashboard_all_cards.svg',
    issue => '${AppConstants.baseImage}dashboard_all_issue_card.svg',
    virtualCard => '${AppConstants.baseImage}dashboard_all_virtual_card.svg',
    password ||
    forgotPassword ||
    changePassword ||
    mobileBankPasswordRecovery ||
    mobileBankPasswordGuide ||
    mobileBankDeactivation =>
      '${AppConstants.baseImage}dashboard_all_password.svg',
    cardDeposit ||
    walletDeposit => '${AppConstants.baseImage}dashboard_all_card_deposit.svg',
    expiredGift => '${AppConstants.baseImage}dashboard_all_expired_gift.svg',
    block => '${AppConstants.baseImage}dashboard_fixed_block.svg',
    unblockCard => '${AppConstants.baseImage}dashboard_all_unblock_card.svg',
    issueCheque => '${AppConstants.baseImage}dashboard_all_issue_cheque.svg',
    clearCheque => '${AppConstants.baseImage}dashboard_all_clear_cheque.svg',
    cancelCheque => '${AppConstants.baseImage}dashboard_all_cancel_cheque.svg',
    localTransfer || mobileBankTransferLimits =>
      '${AppConstants.baseImage}dashboard_all_local_transfer.svg',
    myLoans ||
    requestLoan => '${AppConstants.baseImage}dashboard_all_loans.svg',
    introduce => '${AppConstants.baseImage}dashboard_all_supporter.svg',
    continuousSupport =>
      '${AppConstants.baseImage}dashboard_all_continuous_support.svg',
    estimate => '${AppConstants.baseImage}dashboard_all_estimate.svg',
    consolidation =>
      '${AppConstants.baseImage}dashboard_all_deposit_credit.svg',
    loanDeposit =>
      '${AppConstants.baseImage}dashboard_all_installment_deposit.svg',
    correctInstallments =>
      '${AppConstants.baseImage}dashboard_all_installment_correction.svg',
    deferLoan => '${AppConstants.baseImage}dashboard_all_deferral.svg',
    loanReport ||
    guaranteeDocuments ||
    continuousSupportReports ||
    walletHistory => '${AppConstants.baseImage}dashboard_all_reports.svg',
    depositsList => '${AppConstants.baseImage}dashboard_all_deposits.svg',
    openCurrent => '${AppConstants.baseImage}dashboard_all_open_deposit.svg',
    statement => '${AppConstants.baseImage}dashboard_all_statement.svg',
    certificate => '${AppConstants.baseImage}dashboard_all_certificate.svg',
    agent => '${AppConstants.baseImage}dashboard_all_representative.svg',
    agentSettings =>
      '${AppConstants.baseImage}dashboard_all_representation_settings.svg',
    sms => '${AppConstants.baseImage}dashboard_all_sms.svg',
    closeExtras => '${AppConstants.baseImage}dashboard_all_close_deposit.svg',
    depositMandate =>
      '${AppConstants.baseImage}dashboard_all_deposit_mandate.svg',
    blockDeposit => '${AppConstants.baseImage}dashboard_all_block_deposit.svg',
    unblockDeposit =>
      '${AppConstants.baseImage}dashboard_all_unblock_deposit.svg',
    walletInfo => '${AppConstants.baseImage}dashboard_all_wallet.svg',
    walletCharge => '${AppConstants.baseImage}dashboard_all_wallet_charge.svg',
    walletWithdraw =>
      '${AppConstants.baseImage}dashboard_all_wallet_withdraw.svg',
    walletTransfer =>
      '${AppConstants.baseImage}dashboard_all_wallet_transfer.svg',
    changePhone => '${AppConstants.baseImage}dashboard_all_change_phone.svg',
    addresses => '${AppConstants.baseImage}dashboard_all_addresses.svg',
    changeIdentity => '${AppConstants.baseImage}dashboard_all_identity.svg',
    jobInformation => '${AppConstants.baseImage}dashboard_all_occupation.svg',
    requests => '${AppConstants.baseImage}dashboard_all_requests.svg',
    assistant => catalogAsset,
  };

  String get optionAsset => switch (this) {
    mobileBank => '${AppConstants.baseImage}dashboard_sheet_modern_mobile.svg',
    internetBank =>
      '${AppConstants.baseImage}dashboard_sheet_modern_internet.svg',
    phoneBank => '${AppConstants.baseImage}dashboard_sheet_modern_phone.svg',
    issue => '${AppConstants.baseImage}dashboard_sheet_card_issue.svg',
    cardsList => '${AppConstants.baseImage}dashboard_sheet_card_list.svg',
    virtualCard => '${AppConstants.baseImage}dashboard_sheet_card_virtual.svg',
    password ||
    forgotPassword ||
    changePassword ||
    mobileBankPasswordRecovery ||
    mobileBankPasswordGuide ||
    mobileBankDeactivation =>
      '${AppConstants.baseImage}dashboard_sheet_card_password.svg',
    cardDeposit => '${AppConstants.baseImage}dashboard_sheet_card_deposit.svg',
    block => '${AppConstants.baseImage}dashboard_sheet_card_block.svg',
    unblockCard => '${AppConstants.baseImage}dashboard_sheet_card_unblock.svg',
    expiredGift =>
      '${AppConstants.baseImage}dashboard_sheet_card_expired_gift.svg',
    issueCheque => '${AppConstants.baseImage}dashboard_sheet_cheque_issue.svg',
    clearCheque => '${AppConstants.baseImage}dashboard_sheet_cheque_clear.svg',
    cancelCheque =>
      '${AppConstants.baseImage}dashboard_sheet_cheque_cancel.svg',
    localTransfer || mobileBankTransferLimits =>
      '${AppConstants.baseImage}dashboard_sheet_local_transfer.svg',
    requestLoan ||
    myLoans ||
    consolidation => '${AppConstants.baseImage}dashboard_sheet_coins.svg',
    estimate => '${AppConstants.baseImage}dashboard_sheet_estimate.svg',
    loanDeposit =>
      '${AppConstants.baseImage}dashboard_sheet_installment_deposit.svg',
    correctInstallments =>
      '${AppConstants.baseImage}dashboard_sheet_installment_correction.svg',
    deferLoan => '${AppConstants.baseImage}dashboard_sheet_deferral.svg',
    guaranteeDocuments ||
    loanReport ||
    continuousSupportReports ||
    walletHistory ||
    requests => '${AppConstants.baseImage}dashboard_sheet_reports.svg',
    introduce ||
    continuousSupport ||
    closeExtras ||
    walletDeposit => '${AppConstants.baseImage}dashboard_sheet_more.svg',
    depositsList => '${AppConstants.baseImage}dashboard_sheet_deposit_list.svg',
    openCurrent => '${AppConstants.baseImage}dashboard_sheet_deposit_open.svg',
    statement => '${AppConstants.baseImage}dashboard_sheet_statement.svg',
    certificate => '${AppConstants.baseImage}dashboard_sheet_certificate.svg',
    agent => '${AppConstants.baseImage}dashboard_sheet_representative.svg',
    agentSettings =>
      '${AppConstants.baseImage}dashboard_sheet_representation_settings.svg',
    sms => '${AppConstants.baseImage}dashboard_sheet_sms.svg',
    depositMandate =>
      '${AppConstants.baseImage}dashboard_sheet_deposit_mandate.svg',
    blockDeposit =>
      '${AppConstants.baseImage}dashboard_sheet_deposit_block.svg',
    unblockDeposit =>
      '${AppConstants.baseImage}dashboard_sheet_deposit_unblock.svg',
    walletInfo => '${AppConstants.baseImage}dashboard_sheet_wallet_info.svg',
    walletCharge =>
      '${AppConstants.baseImage}dashboard_sheet_wallet_charge.svg',
    walletWithdraw =>
      '${AppConstants.baseImage}dashboard_sheet_wallet_withdraw.svg',
    walletTransfer =>
      '${AppConstants.baseImage}dashboard_sheet_wallet_transfer.svg',
    changePhone => '${AppConstants.baseImage}dashboard_sheet_change_phone.svg',
    addresses => '${AppConstants.baseImage}dashboard_sheet_addresses.svg',
    jobInformation => '${AppConstants.baseImage}dashboard_sheet_occupation.svg',
    changeIdentity => '${AppConstants.baseImage}dashboard_sheet_identity.svg',
    assistant => '${AppConstants.baseImage}dashboard_assistant_star.svg',
  };

  String get fixedAsset => switch (this) {
    sms => '${AppConstants.baseImage}dashboard_fixed_sms.svg',
    requestLoan ||
    estimate => '${AppConstants.baseImage}dashboard_fixed_estimate.svg',
    password ||
    forgotPassword ||
    changePassword => '${AppConstants.baseImage}dashboard_fixed_password.svg',
    agent => '${AppConstants.baseImage}dashboard_fixed_agent.svg',
    certificate => '${AppConstants.baseImage}dashboard_fixed_certificate.svg',
    statement => '${AppConstants.baseImage}dashboard_fixed_statement.svg',
    block => '${AppConstants.baseImage}dashboard_fixed_block.svg',
    _ => catalogAsset,
  };

  String? tileAsset({
    bool fixed = false,
    bool editing = false,
    bool full = false,
  }) {
    if (fixed) return null;
    return switch (this) {
      cardDeposit =>
        editing
            ? '${AppConstants.baseImage}dashboard_favorite_card_deposit_edit.svg'
            : '${AppConstants.baseImage}dashboard_favorite_card_deposit.svg',
      consolidation =>
        editing
            ? '${AppConstants.baseImage}dashboard_favorite_consolidation_edit.svg'
            : '${AppConstants.baseImage}dashboard_favorite_consolidation.svg',
      issue =>
        editing
            ? '${AppConstants.baseImage}dashboard_favorite_issue_edit.svg'
            : '${AppConstants.baseImage}dashboard_favorite_issue.svg',
      depositMandate =>
        editing
            ? '${AppConstants.baseImage}dashboard_favorite_proxy_edit.svg'
            : '${AppConstants.baseImage}dashboard_favorite_proxy.svg',
      mobileBank =>
        editing
            ? '${AppConstants.baseImage}dashboard_favorite_mobile_edit.svg'
            : '${AppConstants.baseImage}dashboard_favorite_mobile.svg',
      internetBank =>
        editing
            ? '${AppConstants.baseImage}dashboard_favorite_internet_edit.svg'
            : null,
      loanDeposit =>
        editing
            ? '${AppConstants.baseImage}dashboard_favorite_loan_deposit_edit.svg'
            : null,
      _ => null,
    };
  }
}

enum DashboardCategory {
  modern,
  cards,
  cheque,
  transfers,
  loans,
  deposits,
  wallet,
  identity,
  requests;

  String label() => switch (this) {
    modern => S.current.dashboardModernBanking,
    cards => S.current.cardServices,
    cheque => S.current.dashboardChequeServices,
    transfers => S.current.dashboardTransferServices,
    loans => S.current.loanServices,
    deposits => S.current.depositServices,
    wallet => S.current.dashboardWalletServices,
    identity => S.current.dashboardIdentityServices,
    requests => S.current.dashboardRequestServices,
  };

  List<DashboardService> get services => switch (this) {
    modern => DashboardService.modern,
    cards => DashboardService.cards,
    cheque => DashboardService.cheques,
    transfers => DashboardService.transfers,
    loans => DashboardService.loans,
    deposits => DashboardService.deposits,
    wallet => DashboardService.wallets,
    identity => DashboardService.identities,
    requests => DashboardService.requestServices,
  };

  List<DashboardService> get catalogueServices => switch (this) {
    cards => const [
      DashboardService.cardsList,
      DashboardService.issue,
      DashboardService.password,
      DashboardService.virtualCard,
      DashboardService.cardDeposit,
      DashboardService.expiredGift,
      DashboardService.block,
      DashboardService.unblockCard,
      DashboardService.forgotPassword,
      DashboardService.changePassword,
    ],
    loans => const [
      DashboardService.myLoans,
      DashboardService.estimate,
      DashboardService.introduce,
      DashboardService.continuousSupport,
      DashboardService.consolidation,
      DashboardService.loanDeposit,
      DashboardService.correctInstallments,
      DashboardService.deferLoan,
      DashboardService.loanReport,
      DashboardService.guaranteeDocuments,
      DashboardService.continuousSupportReports,
      DashboardService.requestLoan,
    ],
    _ => services,
  };

  String get asset => switch (this) {
    modern => '${AppConstants.baseImage}dashboard_catalog_category_modern.svg',
    cards => '${AppConstants.baseImage}dashboard_catalog_category_card.svg',
    cheque => '${AppConstants.baseImage}dashboard_catalog_category_cheque.svg',
    transfers =>
      '${AppConstants.baseImage}dashboard_sheet_category_transfers_closed.svg',
    loans => '${AppConstants.baseImage}dashboard_catalog_category_loan.svg',
    deposits =>
      '${AppConstants.baseImage}dashboard_sheet_category_deposits_closed.svg',
    wallet => '${AppConstants.baseImage}dashboard_catalog_category_wallet.svg',
    identity =>
      '${AppConstants.baseImage}dashboard_sheet_category_identity_closed.svg',
    requests =>
      '${AppConstants.baseImage}dashboard_catalog_category_requests.svg',
  };

  String get activeAsset => switch (this) {
    modern => '${AppConstants.baseImage}dashboard_sheet_category_modern.svg',
    cards ||
    loans => '${AppConstants.baseImage}dashboard_sheet_category_cards.svg',
    cheque => '${AppConstants.baseImage}dashboard_sheet_category_cheque.svg',
    transfers =>
      '${AppConstants.baseImage}dashboard_sheet_category_transfers.svg',
    deposits ||
    wallet => '${AppConstants.baseImage}dashboard_sheet_category_deposits.svg',
    identity || requests =>
      '${AppConstants.baseImage}dashboard_sheet_category_identity.svg',
  };

  String get dividerAsset => switch (this) {
    modern => '${AppConstants.baseImage}dashboard_sheet_divider_modern.svg',
    cards => '${AppConstants.baseImage}dashboard_sheet_divider_cards.svg',
    cheque => '${AppConstants.baseImage}dashboard_sheet_divider_cheque.svg',
    transfers =>
      '${AppConstants.baseImage}dashboard_sheet_divider_transfers.svg',
    loans => '${AppConstants.baseImage}dashboard_sheet_divider_loans.svg',
    deposits => '${AppConstants.baseImage}dashboard_sheet_divider_deposits.svg',
    wallet => '${AppConstants.baseImage}dashboard_sheet_divider_wallet.svg',
    identity => '${AppConstants.baseImage}dashboard_sheet_divider_identity.svg',
    requests => '${AppConstants.baseImage}dashboard_sheet_divider_requests.svg',
  };
}
