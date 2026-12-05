import 'package:pishkhan_mobile/core/di/injection_container.dart';

import 'package:pishkhan_mobile/features/dashboard/domain/entities/bank_card.dart';
import 'package:pishkhan_mobile/features/dashboard/domain/entities/bank_deposit.dart';

import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:pishkhan_mobile/core/enums/request_status.dart';
import 'package:pishkhan_mobile/core/result/failure.dart';
import 'package:pishkhan_mobile/core/result/result.dart';
import 'package:pishkhan_mobile/features/dashboard/data/repositories/mock_dashboard_repositories.dart';
import 'package:pishkhan_mobile/features/dashboard/domain/entities/dashboard_home_data.dart';
import 'package:pishkhan_mobile/features/dashboard/domain/repositories/dashboard_repositories.dart';
import 'package:pishkhan_mobile/features/dashboard/presentation/home/cubit/home_cubit.dart';
import 'package:pishkhan_mobile/features/dashboard/presentation/home/cubit/home_effect.dart';
import 'package:pishkhan_mobile/features/dashboard/presentation/shared/dashboard_services.dart';
import 'package:pishkhan_mobile/features/dashboard/presentation/shared/dashboard_service_group.dart';
import 'package:pishkhan_mobile/features/dashboard/presentation/shared/dashboard_tab.dart';

import '../../../../../support/registered_dependency.dart';
import '../../../../support/dashboard_test_repositories.dart';

class ControlledHomeRepository implements DashboardHomeRepository {
  final requests = <Completer<Result<DashboardHomeData?>>>[];

  @override
  Future<Result<DashboardHomeData?>> getHome() => requests.removeAt(0).future;
}

HomeCubit createHome({DashboardHomeRepository? repository}) {
  final cubit = withRegisteredDependency<DashboardRepositories, HomeCubit>(
    homeRepositories(home: repository),
    () => HomeCubit(),
  );
  addTearDown(cubit.close);
  return cubit;
}

