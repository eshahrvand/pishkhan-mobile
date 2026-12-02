import 'package:pishkhan_mobile/core/security/access_token_store.dart';
import 'package:pishkhan_mobile/core/security/customer_session_store.dart';
import 'package:pishkhan_mobile/features/deposits/domain/usecases/average_balance_usecase.dart';
import 'package:pishkhan_mobile/features/deposits/domain/entities/certificate_data.dart';

import '../../deposits/average_balance_cubit_test.dart'
    show CertificateTestRepository;
import '../../deposits/financial_certificate_cubit_test.dart'
    show FinancialTestRepository;

import 'package:pishkhan_mobile/features/cards/domain/usecases/card_features_usecase.dart';
import 'package:pishkhan_mobile/features/cards/domain/usecases/virtual_card_request_usecase.dart';
import 'package:pishkhan_mobile/features/cards/domain/entities/virtual_card_data.dart';

import '../../cards/presentation/flows/card_features/support/test_cards_repository.dart';
import '../../cards/presentation/flows/virtual_card_request/cubit/virtual_card_cubit_test.dart'
    show TestVirtualRepository;

import '../../support/registered_dependency.dart';
import '../../support/auth_test_dependencies.dart';

import 'package:pishkhan_mobile/core/result/result.dart';
import 'package:pishkhan_mobile/features/auth/domain/entities/login_captcha.dart';
import 'package:pishkhan_mobile/features/auth/domain/entities/login_identity.dart';
import 'package:pishkhan_mobile/features/auth/domain/repositories/auth_repository.dart';
import 'package:pishkhan_mobile/features/auth/domain/usecases/login_usecase.dart';

import 'package:pishkhan_mobile/features/deposits/domain/repositories/deposit_mandate_repository.dart';
import 'package:pishkhan_mobile/features/deposits/presentation/deposit_mandate/cubit/deposit_mandate_cubit.dart';

import 'package:pishkhan_mobile/features/deposits/domain/repositories/deposit_restrictions_repository.dart';
import 'package:pishkhan_mobile/features/deposits/presentation/deposit_restriction/cubit/deposit_restriction_cubit.dart';

import 'package:pishkhan_mobile/features/deposits/domain/repositories/surplus_deposits_repository.dart';
import 'package:pishkhan_mobile/features/deposits/presentation/close_surplus_deposits/cubit/close_surplus_deposits_cubit.dart';

import 'package:pishkhan_mobile/features/deposits/domain/repositories/deposits_repository.dart';
import 'package:pishkhan_mobile/features/deposits/domain/repositories/deposit_certificates_repository.dart';
import 'package:pishkhan_mobile/features/deposits/domain/repositories/financial_certificate_repository.dart';
import 'package:pishkhan_mobile/features/auth/presentation/login/cubit/auth_cubit.dart';
import 'package:pishkhan_mobile/features/cards/presentation/card_features/cubit/card_features_cubit.dart';
import 'package:pishkhan_mobile/features/cards/presentation/card_issuance/cubit/card_issuance_cubit.dart';
import 'package:pishkhan_mobile/features/cards/presentation/password_services/cubit/second_password_cubit.dart';
import 'package:pishkhan_mobile/features/cards/presentation/virtual_card_request/cubit/virtual_card_cubit.dart';
import 'package:pishkhan_mobile/features/cards/domain/repositories/cards_repository.dart';
import 'package:pishkhan_mobile/features/cards/domain/repositories/card_issuance_repository.dart';
import 'package:pishkhan_mobile/features/cards/domain/repositories/password_services_repository.dart';
import 'package:pishkhan_mobile/features/cards/domain/repositories/virtual_card_repository.dart';
import 'package:pishkhan_mobile/features/cards/domain/entities/listed_card.dart';
import 'package:pishkhan_mobile/features/deposits/presentation/deposit_list/cubit/deposit_list_cubit.dart';
import 'package:pishkhan_mobile/features/deposits/presentation/average_balance/cubit/average_balance_cubit.dart';
import 'package:pishkhan_mobile/features/deposits/presentation/financial_certificate/cubit/financial_certificate_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pishkhan_mobile/core/di/injection_container.dart';
import 'package:pishkhan_mobile/features/dashboard/data/repositories/mock_dashboard_repositories.dart';
import 'package:pishkhan_mobile/features/dashboard/domain/repositories/dashboard_repositories.dart';
import 'package:pishkhan_mobile/features/dashboard/presentation/home/cubit/home_cubit.dart';
import 'package:pishkhan_mobile/features/dashboard/presentation/shared/dashboard_tab.dart';

