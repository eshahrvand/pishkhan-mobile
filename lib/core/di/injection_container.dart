import 'package:pishkhan_mobile/features/loans/domain/repositories/continuous_support_repository.dart';
import 'package:pishkhan_mobile/features/loans/domain/usecases/continuous_support_usecase.dart';
import 'package:pishkhan_mobile/features/loans/data/repositories/mock_continuous_support_repository.dart';
import 'package:pishkhan_mobile/features/loans/domain/repositories/installment_debit_repository.dart';
import 'package:pishkhan_mobile/features/loans/domain/usecases/installment_debit_usecase.dart';
import 'package:pishkhan_mobile/features/loans/data/repositories/mock_installment_debit_repository.dart';
import 'package:pishkhan_mobile/features/loans/domain/repositories/support_reports_repository.dart';
import 'package:pishkhan_mobile/features/loans/domain/usecases/support_reports_usecase.dart';
import 'package:pishkhan_mobile/features/loans/data/repositories/mock_support_reports_repository.dart';
import 'package:pishkhan_mobile/features/loans/domain/repositories/supporter_repository.dart';
import 'package:pishkhan_mobile/features/loans/domain/usecases/supporter_usecase.dart';
import 'package:pishkhan_mobile/features/loans/data/repositories/mock_supporter_repository.dart';
import 'package:pishkhan_mobile/features/loans/domain/repositories/guarantee_documents_repository.dart';
import 'package:pishkhan_mobile/features/loans/domain/repositories/deposit_credit_repository.dart';
import 'package:pishkhan_mobile/features/loans/domain/usecases/deposit_credit_usecase.dart';
import 'package:pishkhan_mobile/features/loans/data/repositories/mock_deposit_credit_repository.dart';
import 'package:pishkhan_mobile/features/loans/data/repositories/mock_guarantee_documents_repository.dart';
import 'package:pishkhan_mobile/features/loans/domain/usecases/guarantee_documents_usecase.dart';
import 'package:pishkhan_mobile/features/loans/domain/repositories/loan_correction_repository.dart';
import 'package:pishkhan_mobile/features/loans/data/repositories/mock_loan_correction_repository.dart';
import 'package:pishkhan_mobile/features/loans/domain/usecases/loan_correction_usecase.dart';
import 'package:pishkhan_mobile/features/loans/domain/repositories/loan_application_repository.dart';
import 'package:pishkhan_mobile/features/loans/data/repositories/mock_loan_application_repository.dart';
import 'package:pishkhan_mobile/features/loans/domain/usecases/loan_request_usecase.dart';
import 'package:pishkhan_mobile/features/cards/data/repositories/mock_card_restrictions_repository.dart';
import 'package:pishkhan_mobile/features/cards/domain/repositories/card_restrictions_repository.dart';
import 'package:pishkhan_mobile/features/cards/domain/usecases/card_restrictions_usecase.dart';
import 'package:pishkhan_mobile/features/wallet/domain/usecases/wallet_usecase.dart';
import 'package:pishkhan_mobile/features/wallet/domain/repositories/wallet_repository.dart';
import 'package:pishkhan_mobile/features/wallet/data/repositories/mock_wallet_repository.dart';
import 'package:pishkhan_mobile/features/requests/domain/usecases/request_reports_usecase.dart';
import 'package:pishkhan_mobile/features/profile/domain/usecases/personal_information_usecase.dart';
import 'package:pishkhan_mobile/features/deposits/domain/usecases/financial_certificate_usecase.dart';
import 'package:pishkhan_mobile/features/postal_offices/domain/usecases/lookup_usecase.dart';
import 'package:pishkhan_mobile/features/cheque/domain/usecases/cheque_clearance_usecase.dart';
import 'package:pishkhan_mobile/features/cheque/domain/usecases/cheque_cancellation_usecase.dart';
import 'package:pishkhan_mobile/features/cheque/domain/usecases/cheque_book_usecase.dart';
import 'package:pishkhan_mobile/features/modern_banking/domain/usecases/mobile_bank_usecase.dart';
import 'package:pishkhan_mobile/features/transfers/domain/usecases/on_site_transfer_usecase.dart';
import 'package:pishkhan_mobile/features/deposits/domain/usecases/average_balance_usecase.dart';
import 'package:pishkhan_mobile/features/deposits/domain/usecases/submit_agents_usecase.dart';
import 'package:pishkhan_mobile/features/deposits/domain/usecases/agent_settings_usecase.dart';
import 'package:pishkhan_mobile/features/deposits/domain/usecases/deposit_list_usecase.dart';
import 'package:pishkhan_mobile/features/deposits/domain/usecases/deposit_restrictions_usecase.dart';
import 'package:pishkhan_mobile/features/deposits/domain/usecases/close_surplus_deposits_usecase.dart';
import 'package:pishkhan_mobile/features/deposits/domain/usecases/deposit_mandate_usecase.dart';
import 'package:pishkhan_mobile/features/cards/domain/usecases/password_services_usecase.dart';
import 'package:pishkhan_mobile/features/cards/domain/usecases/card_services_usecase.dart';
import 'package:pishkhan_mobile/features/cards/domain/usecases/card_issuance_usecase.dart';
import 'package:pishkhan_mobile/core/network/data/dio_factory.dart';
import 'package:pishkhan_mobile/core/security/access_token_store.dart';
import 'package:pishkhan_mobile/features/postal_offices/data/repositories/mock_postal_offices_repository.dart';
import 'package:pishkhan_mobile/features/postal_offices/domain/repositories/postal_offices_repository.dart';
import 'package:pishkhan_mobile/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:pishkhan_mobile/features/auth/data/repositories/remote_auth_repository.dart';
import 'package:pishkhan_mobile/features/auth/domain/repositories/auth_repository.dart';
import 'package:pishkhan_mobile/features/auth/domain/usecases/login_usecase.dart';
import 'package:pishkhan_mobile/features/profile/domain/repositories/personal_information_repository.dart';
import 'package:pishkhan_mobile/features/profile/data/repositories/mock_personal_information_repository.dart';
import 'package:pishkhan_mobile/features/transfers/domain/repositories/on_site_transfer_repository.dart';
import 'package:pishkhan_mobile/features/transfers/data/repositories/mock_on_site_transfer_repository.dart';
import 'package:pishkhan_mobile/features/cheque/domain/repositories/cheque_cancellation_repository.dart';
import 'package:pishkhan_mobile/features/cheque/data/repositories/mock_cheque_cancellation_repository.dart';
import 'package:pishkhan_mobile/features/cheque/data/repositories/mock_cheque_book_repository.dart';
import 'package:pishkhan_mobile/features/cheque/domain/repositories/cheque_book_repository.dart';
import 'package:pishkhan_mobile/features/cheque/data/repositories/mock_cheque_clearance_repository.dart';
import 'package:pishkhan_mobile/features/cheque/domain/repositories/cheque_clearance_repository.dart';
import 'package:pishkhan_mobile/features/deposits/data/repositories/mock_deposits_repository.dart';
import 'package:pishkhan_mobile/features/deposits/domain/entities/certificate_data.dart';
import 'package:pishkhan_mobile/core/security/customer_session_store.dart';
import 'package:pishkhan_mobile/features/deposits/data/repositories/remote_deposit_certificates_repository.dart';
import 'package:pishkhan_mobile/features/deposits/data/datasources/invoice_remote_data_source.dart';
import 'package:pishkhan_mobile/features/deposits/data/repositories/mock_financial_certificate_repository.dart';
import 'package:pishkhan_mobile/features/deposits/domain/repositories/deposits_repository.dart';
import 'package:pishkhan_mobile/features/deposits/domain/repositories/deposit_certificates_repository.dart';
import 'package:pishkhan_mobile/features/deposits/domain/repositories/financial_certificate_repository.dart';
import 'package:get_it/get_it.dart';
import 'package:pishkhan_mobile/core/requests/submitted_request_store.dart';
import 'package:pishkhan_mobile/features/loans/domain/repositories/loan_deferral_repository.dart';
import 'package:pishkhan_mobile/features/loans/domain/usecases/loan_deferral_usecase.dart';
import 'package:pishkhan_mobile/features/loans/data/repositories/mock_loan_deferral_repository.dart';
import 'package:pishkhan_mobile/features/modern_banking/domain/repositories/modern_banking_repository.dart';
import 'package:pishkhan_mobile/features/modern_banking/data/repositories/mock_modern_banking_repository.dart';
import 'package:pishkhan_mobile/features/deposits/data/repositories/mock_deposit_mandate_repository.dart';
import 'package:pishkhan_mobile/features/deposits/domain/repositories/deposit_mandate_repository.dart';
import 'package:pishkhan_mobile/features/deposits/data/repositories/mock_deposit_restrictions_repository.dart';
import 'package:pishkhan_mobile/features/deposits/domain/repositories/deposit_restrictions_repository.dart';
import 'package:pishkhan_mobile/features/deposits/data/repositories/mock_surplus_deposits_repository.dart';
import 'package:pishkhan_mobile/features/deposits/domain/repositories/surplus_deposits_repository.dart';
import 'package:pishkhan_mobile/features/deposits/data/repositories/mock_agent_settings_repository.dart';
import 'package:pishkhan_mobile/features/deposits/domain/repositories/agent_settings_repository.dart';
import 'package:pishkhan_mobile/features/deposits/data/repositories/mock_agent_repository.dart';
import 'package:pishkhan_mobile/features/deposits/domain/repositories/agent_repository.dart';
import 'package:pishkhan_mobile/features/dashboard/data/repositories/mock_dashboard_repositories.dart';
import 'package:pishkhan_mobile/features/dashboard/domain/repositories/dashboard_repositories.dart';
import 'package:pishkhan_mobile/features/dashboard/domain/entities/bank_card.dart';
import 'package:pishkhan_mobile/features/dashboard/domain/entities/bank_deposit.dart';
import 'package:pishkhan_mobile/features/dashboard/domain/entities/bank_loan.dart';
import 'package:pishkhan_mobile/features/dashboard/domain/usecases/home_usecase.dart';
import 'package:pishkhan_mobile/features/cards/data/repositories/mock_cards_repository.dart';
import 'package:pishkhan_mobile/features/cards/data/repositories/mock_card_issuance_repository.dart';
import 'package:pishkhan_mobile/features/cards/data/repositories/mock_card_services_repository.dart';
import 'package:pishkhan_mobile/features/cards/data/repositories/mock_password_repository.dart';
import 'package:pishkhan_mobile/features/cards/data/repositories/mock_virtual_card_repository.dart';
import 'package:pishkhan_mobile/features/cards/domain/repositories/cards_repository.dart';
import 'package:pishkhan_mobile/features/cards/domain/usecases/card_features_usecase.dart';
import 'package:pishkhan_mobile/features/cards/domain/usecases/virtual_card_request_usecase.dart';
import 'package:pishkhan_mobile/features/cards/domain/repositories/card_issuance_repository.dart';
import 'package:pishkhan_mobile/features/cards/domain/repositories/card_services_repository.dart';
import 'package:pishkhan_mobile/features/cards/domain/repositories/password_services_repository.dart';
import 'package:pishkhan_mobile/features/cards/domain/repositories/virtual_card_repository.dart';
import 'package:pishkhan_mobile/features/requests/data/repositories/mock_request_reports_repository.dart';
import 'package:pishkhan_mobile/features/requests/domain/repositories/request_reports_repository.dart';
import 'package:pishkhan_mobile/features/auth/data/repositories/local_session_repository.dart';
import 'package:pishkhan_mobile/features/auth/domain/repositories/session_repository.dart';
import 'package:pishkhan_mobile/features/auth/domain/usecases/session_usecase.dart';