void main() {
  setUp(configureDependencies);
  tearDown(getIt.reset);

  test('edge drag accumulates distance and opens only once per gesture', () {
    final cubit = createHome();
    cubit.resetDrawerDrag();
    cubit.updateDrawerDrag(-8);
    expect(cubit.state.isDrawerOpen, isFalse);
    cubit.updateDrawerDrag(-8);
    expect(cubit.state.isDrawerOpen, isTrue);
    cubit.closeDrawer();
    cubit.updateDrawerDrag(-30);
    cubit.applyDrawerDragEnd(-800);
    expect(cubit.state.isDrawerOpen, isFalse);

    cubit.resetDrawerDrag();
    cubit.updateDrawerDrag(-16);
    expect(cubit.state.isDrawerOpen, isTrue);
  });

  test('short and rightward drags stay closed but a leftward fling opens', () {
    final cubit = createHome();
    cubit.resetDrawerDrag();
    cubit.updateDrawerDrag(30);
    cubit.applyDrawerDragEnd(800);
    expect(cubit.state.isDrawerOpen, isFalse);

    cubit.resetDrawerDrag();
    cubit.updateDrawerDrag(-4);
    cubit.applyDrawerDragEnd(-365);
    expect(cubit.state.isDrawerOpen, isFalse);

    // A new gesture discards the previous (including cancelled) drag distance.
    cubit.resetDrawerDrag();
    cubit.updateDrawerDrag(-12);
    expect(cubit.state.isDrawerOpen, isFalse);
    cubit.applyDrawerDragEnd(-366);
    expect(cubit.state.isDrawerOpen, isTrue);
  });

  test(
    'fresh Home scopes keep their own resolved use cases and repositories',
    () async {
      final first = createHome(
        repository: const MockDashboardHomeRepository(
          favorites: ['card-issue'],
        ),
      );
      final second = createHome(
        repository: const MockDashboardHomeRepository(
          favorites: ['deposit-statement'],
        ),
      );

      await Future.wait([first.fetchHome(), second.fetchHome()]);

      expect(first.state.homeData!.favorites, ['card-issue']);
      expect(first.state.favoriteServices, [DashboardService.issue]);
      expect(second.state.homeData!.favorites, ['deposit-statement']);
      expect(second.state.favoriteServices, [DashboardService.statement]);
    },
  );

  test('concurrent failures notify independently and an identical retry notifies again', () async {
    final repository = TestRepositories();
    final cards = Completer<Result<List<BankCard>>>();
    final deposits = Completer<Result<List<BankDeposit>>>();
    repository.cardQueue.add(cards);
    repository.depositQueue.add(deposits);
    final cubit = withRegisteredDependency<DashboardRepositories, HomeCubit>(
      homeRepositories(cards: repository, deposits: repository),
      () => HomeCubit(),
    );
    addTearDown(cubit.close);
    final notifications = <String>[];
    var previous = cubit.state;
    final subscription = cubit.stream.listen((current) {
      if ((previous.cardsStatus != current.cardsStatus &&
              current.cardsStatus == RequestStatus.failure) ||
          (previous.depositsStatus != current.depositsStatus &&
              current.depositsStatus == RequestStatus.failure)) {
        notifications.add(current.message!);
      }
      previous = current;
    });
    addTearDown(subscription.cancel);
    final cardRequest = cubit.fetchCards();
    final depositRequest = cubit.fetchDeposits();
    cards.complete(const Err(DataFailure('network.offline')));
    await cardRequest;
    expect(cubit.state.depositsStatus, RequestStatus.loading);
    deposits.complete(const Err(DataFailure('unknown-bank-code')));
    await depositRequest;
    await Future<void>.delayed(Duration.zero);
    expect(notifications, [
      'ارتباط با سرور برقرار نشد. دوباره تلاش کنید.',
      'درخواست انجام نشد. دوباره تلاش کنید.',
    ]);
    final retry = Completer<Result<List<BankDeposit>>>();
    repository.depositQueue.add(retry);
    final pending = cubit.fetchDeposits();
    expect(cubit.state.message, 'درخواست انجام نشد. دوباره تلاش کنید.');
    expect(cubit.state.failure, const DataFailure('unknown-bank-code'));
    expect(cubit.state.cardsStatus, RequestStatus.failure);
    retry.complete(const Err(DataFailure('unknown-bank-code')));
    await pending;
    await Future<void>.delayed(Duration.zero);
    expect(notifications, hasLength(3));
    expect(notifications.last, notifications[1]);
    cubit.requestFavoritePicker();
    expect(cubit.state.message, 'درخواست انجام نشد. دوباره تلاش کنید.');
    expect(cubit.state.effect, isA<HomeFavoritePickerRequested>());
    cubit.consumeHomeInteraction();
    expect(cubit.state.effect, isNull);
    cubit.requestFavoritePicker();
    expect(cubit.state.effect, isA<HomeFavoritePickerRequested>());
  });

  test(
    'prompt eligibility and repeated submission belong to the home flow',
    () {
      final cubit = createHome();
      cubit.updatePrompt('   ');
      expect(cubit.state.canSubmitPrompt, isFalse);
      cubit.updatePrompt('  سوال من  ');
      expect(cubit.state.canSubmitPrompt, isTrue);
      cubit.submitPrompt();
      expect(cubit.state.submittedPrompt, 'سوال من');
      expect(cubit.state.effect, const HomePromptSubmitted('سوال من'));
      final effectBeforeRepeat = cubit.state.effect;
      cubit.consumeHomeInteraction();
      expect(cubit.state.effect, isNull);
      cubit.submitPrompt();
      expect(cubit.state.effect.runtimeType, effectBeforeRepeat.runtimeType);
    },
  );

  test('assistant service selects Home and prepares a focus effect', () {
    final cubit = createHome();
    cubit.selectTab(AppPrimaryTab.deposits);
    cubit.requestService(DashboardService.assistant);
    expect(cubit.state.selectedTab, AppPrimaryTab.dashboard);
    expect(cubit.state.effect, const HomeAssistantRequested());
    cubit.requestAllServices();
    expect(cubit.state.effect, isA<HomeAllServicesRequested>());
  });

  test(
    'browsing opens even a favorite service without changing favorites',
    () async {
      final cubit = createHome(
        repository: const MockDashboardHomeRepository(
          favorites: ['card-issue'],
        ),
      );
      await cubit.fetchHome();
      cubit.openServicesCatalogue();
      expect(cubit.state.servicePickerMode, DashboardServicesMode.browse);
      expect(
        cubit.state.servicePickerGroups
            .expand((g) => g.choices)
            .every((choice) => choice.canSelect),
        isTrue,
      );
      cubit.updateServicePickerQuery('card-issue');
      expect(
        cubit.state.servicePickerGroups.single.choices.single.canSelect,
        isTrue,
      );
      cubit.consumeHomeInteraction();
      cubit.applyPickerSelection(DashboardService.issue);
      expect(cubit.state.effect, const HomeServiceRequested('card-issue'));
      expect(cubit.state.favoriteServices, [DashboardService.issue]);
      expect(cubit.state.homeData!.favorites, ['card-issue']);
    },
  );

  test(
    'switching picker purpose resets search and retains favorite gating',
    () async {
      final cubit = createHome(
        repository: const MockDashboardHomeRepository(
          favorites: ['card-issue'],
        ),
      );
      await cubit.fetchHome();
      cubit.openServicesCatalogue();
      cubit.updateServicePickerQuery('card-issue');
      cubit.selectPickerService(DashboardService.issue);
      cubit.openFavoritesEditing();
      cubit.requestFavoritePicker();
      expect(cubit.state.servicePickerMode, DashboardServicesMode.favorites);
      expect(cubit.state.servicePickerQuery, isEmpty);
      expect(cubit.state.pickedService, isNull);
      expect(
        cubit.state.servicePickerGroups
            .expand((g) => g.choices)
            .singleWhere((choice) => choice.service == DashboardService.issue)
            .canSelect,
        isFalse,
      );
      cubit.consumeHomeInteraction();
      cubit.applyPickerSelection(null);
      expect(cubit.state.effect, isNull);
      expect(cubit.state.favoriteServices, [DashboardService.issue]);
    },
  );

  test(
    'picker cancellation preserves the draft and reset requires confirmation',
    () async {
      final cubit = createHome(
        repository: const MockDashboardHomeRepository(
          favorites: ['card-issue'],
        ),
      );
      await cubit.fetchHome();
      cubit.openFavoritesEditing();
      cubit.requestFavoritePicker();
      expect(cubit.state.effect, isA<HomeFavoritePickerRequested>());
      expect(
        cubit.state.servicePickerGroups
            .expand((group) => group.choices)
            .singleWhere((choice) => choice.service == DashboardService.issue)
            .canSelect,
        isFalse,
      );
      cubit.applyPickerSelection(null);
      expect(cubit.state.favoriteServices, [DashboardService.issue]);
      cubit.applyPickerSelection(DashboardService.cardDeposit);
      expect(cubit.state.homeData!.favorites, ['card-issue']);
      cubit.requestFavoritesReset();
      cubit.applyResetConfirmation(false);
      expect(cubit.state.isEditingFavorites, isTrue);
      expect(cubit.state.favoriteServices, hasLength(2));
      cubit.applyResetConfirmation(true);
      expect(cubit.state.homeData!.favorites, isEmpty);
      expect(cubit.state.isEditingFavorites, isFalse);
    },
  );

  test(
    'home failure retries without changing another tab or its failure',
    () async {
      final repository = ControlledHomeRepository();
      final cubit = createHome(repository: repository);
      await cubit.fetchCards();
      final failed = Completer<Result<DashboardHomeData?>>();
      repository.requests.add(failed);
      final pending = cubit.fetchHome();
      expect(cubit.state.homeStatus, RequestStatus.loading);
      failed.complete(const Err(DataFailure('offline')));
      await pending;
      expect(cubit.state.failure?.code, 'offline');
      expect(cubit.state.cardsStatus, RequestStatus.success);
      expect(cubit.state.visibleCards, isNotEmpty);
      final empty = Completer<Result<DashboardHomeData?>>();
      repository.requests.add(empty);
      final retry = cubit.fetchHome();
      empty.complete(const Success(null));
      await retry;
      expect(cubit.state.homeStatus, RequestStatus.success);
      expect(cubit.state.failure, const DataFailure('offline'));
      expect(cubit.state.homeData, isNull);
    },
  );

  test(
    'favorite edits reach the limit, commit, cancel and reset transactionally',
    () async {
      final cubit = createHome(
        repository: const MockDashboardHomeRepository(
          favorites: ['card-issue'],
        ),
      );
      await cubit.fetchHome();
      cubit.openFavoritesEditing();
      final additions = DashboardService.values
          .where((service) => service != DashboardService.issue)
          .take(7);
      for (final service in additions) {
        cubit.addFavorite(service);
      }
      expect(cubit.state.favoriteServices, hasLength(8));
      expect(cubit.state.isFavoritesLimitReached, isTrue);
      expect(cubit.state.canAddFavorite, isFalse);
      expect(cubit.state.homeData!.favorites, ['card-issue']);
      cubit.removeFavorite(cubit.state.favoriteServices.last);
      expect(cubit.state.canAddFavorite, isTrue);
      cubit.applyFavorites();
      final saved = cubit.state.homeData!.favorites;
      cubit.openFavoritesEditing();
      cubit.removeFavorite(cubit.state.favoriteServices.first);
      cubit.cancelFavorites();
      expect(cubit.state.favoriteServices.map((service) => service.id), saved);
      cubit.openFavoritesEditing();
      cubit.resetFavorites();
      expect(cubit.state.homeData!.favorites, isEmpty);
      expect(cubit.state.favoriteServices, isEmpty);
      expect(cubit.state.isEditingFavorites, isFalse);
    },
  );

  test(
    'empty favorites editor starts empty and commits only explicit choices',
    () async {
      final cubit = createHome();
      await cubit.fetchHome();
      cubit.openFavoritesEditing();
      expect(cubit.state.homeData!.favorites, isEmpty);
      expect(cubit.state.favoriteServices, isEmpty);
      expect(cubit.state.canAddFavorite, isTrue);
      expect(cubit.state.canConfirmFavorites, isFalse);
      cubit.addFavorite(DashboardService.issue);
      expect(cubit.state.canConfirmFavorites, isTrue);
      expect(cubit.state.homeData!.favorites, isEmpty);
      cubit.removeFavorite(DashboardService.issue);
      expect(cubit.state.canConfirmFavorites, isFalse);
      cubit.addFavorite(DashboardService.cardDeposit);
      cubit.cancelFavorites();
      expect(cubit.state.favoriteServices, isEmpty);
      cubit.openFavoritesEditing();
      expect(cubit.state.favoriteServices, isEmpty);
      expect(cubit.state.canConfirmFavorites, isFalse);
      cubit.addFavorite(DashboardService.issue);
      cubit.applyFavorites();
      expect(cubit.state.homeData!.favorites, ['card-issue']);
      cubit.openFavoritesEditing();
      cubit.removeFavorite(DashboardService.issue);
      expect(cubit.state.canConfirmFavorites, isTrue);
      cubit.applyFavorites();
      expect(cubit.state.homeData!.favorites, isEmpty);
    },
  );
}