void main() {
  late GetIt container;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    container = GetIt.asNewInstance();
    configureDependencies(container: container);
    configureDependencies();
  });
  tearDown(() async {
    await container.reset();
    await getIt.reset();
  });

  test('locator does not register presentation Cubits', () {
    expect(container.isRegistered<DepositMandateCubit>(), isFalse);
    expect(
      container<DepositMandateRepository>(),
      same(container<DepositMandateRepository>()),
    );
    expect(container.isRegistered<DepositRestrictionCubit>(), isFalse);
    expect(
      container<DepositRestrictionsRepository>(),
      same(container<DepositRestrictionsRepository>()),
    );
    expect(container.isRegistered<CloseSurplusDepositsCubit>(), isFalse);
    expect(
      container<SurplusDepositsRepository>(),
      same(container<SurplusDepositsRepository>()),
    );
    expect(container.isRegistered<AuthCubit>(), isFalse);
    expect(container.isRegistered<HomeCubit>(), isFalse);
    expect(container.isRegistered<CardFeaturesCubit>(), isFalse);
    expect(container.isRegistered<CardIssuanceCubit>(), isFalse);
    expect(container.isRegistered<DepositListCubit>(), isFalse);
    expect(container.isRegistered<AverageBalanceCubit>(), isFalse);
    expect(container.isRegistered<FinancialCertificateCubit>(), isFalse);
  });

  test('named certificate catalog use cases keep the two service repositories separate', () async {
    final average = CertificateTestRepository(
      catalog: CertificateCatalog(
        deposits: const [],
        addresses: const [],
        walletBalanceRial: 17,
      ),
    );
    final financial = FinancialTestRepository(
      catalog: CertificateCatalog(
        deposits: const [],
        addresses: const [],
        walletBalanceRial: 29,
      ),
    );
    await container.unregister<DepositCertificatesRepository>();
    container.registerSingleton<DepositCertificatesRepository>(average);
    await container.unregister<FinancialCertificateRepository>();
    container.registerSingleton<FinancialCertificateRepository>(financial);
    final averageUseCase = container<LoadCertificateCatalogUseCase>(
      instanceName: 'average-balance',
    );
    final financialUseCase = container<LoadCertificateCatalogUseCase>(
      instanceName: 'financial-certificate',
    );
    final first = await averageUseCase() as Success<CertificateCatalog>;
    final second = await financialUseCase() as Success<CertificateCatalog>;
    expect(first.data.walletBalanceRial, 17);
    expect(second.data.walletBalanceRial, 29);
    expect(
      averageUseCase,
      same(
        container<LoadCertificateCatalogUseCase>(
          instanceName: 'average-balance',
        ),
      ),
    );
    expect(financialUseCase, isNot(same(averageUseCase)));
  });

  test(
    'customer session data is shared by credentials and invoice initial data',
    () async {
      expect(
        container<AccessTokenStore>().customerSessionStore,
        same(container<CustomerSessionStore>()),
      );
      container<CustomerSessionStore>().replace(
        SessionCustomer(
          firstName: 'Initial',
          lastName: 'Customer',
          nationalCode: '0081234562',
          mobile: '09120000000',
        ),
      );
      final result =
          await container<DepositCertificatesRepository>().load()
              as Success<CertificateCatalog>;
      expect(result.data.invoiceData!.applicant.firstName, 'Initial');
      expect(result.data.invoiceData!.applicant.mobile, '09120000000');
      // The real nonempty login-deposit contract is still required, never fabricated.
      expect(result.data.deposits, isEmpty);
    },
  );

  test('registered login use cases use their container repository', () async {
    final repository = FakeAuthRepository();
    await container.unregister<AuthRepository>();
    container.registerSingleton<AuthRepository>(repository);

    final captchaResult = await container<FetchLoginCaptchaUseCase>()();
    final captcha = (captchaResult as Success<LoginCaptcha>).data;
    expect(captcha.sessionId, 'server-captcha-1');
    expect(repository.captchaCalls, 1);

    final otpResult = await container<RequestLoginOtpUseCase>()(
      testLoginIdentity,
    );
    final challenge = (otpResult as Success<LoginOtpChallenge>).data;
    expect(challenge.identity, testLoginIdentity);
    expect(repository.lastOtpIdentity, testLoginIdentity);
    expect(repository.otpCalls, 1);

    final loginResult = await container<VerifyLoginOtpUseCase>()(
      challenge,
      '123456',
    );
    expect(
      (loginResult as Success<AuthenticatedCustomer>).data.nationalCode,
      testLoginIdentity.nationalCode,
    );
    expect(repository.loginCalls, 1);
  });

  test(
    'card use cases resolve the repositories from their own container',
    () async {
      final cards = FakeCardsRepository()..result = const Success([]);
      await container.unregister<CardsRepository>();
      container.registerSingleton<CardsRepository>(cards);
      final listed = await container<LoadCardsUseCase>()();
      expect((listed as Success<List<ListedCard>>).data, isEmpty);

      final virtual = TestVirtualRepository()..wallet = 42;
      await container.unregister<VirtualCardRepository>();
      container.registerSingleton<VirtualCardRepository>(virtual);
      final catalog = await container<LoadVirtualCardCatalogUseCase>()();
      expect(
        (catalog as Success<VirtualCardCatalog>).data,
        same(virtual.catalog),
      );
      final quote = await container<QuoteVirtualCardsUseCase>()(
        virtual.catalog.deposits.first.id,
        4,
      );
      expect((quote as Success<VirtualCardQuote>).data.walletBalanceRial, 42);
      expect(quote.data.depositId, virtual.catalog.deposits.first.id);
      expect(quote.data.count, 4);
    },
  );

  test(
    'provider-created feature scopes start independently and can be reopened',
    () async {
      final auth = AuthCubit();
      auth.openChangePhone();
      final nextAuth = AuthCubit();
      expect(nextAuth.state, const AuthState.initial());
      await auth.close();
      await nextAuth.close();
      final first =
          withRegisteredDependency<DepositsRepository, DepositListCubit>(
            container<DepositsRepository>(),
            () => DepositListCubit(),
          );
      await first.fetchDeposits();
      first.selectStatusFilter(null);
      final second =
          withRegisteredDependency<DepositsRepository, DepositListCubit>(
            container<DepositsRepository>(),
            () => DepositListCubit(),
          );
      expect(second.state, const DepositListState.initial());
      await first.close();
      await second.fetchDeposits();
      expect(second.state.visibleDeposits, isNotEmpty);
      await second.close();
      final average =
          withRegisteredDependency<
            DepositCertificatesRepository,
            AverageBalanceCubit
          >(
            container<DepositCertificatesRepository>(),
            () => AverageBalanceCubit(),
          );
      final financial =
          withRegisteredDependency<
            FinancialCertificateRepository,
            FinancialCertificateCubit
          >(
            container<FinancialCertificateRepository>(),
            () => FinancialCertificateCubit(),
          );
      expect(average.state, const AverageBalanceState.initial());
      expect(financial.state, const FinancialCertificateState.initial());
      await average.close();
      await financial.close();
    },
  );

  test(
    'constructors preserve supplied snapshots until explicit initialization',
    () async {
      const cardsSeed = CardFeaturesState.initial(searchQuery: '123');
      final cards =
          withRegisteredDependency<CardsRepository, CardFeaturesCubit>(
            container<CardsRepository>(),
            () => CardFeaturesCubit(
              initialState: cardsSeed,
              initialCategory: CardCategory.gift,
            ),
          );
      const issuanceSeed = CardIssuanceState.initial(totalRial: 123);
      final issuance =
          withRegisteredDependency<CardIssuanceRepository, CardIssuanceCubit>(
            container<CardIssuanceRepository>(),
            () => CardIssuanceCubit(initialState: issuanceSeed),
          );
      const passwordSeed = SecondPasswordState.initial(isPasswordVisible: true);
      final password =
          withRegisteredDependency<
            PasswordServicesRepository,
            SecondPasswordCubit
          >(
            container<PasswordServicesRepository>(),
            () => SecondPasswordCubit(initialState: passwordSeed),
          );
      const virtualSeed = VirtualCardState.initial(countText: '2');
      final virtual =
          withRegisteredDependency<VirtualCardRepository, VirtualCardCubit>(
            container<VirtualCardRepository>(),
            () => VirtualCardCubit(initialState: virtualSeed),
          );
      expect(cards.state, cardsSeed);
      expect(issuance.state, issuanceSeed);
      expect(password.state, passwordSeed);
      expect(virtual.state, virtualSeed);
      await cards.fetchCards();
      expect(cards.state.category, CardCategory.gift);
      expect(cards.state.footerAction, isNotNull);
      await cards.close();
      await issuance.close();
      await password.close();
      await virtual.close();
    },
  );

  test('repository bundle resolves the registered interface instances', () {
    final repositories = container<DashboardRepositories>();
    expect(identical(repositories, container<DashboardRepositories>()), isTrue);
    expect(
      identical(repositories.home, container<DashboardHomeRepository>()),
      isTrue,
    );
    expect(
      identical(repositories.cards, container<DashboardCardsRepository>()),
      isTrue,
    );
    expect(
      identical(
        repositories.deposits,
        container<DashboardDepositsRepository>(),
      ),
      isTrue,
    );
    expect(
      identical(repositories.loans, container<DashboardLoansRepository>()),
      isTrue,
    );
  });

  test('Direct Home construction creates independent state and does not reuse a closed Cubit', () async {
    final first = withRegisteredDependency<DashboardRepositories, HomeCubit>(
      container<DashboardRepositories>(),
      () => HomeCubit(),
    );
    final second = withRegisteredDependency<DashboardRepositories, HomeCubit>(
      container<DashboardRepositories>(),
      () => HomeCubit(),
    );
    addTearDown(second.close);
    first.selectTab(AppPrimaryTab.cards);
    expect(second.state.selectedTab, AppPrimaryTab.dashboard);
    await first.close();
    final next = withRegisteredDependency<DashboardRepositories, HomeCubit>(
      container<DashboardRepositories>(),
      () => HomeCubit(),
    );
    addTearDown(next.close);
    expect(next.state.selectedTab, AppPrimaryTab.dashboard);
    await next.fetchDashboard();
    expect(next.state.visibleCards, isNotEmpty);
  });

  test(
    'a replacement interface registration supplies the Cubit data',
    () async {
      await container.unregister<DashboardHomeRepository>();
      container.registerSingleton<DashboardHomeRepository>(
        const MockDashboardHomeRepository(favorites: ['card-issue']),
      );
      final cubit = withRegisteredDependency<DashboardRepositories, HomeCubit>(
        container<DashboardRepositories>(),
        () => HomeCubit(),
      );
      addTearDown(cubit.close);
      await cubit.fetchHome();
      expect(cubit.state.homeData!.favorites, ['card-issue']);
    },
  );
}