final getIt = GetIt.instance;

/// Register once before runApp. Tests may supply an isolated container.
void configureDependencies({GetIt? container}) {
  final dependencies = container ?? getIt;
  dependencies.registerLazySingleton<SubmittedRequestStore>(
    SubmittedRequestStore.new,
  );
  dependencies.registerLazySingleton<ContinuousSupportRepository>(
    () =>
        MockContinuousSupportRepository(dependencies<SubmittedRequestStore>()),
  );
  dependencies.registerLazySingleton<FetchContinuousSupportCatalogUseCase>(
    () => FetchContinuousSupportCatalogUseCase(
      dependencies<ContinuousSupportRepository>(),
    ),
  );
  dependencies.registerLazySingleton<InquireContinuousRecipientUseCase>(
    () => InquireContinuousRecipientUseCase(
      dependencies<ContinuousSupportRepository>(),
    ),
  );
  dependencies.registerLazySingleton<SubmitContinuousSupportUseCase>(
    () => SubmitContinuousSupportUseCase(
      dependencies<ContinuousSupportRepository>(),
    ),
  );
  dependencies.registerLazySingleton<FetchContinuousSupportReportsUseCase>(
    () => FetchContinuousSupportReportsUseCase(
      dependencies<ContinuousSupportRepository>(),
    ),
  );
  dependencies.registerLazySingleton<CancelContinuousOccurrenceUseCase>(
    () => CancelContinuousOccurrenceUseCase(
      dependencies<ContinuousSupportRepository>(),
    ),
  );
  dependencies.registerLazySingleton<CancelContinuousPlanUseCase>(
    () => CancelContinuousPlanUseCase(
      dependencies<ContinuousSupportRepository>(),
    ),
  );
  dependencies.registerLazySingleton<GuaranteeDocumentsRepository>(
    () =>
        MockGuaranteeDocumentsRepository(dependencies<SubmittedRequestStore>()),
  );
  dependencies.registerLazySingleton<InstallmentDebitRepository>(
    () => MockInstallmentDebitRepository(dependencies<SubmittedRequestStore>()),
  );
  dependencies.registerLazySingleton<FetchInstallmentDebitCatalogUseCase>(
    () => FetchInstallmentDebitCatalogUseCase(
      dependencies<InstallmentDebitRepository>(),
    ),
  );
  dependencies.registerLazySingleton<InquireLoanBackingUseCase>(
    () => InquireLoanBackingUseCase(dependencies<InstallmentDebitRepository>()),
  );
  dependencies.registerLazySingleton<SubmitDebitPriorityUseCase>(
    () =>
        SubmitDebitPriorityUseCase(dependencies<InstallmentDebitRepository>()),
  );
  dependencies.registerLazySingleton<SubmitLoanBackingUseCase>(
    () => SubmitLoanBackingUseCase(dependencies<InstallmentDebitRepository>()),
  );
  dependencies.registerLazySingleton<SupportReportsRepository>(
    () => MockSupportReportsRepository(),
  );
  dependencies.registerLazySingleton<FetchSupportReportsUseCase>(
    () => FetchSupportReportsUseCase(dependencies<SupportReportsRepository>()),
  );
  dependencies.registerLazySingleton<ReturnSupportCreditUseCase>(
    () => ReturnSupportCreditUseCase(dependencies<SupportReportsRepository>()),
  );
  dependencies.registerLazySingleton<SupporterRepository>(
    () => MockSupporterRepository(dependencies<SubmittedRequestStore>()),
  );
  dependencies.registerLazySingleton<FetchSupporterCatalogUseCase>(
    () => FetchSupporterCatalogUseCase(dependencies<SupporterRepository>()),
  );
  dependencies.registerLazySingleton<InquireSupporterRecipientUseCase>(
    () => InquireSupporterRecipientUseCase(dependencies<SupporterRepository>()),
  );
  dependencies.registerLazySingleton<ImportSupporterCsvUseCase>(
    () => ImportSupporterCsvUseCase(dependencies<SupporterRepository>()),
  );
  dependencies.registerLazySingleton<SubmitSupporterUseCase>(
    () => SubmitSupporterUseCase(dependencies<SupporterRepository>()),
  );
  dependencies.registerLazySingleton<DepositCreditRepository>(
    () => MockDepositCreditRepository(dependencies<SubmittedRequestStore>()),
  );
  dependencies.registerLazySingleton<FetchDepositCreditCatalogUseCase>(
    () => FetchDepositCreditCatalogUseCase(
      dependencies<DepositCreditRepository>(),
    ),
  );
  dependencies.registerLazySingleton<SubmitDepositCreditUseCase>(
    () => SubmitDepositCreditUseCase(dependencies<DepositCreditRepository>()),
  );
  dependencies.registerLazySingleton<FetchGuaranteeDocumentsUseCase>(
    () => FetchGuaranteeDocumentsUseCase(
      dependencies<GuaranteeDocumentsRepository>(),
    ),
  );
  dependencies.registerLazySingleton<InquireGuaranteeDocumentUseCase>(
    () => InquireGuaranteeDocumentUseCase(
      dependencies<GuaranteeDocumentsRepository>(),
    ),
  );
  dependencies.registerLazySingleton<SubmitGuaranteeReturnUseCase>(
    () => SubmitGuaranteeReturnUseCase(
      dependencies<GuaranteeDocumentsRepository>(),
    ),
  );
  dependencies.registerLazySingleton<LoanCorrectionRepository>(
    () => MockLoanCorrectionRepository(
      dependencies<SubmittedRequestStore>(),
      dependencies<LoanApplicationRepository>(),
    ),
  );
  dependencies.registerLazySingleton<FetchLoanCorrectionCatalogUseCase>(
    () => FetchLoanCorrectionCatalogUseCase(
      dependencies<LoanCorrectionRepository>(),
    ),
  );
  dependencies.registerLazySingleton<SubmitLoanCorrectionUseCase>(
    () => SubmitLoanCorrectionUseCase(dependencies<LoanCorrectionRepository>()),
  );
  dependencies.registerLazySingleton<LoanDeferralRepository>(
    () => MockLoanDeferralRepository(dependencies<SubmittedRequestStore>()),
  );
  dependencies.registerLazySingleton<FetchLoanDeferralCatalogUseCase>(
    () =>
        FetchLoanDeferralCatalogUseCase(dependencies<LoanDeferralRepository>()),
  );
  dependencies.registerLazySingleton<SubmitLoanDeferralUseCase>(
    () => SubmitLoanDeferralUseCase(dependencies<LoanDeferralRepository>()),
  );
  dependencies.registerLazySingleton<LoanApplicationRepository>(
    MockLoanApplicationRepository.new,
  );
  dependencies.registerFactory<FetchLoanCatalogUseCase>(
    () => FetchLoanCatalogUseCase(dependencies<LoanApplicationRepository>()),
  );
  dependencies.registerFactory<QuoteLoanUseCase>(
    () => QuoteLoanUseCase(dependencies<LoanApplicationRepository>()),
  );
  dependencies.registerFactory<FetchLoanInquiriesUseCase>(
    () => FetchLoanInquiriesUseCase(dependencies<LoanApplicationRepository>()),
  );
  dependencies.registerFactory<CheckLoanGuarantorUseCase>(
    () => CheckLoanGuarantorUseCase(dependencies<LoanApplicationRepository>()),
  );
  dependencies.registerFactory<CheckLoanCollateralUseCase>(
    () => CheckLoanCollateralUseCase(dependencies<LoanApplicationRepository>()),
  );
  dependencies.registerFactory<SaveLoanDraftUseCase>(
    () => SaveLoanDraftUseCase(dependencies<LoanApplicationRepository>()),
  );
  dependencies.registerFactory<RequestLoanSigningOtpUseCase>(
    () =>
        RequestLoanSigningOtpUseCase(dependencies<LoanApplicationRepository>()),
  );
  dependencies.registerFactory<SubmitLoanApplicationUseCase>(
    () =>
        SubmitLoanApplicationUseCase(dependencies<LoanApplicationRepository>()),
  );
  dependencies.registerFactory<CancelLoanApplicationUseCase>(
    () =>
        CancelLoanApplicationUseCase(dependencies<LoanApplicationRepository>()),
  );

  dependencies.registerLazySingleton<CardRestrictionsRepository>(
    MockCardRestrictionsRepository.new,
  );
  dependencies.registerLazySingleton<FetchCardRestrictionCatalogUseCase>(
    () => FetchCardRestrictionCatalogUseCase(
      dependencies<CardRestrictionsRepository>(),
    ),
  );
  dependencies.registerLazySingleton<SubmitCardRestrictionUseCase>(
    () => SubmitCardRestrictionUseCase(
      dependencies<CardRestrictionsRepository>(),
    ),
  );
  dependencies.registerLazySingleton<WalletRepository>(
    MockWalletRepository.new,
  );
  dependencies.registerFactory<FetchWalletCatalogUseCase>(
    () => FetchWalletCatalogUseCase(dependencies<WalletRepository>()),
  );
  dependencies.registerFactory<RequestWalletOtpUseCase>(
    () => RequestWalletOtpUseCase(dependencies<WalletRepository>()),
  );
  dependencies.registerFactory<ChargeWalletUseCase>(
    () => ChargeWalletUseCase(dependencies<WalletRepository>()),
  );
  dependencies.registerFactory<WithdrawWalletUseCase>(
    () => WithdrawWalletUseCase(dependencies<WalletRepository>()),
  );
  dependencies.registerFactory<InquireWalletRecipientUseCase>(
    () => InquireWalletRecipientUseCase(dependencies<WalletRepository>()),
  );
  dependencies.registerFactory<TransferWalletUseCase>(
    () => TransferWalletUseCase(dependencies<WalletRepository>()),
  );
  dependencies.registerFactory<ChangeWalletLinkedDepositUseCase>(
    () => ChangeWalletLinkedDepositUseCase(dependencies<WalletRepository>()),
  );
  dependencies.registerFactory<FetchWalletTransactionsUseCase>(
    () => FetchWalletTransactionsUseCase(dependencies<WalletRepository>()),
  );

  dependencies.registerLazySingleton(createBankDio);
  dependencies.registerLazySingleton(createCustomerSessionStore);
  dependencies.registerLazySingleton<SessionRepository>(
    () => LocalSessionRepository(dependencies<AccessTokenStore>()),
  );
  dependencies.registerLazySingleton(
    () => FetchSessionAccountUseCase(dependencies<SessionRepository>()),
  );
  dependencies.registerLazySingleton(
    () => SignOutUseCase(dependencies<SessionRepository>()),
  );
  dependencies.registerLazySingleton(
    () => createAccessTokenStore(
      customerSessionStore: dependencies<CustomerSessionStore>(),
    ),
  );
  dependencies.registerLazySingleton<PostalOfficesRepository>(
    MockPostalOfficesRepository.new,
  );
  dependencies.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSource(dependencies()),
  );
  dependencies.registerLazySingleton<AuthRepository>(
    () => RemoteAuthRepository(dependencies(), dependencies()),
  );
  dependencies.registerLazySingleton<FetchLoginCaptchaUseCase>(
    () => FetchLoginCaptchaUseCase(dependencies<AuthRepository>()),
  );
  dependencies.registerLazySingleton<RequestLoginOtpUseCase>(
    () => RequestLoginOtpUseCase(dependencies<AuthRepository>()),
  );
  dependencies.registerLazySingleton<VerifyLoginOtpUseCase>(
    () => VerifyLoginOtpUseCase(dependencies<AuthRepository>()),
  );
  dependencies.registerLazySingleton<ModernBankingRepository>(
    MockModernBankingRepository.new,
  );
  dependencies.registerLazySingleton<FetchMobileBankCatalogUseCase>(
    () =>
        FetchMobileBankCatalogUseCase(dependencies<ModernBankingRepository>()),
  );
  dependencies.registerLazySingleton<UploadTransferDestinationsUseCase>(
    () => UploadTransferDestinationsUseCase(
      dependencies<OnSiteTransferRepository>(),
    ),
  );
  dependencies.registerLazySingleton<FetchPostalProvincesUseCase>(
    () => FetchPostalProvincesUseCase(dependencies<PostalOfficesRepository>()),
  );
  dependencies.registerLazySingleton<FetchPostalOfficesUseCase>(
    () => FetchPostalOfficesUseCase(dependencies<PostalOfficesRepository>()),
  );
  dependencies.registerLazySingleton<FetchChequeClearanceCatalogUseCase>(
    () => FetchChequeClearanceCatalogUseCase(
      dependencies<ChequeClearanceRepository>(),
    ),
  );
  dependencies.registerLazySingleton<SubmitChequeClearanceUseCase>(
    () =>
        SubmitChequeClearanceUseCase(dependencies<ChequeClearanceRepository>()),
  );
  dependencies.registerLazySingleton<FetchChequeCancellationCatalogUseCase>(
    () => FetchChequeCancellationCatalogUseCase(
      dependencies<ChequeCancellationRepository>(),
    ),
  );
  dependencies.registerLazySingleton<FetchCancellableChequesUseCase>(
    () => FetchCancellableChequesUseCase(
      dependencies<ChequeCancellationRepository>(),
    ),
  );
  dependencies.registerLazySingleton<SubmitChequeCancellationUseCase>(
    () => SubmitChequeCancellationUseCase(
      dependencies<ChequeCancellationRepository>(),
    ),
  );
  dependencies.registerLazySingleton<FetchChequeBookCatalogUseCase>(
    () => FetchChequeBookCatalogUseCase(dependencies<ChequeBookRepository>()),
  );
  dependencies.registerLazySingleton<CheckChequeBookResidencyUseCase>(
    () => CheckChequeBookResidencyUseCase(dependencies<ChequeBookRepository>()),
  );
  dependencies.registerLazySingleton<DeleteChequeBookResidenceUseCase>(
    () =>
        DeleteChequeBookResidenceUseCase(dependencies<ChequeBookRepository>()),
  );
  dependencies.registerLazySingleton<SaveChequeBookDeliveryAddressUseCase>(
    () => SaveChequeBookDeliveryAddressUseCase(
      dependencies<ChequeBookRepository>(),
    ),
  );
  dependencies.registerLazySingleton<FetchChequeBookQuoteUseCase>(
    () => FetchChequeBookQuoteUseCase(dependencies<ChequeBookRepository>()),
  );
  dependencies.registerLazySingleton<SubmitChequeBookUseCase>(
    () => SubmitChequeBookUseCase(dependencies<ChequeBookRepository>()),
  );
  dependencies.registerFactory<SubmitVirtualCardsUseCase>(
    () => SubmitVirtualCardsUseCase(dependencies<VirtualCardRepository>()),
  );
  dependencies.registerFactory<SubmitCardDepositChangeUseCase>(
    () =>
        SubmitCardDepositChangeUseCase(dependencies<CardServicesRepository>()),
  );
  dependencies.registerFactory<TransferGiftBalanceUseCase>(
    () => TransferGiftBalanceUseCase(dependencies<CardServicesRepository>()),
  );
  dependencies.registerFactory<SubmitAverageBalanceUseCase>(
    () => SubmitAverageBalanceUseCase(
      dependencies<DepositCertificatesRepository>(),
    ),
  );
  dependencies.registerFactory<SubmitFinancialCertificateUseCase>(
    () => SubmitFinancialCertificateUseCase(
      dependencies<FinancialCertificateRepository>(),
    ),
  );
  dependencies.registerFactory<SubmitMobileBankIdentityUseCase>(
    () => SubmitMobileBankIdentityUseCase(
      dependencies<ModernBankingRepository>(),
    ),
  );
  dependencies.registerFactory<SubmitTransferLimitsUseCase>(
    () => SubmitTransferLimitsUseCase(dependencies<ModernBankingRepository>()),
  );
  dependencies.registerFactory<SubmitMobileBankDeactivationUseCase>(
    () => SubmitMobileBankDeactivationUseCase(
      dependencies<ModernBankingRepository>(),
    ),
  );
  dependencies.registerFactory<FetchOnSiteTransferCatalogUseCase>(
    () => FetchOnSiteTransferCatalogUseCase(
      dependencies<OnSiteTransferRepository>(),
    ),
  );
  dependencies.registerFactory<ResolveTransferDestinationUseCase>(
    () => ResolveTransferDestinationUseCase(
      dependencies<OnSiteTransferRepository>(),
    ),
  );
  dependencies.registerFactory<SubmitOnSiteTransferUseCase>(
    () => SubmitOnSiteTransferUseCase(dependencies<OnSiteTransferRepository>()),
  );
  dependencies.registerFactory<FetchRequestReportsUseCase>(
    () => FetchRequestReportsUseCase(dependencies<RequestReportsRepository>()),
  );
  dependencies.registerFactory<CancelReportedRequestUseCase>(
    () =>
        CancelReportedRequestUseCase(dependencies<RequestReportsRepository>()),
  );
  dependencies.registerFactory<FetchProfileAddressesUseCase>(
    () => FetchProfileAddressesUseCase(
      dependencies<PersonalInformationRepository>(),
    ),
  );
  dependencies.registerFactory<SaveProfileAddressUseCase>(
    () => SaveProfileAddressUseCase(
      dependencies<PersonalInformationRepository>(),
    ),
  );
  dependencies.registerFactory<DeleteProfileAddressUseCase>(
    () => DeleteProfileAddressUseCase(
      dependencies<PersonalInformationRepository>(),
    ),
  );
  dependencies.registerFactory<ReviewProfileAddressUseCase>(
    () => ReviewProfileAddressUseCase(
      dependencies<PersonalInformationRepository>(),
    ),
  );
  dependencies.registerFactory<FetchPhoneSettingsUseCase>(
    () => FetchPhoneSettingsUseCase(
      dependencies<PersonalInformationRepository>(),
    ),
  );
  dependencies.registerFactory<RequestPhoneChangeOtpUseCase>(
    () => RequestPhoneChangeOtpUseCase(
      dependencies<PersonalInformationRepository>(),
    ),
  );
  dependencies.registerFactory<ChangePhoneUseCase>(
    () => ChangePhoneUseCase(dependencies<PersonalInformationRepository>()),
  );
  dependencies.registerFactory<FetchJobInformationUseCase>(
    () => FetchJobInformationUseCase(
      dependencies<PersonalInformationRepository>(),
    ),
  );
  dependencies.registerFactory<SaveJobInformationUseCase>(
    () => SaveJobInformationUseCase(
      dependencies<PersonalInformationRepository>(),
    ),
  );
  dependencies.registerFactory<DeleteJobInformationUseCase>(
    () => DeleteJobInformationUseCase(
      dependencies<PersonalInformationRepository>(),
    ),
  );
  dependencies.registerLazySingleton<PersonalInformationRepository>(
    MockPersonalInformationRepository.new,
  );
  dependencies.registerLazySingleton<RequestReportsRepository>(
    () => MockRequestReportsRepository(
      submittedRequests: dependencies<SubmittedRequestStore>(),
    ),
  );
  dependencies.registerLazySingleton<OnSiteTransferRepository>(
    MockOnSiteTransferRepository.new,
  );
  dependencies.registerLazySingleton<ChequeCancellationRepository>(
    MockChequeCancellationRepository.new,
  );
  dependencies.registerLazySingleton<ChequeBookRepository>(
    MockChequeBookRepository.new,
  );
  dependencies.registerLazySingleton<ChequeClearanceRepository>(
    MockChequeClearanceRepository.new,
  );
  dependencies.registerLazySingleton<DepositMandateRepository>(
    MockDepositMandateRepository.new,
  );
  dependencies.registerLazySingleton<DepositRestrictionsRepository>(
    MockDepositRestrictionsRepository.new,
  );
  dependencies.registerLazySingleton<SurplusDepositsRepository>(
    MockSurplusDepositsRepository.new,
  );
  dependencies.registerLazySingleton<AgentSettingsRepository>(
    MockAgentSettingsRepository.new,
  );
  dependencies.registerLazySingleton<LoadDepositsUseCase>(
    () => LoadDepositsUseCase(dependencies<DepositsRepository>()),
  );
  dependencies.registerLazySingleton<FetchDepositRestrictionCatalogUseCase>(
    () => FetchDepositRestrictionCatalogUseCase(
      dependencies<DepositRestrictionsRepository>(),
    ),
  );
  dependencies.registerLazySingleton<SubmitDepositRestrictionUseCase>(
    () => SubmitDepositRestrictionUseCase(
      dependencies<DepositRestrictionsRepository>(),
    ),
  );
  dependencies.registerLazySingleton<FetchPrimaryDepositsUseCase>(
    () =>
        FetchPrimaryDepositsUseCase(dependencies<SurplusDepositsRepository>()),
  );
  dependencies.registerLazySingleton<FetchSurplusDepositsUseCase>(
    () =>
        FetchSurplusDepositsUseCase(dependencies<SurplusDepositsRepository>()),
  );
  dependencies.registerLazySingleton<SubmitCloseSurplusDepositsUseCase>(
    () => SubmitCloseSurplusDepositsUseCase(
      dependencies<SurplusDepositsRepository>(),
    ),
  );
  dependencies.registerLazySingleton<FetchDepositMandateCatalogUseCase>(
    () => FetchDepositMandateCatalogUseCase(
      dependencies<DepositMandateRepository>(),
    ),
  );
  dependencies.registerLazySingleton<SubmitDepositMandateUseCase>(
    () => SubmitDepositMandateUseCase(dependencies<DepositMandateRepository>()),
  );
  // This operation retains a pending reviewed payload: each flow needs its own instance.
  dependencies.registerFactory<CloseRemainingDepositsUseCase>(
    () => CloseRemainingDepositsUseCase(
      dependencies<FetchSurplusDepositsUseCase>(),
      dependencies<SubmitCloseSurplusDepositsUseCase>(),
    ),
  );
  dependencies.registerLazySingleton<DepositsRepository>(
    MockDepositsRepository.new,
  );
  dependencies.registerLazySingleton<AgentRepository>(MockAgentRepository.new);
  // The shared catalog operation validates two distinct service repositories.
  dependencies.registerLazySingleton<LoadCertificateCatalogUseCase>(
    () => LoadCertificateCatalogUseCase(
      dependencies<DepositCertificatesRepository>(),
    ),
    instanceName: 'average-balance',
  );
  dependencies.registerLazySingleton<LoadCertificateCatalogUseCase>(
    () => LoadCertificateCatalogUseCase(
      dependencies<FinancialCertificateRepository>(),
    ),
    instanceName: 'financial-certificate',
  );
  dependencies.registerLazySingleton<SubmitAgentsUseCase>(
    () => SubmitAgentsUseCase(dependencies<AgentRepository>()),
  );
  dependencies.registerLazySingleton<FetchAgentsUseCase>(
    () => FetchAgentsUseCase(dependencies<AgentSettingsRepository>()),
  );
  dependencies.registerLazySingleton<DepositCertificatesRepository>(
    () => RemoteDepositCertificatesRepository(
      dependencies<InvoiceRemoteDataSource>(),
      dependencies(),
      // Only tariffs/wallet remain illustrative; account/address lists come
      // from the active check-sms session, not the local catalog.
      CertificateCatalog(deposits: const [], addresses: const []),
    ),
  );
  dependencies.registerLazySingleton<InvoiceRemoteDataSource>(
    () => InvoiceRemoteDataSource(dependencies()),
  );
  dependencies.registerLazySingleton<FinancialCertificateRepository>(
    MockFinancialCertificateRepository.new,
  );
  dependencies.registerLazySingleton<CardsRepository>(MockCardsRepository.new);
  dependencies.registerFactory<LoadCardsUseCase>(
    () => LoadCardsUseCase(dependencies<CardsRepository>()),
  );
  dependencies.registerLazySingleton<CardIssuanceRepository>(
    MockCardIssuanceRepository.new,
  );
  dependencies.registerLazySingleton<CardServicesRepository>(
    MockCardServicesRepository.new,
  );
  dependencies.registerLazySingleton<PasswordServicesRepository>(
    MockPasswordServicesRepository.new,
  );
  dependencies.registerLazySingleton<VirtualCardRepository>(
    MockVirtualCardRepository.new,
  );

  dependencies.registerFactory<LoadVirtualCardCatalogUseCase>(
    () => LoadVirtualCardCatalogUseCase(dependencies<VirtualCardRepository>()),
  );
  dependencies.registerFactory<QuoteVirtualCardsUseCase>(
    () => QuoteVirtualCardsUseCase(dependencies<VirtualCardRepository>()),
  );

  dependencies.registerFactory<LoadIssuanceCatalogUseCase>(
    () => LoadIssuanceCatalogUseCase(dependencies<CardIssuanceRepository>()),
  );
  dependencies.registerFactory<SubmitCardIssuanceUseCase>(
    () => SubmitCardIssuanceUseCase(dependencies<CardIssuanceRepository>()),
  );
  dependencies.registerFactory<LoadCardServiceCatalogUseCase>(
    () => LoadCardServiceCatalogUseCase(dependencies<CardServicesRepository>()),
  );
  dependencies.registerFactory<LoadPasswordCatalogUseCase>(
    () =>
        LoadPasswordCatalogUseCase(dependencies<PasswordServicesRepository>()),
  );
  dependencies.registerFactory<CheckPasswordRequestUseCase>(
    () =>
        CheckPasswordRequestUseCase(dependencies<PasswordServicesRepository>()),
  );
  dependencies.registerFactory<SubmitSecondPasswordUseCase>(
    () =>
        SubmitSecondPasswordUseCase(dependencies<PasswordServicesRepository>()),
  );

  dependencies.registerLazySingleton<DashboardHomeRepository>(
    () => const MockDashboardHomeRepository(),
  );
  dependencies.registerLazySingleton<DashboardCardsRepository>(
    () => const MockDashboardCardsRepository(),
  );
  dependencies.registerLazySingleton<DashboardDepositsRepository>(
    () => const MockDashboardDepositsRepository(),
  );
  dependencies.registerLazySingleton<DashboardLoansRepository>(
    () => const MockDashboardLoansRepository(),
  );
  dependencies.registerLazySingleton<DashboardRepositories>(
    () => DashboardRepositories(
      home: dependencies<DashboardHomeRepository>(),
      cards: dependencies<DashboardCardsRepository>(),
      deposits: dependencies<DashboardDepositsRepository>(),
      loans: dependencies<DashboardLoansRepository>(),
    ),
  );
  dependencies.registerFactory<LoadDashboardHomeUseCase>(
    () => LoadDashboardHomeUseCase(dependencies<DashboardRepositories>().home),
  );
  dependencies.registerFactory<LoadDashboardItemsUseCase<BankCard>>(
    () => LoadDashboardItemsUseCase(
      dependencies<DashboardRepositories>().cards.getCards,
    ),
  );
  dependencies.registerFactory<LoadDashboardItemsUseCase<BankDeposit>>(
    () => LoadDashboardItemsUseCase(
      dependencies<DashboardRepositories>().deposits.getDeposits,
    ),
  );
  dependencies.registerFactory<LoadDashboardItemsUseCase<BankLoan>>(
    () => LoadDashboardItemsUseCase(
      dependencies<DashboardRepositories>().loans.getLoans,
    ),
  );
}
