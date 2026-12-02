import 'dart:math' as math;

import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/app_drawer.dart';

import '../../shared/dashboard_drawer_group.dart';
import '../../shared/dashboard_services.dart';
import '../cubit/home_cubit.dart';

import 'package:pishkhan_mobile/features/auth/presentation/session/widgets/drawer_account_footer.dart';

class DashboardDrawer extends StatefulWidget {
  const DashboardDrawer({super.key});

  @override
  State<DashboardDrawer> createState() => _DashboardDrawerState();
}

class _DashboardDrawerState extends State<DashboardDrawer> {
  static const _minEdgeDragWidth = 28.0;
  static const _edgeGesturePadding = 16.0;
  static const _minOpenDragDistance = 16.0;
  static const _minFlingVelocity = 365.0;

  late final TextEditingController _searchController;
  final _scrollController = ScrollController();
  final _focusScope = FocusScopeNode(
    traversalEdgeBehavior: TraversalEdgeBehavior.closedLoop,
  );
  double _dragDistance = 0;
  bool _hasOpenedForDrag = false;

  KeyEventResult _handleKeyEvent(FocusNode node, KeyEvent event) {
    if (event is KeyDownEvent &&
        event.logicalKey == LogicalKeyboardKey.escape) {
      context.read<HomeCubit>().closeDrawer();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  void _handleEdgeDragStart(DragStartDetails details) {
    _dragDistance = 0;
    _hasOpenedForDrag = false;
  }

  void _handleEdgeDragUpdate(DragUpdateDetails details) {
    if (_hasOpenedForDrag) return;
    _dragDistance += details.primaryDelta ?? 0;
    if (_dragDistance <= -_minOpenDragDistance) {
      _hasOpenedForDrag = true;
      context.read<HomeCubit>().requestMenu();
    }
  }

  void _handleEdgeDragEnd(DragEndDetails details) {
    if (!_hasOpenedForDrag &&
        (details.primaryVelocity ?? 0) < -_minFlingVelocity) {
      context.read<HomeCubit>().requestMenu();
    }
    _dragDistance = 0;
    _hasOpenedForDrag = false;
  }

  void _handleEdgeDragCancel() {
    _dragDistance = 0;
    _hasOpenedForDrag = false;
  }

  void _synchronizeDrawer(BuildContext context, HomeState state) {
    _searchController.text = state.drawerQuery;
    if (state.isDrawerOpen) {
      // The retained scroll view is already attached while offstage. Reset
      // before the first visible frame, as a newly opened dialog did before.
      _scrollController.jumpTo(0);
      // ExcludeFocus must attach the newly visible scope before it can take
      // keyboard focus away from the dashboard behind the menu.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _focusScope.requestFocus();
        }
      });
    } else {
      _focusScope.unfocus();
    }
  }

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(
      text: context.read<HomeCubit>().state.drawerQuery,
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    _focusScope.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeCubit, HomeState>(
      listenWhen: (previous, current) =>
          previous.isDrawerOpen != current.isDrawerOpen,
      listener: _synchronizeDrawer,
      buildWhen: (previous, current) =>
          previous.isDrawerOpen != current.isDrawerOpen ||
          previous.drawerGroups != current.drawerGroups ||
          previous.expandedDrawerSection != current.expandedDrawerSection ||
          previous.selectedDrawerSection != current.selectedDrawerSection,
      builder: (context, state) {
        final edgeWidth = math.max(
          _minEdgeDragWidth,
          MediaQuery.systemGestureInsetsOf(context).right + _edgeGesturePadding,
        );
        // Retain SVG element state while hidden: opening a new dialog would
        // recompile every AvpImage asset and briefly show blank placeholders.
        return SizedBox.expand(
          child: Stack(
            children: [
              BlockSemantics(
                blocking: state.isDrawerOpen,
                child: Offstage(
                  offstage: !state.isDrawerOpen,
                  child: ExcludeFocus(
                    excluding: !state.isDrawerOpen,
                    child: FocusScope(
                      node: _focusScope,
                      onKeyEvent: _handleKeyEvent,
                      child: Semantics(
                        scopesRoute: true,
                        namesRoute: true,
                        label: S.current.appTitle,
                        explicitChildNodes: true,
                        child: Padding(
                          padding: EdgeInsets.only(
                            bottom: MediaQuery.viewInsetsOf(context).bottom,
                          ),
                          child: AppDrawer(
                            footer: const DrawerAccountFooter(),
                            isOpen: true,
                            title: S.current.appTitle,
                            logo: AppDrawerIcons.resalat(),
                            searchHint: S.current.dashboardSearchHint,
                            searchController: _searchController,
                            scrollController: _scrollController,
                            onSearchChanged: context
                                .read<HomeCubit>()
                                .updateDrawerSearchQuery,
                            expandedItemId: state.expandedDrawerSection?.name,
                            selectedItemId: state.selectedDrawerSection.name,
                            onOpenChanged: (_) =>
                                context.read<HomeCubit>().closeDrawer(),
                            onItemSelected: (item) =>
                                context.read<HomeCubit>().selectDrawerSection(
                                  (item as DashboardDrawerItem).section,
                                ),
                            onSubItemSelected: (item) =>
                                context.read<HomeCubit>().selectDrawerService(
                                  (item as DashboardDrawerSubItem).service,
                                ),
                            items: [
                              for (final group in state.drawerGroups)
                                DashboardDrawerItem(
                                  section: group.section,
                                  label: dashboardDrawerSectionLabel(
                                    group.section,
                                  ),
                                  icon: dashboardDrawerSectionIcon(
                                    group.section,
                                  ),
                                  selectedIcon: dashboardDrawerSelectedIcon(
                                    group.section,
                                  ),
                                  children: [
                                    for (final service in group.services)
                                      DashboardDrawerSubItem(
                                        service: service,
                                        label: dashboardDrawerServiceLabel(
                                          service,
                                        ),
                                      ),
                                  ],
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              if (!state.isDrawerOpen)
                Positioned(
                  top: 0,
                  bottom: 0,
                  right: 0,
                  width: edgeWidth,
                  child: GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onHorizontalDragStart: _handleEdgeDragStart,
                    onHorizontalDragUpdate: _handleEdgeDragUpdate,
                    onHorizontalDragEnd: _handleEdgeDragEnd,
                    onHorizontalDragCancel: _handleEdgeDragCancel,
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

// Preserve the rendered typed values across the shared component's callbacks.
class DashboardDrawerItem extends AppDrawerItem {
  DashboardDrawerItem({
    required this.section,
    required super.label,
    required super.icon,
    super.selectedIcon,
    super.children,
  }) : super(id: section.name);

  final DashboardDrawerSection section;
}

class DashboardDrawerSubItem extends AppDrawerSubItem {
  DashboardDrawerSubItem({required this.service, required super.label})
    : super(id: service.id);

  final DashboardService service;
}

Map<DashboardDrawerSection, String> dashboardDrawerSectionLabels() => {
  for (final section in DashboardDrawerSection.values)
    section: dashboardDrawerSectionLabel(section),
};

Map<DashboardService, String> dashboardDrawerServiceLabels() => {
  for (final service in DashboardService.values)
    service: dashboardDrawerServiceLabel(service),
};

String dashboardDrawerServiceLabel(DashboardService service) =>
    switch (service) {
      DashboardService.mobileBank => S.current.modernActivate,
      DashboardService.password => S.current.cardPasswordIssue.replaceAll(
        RegExp(r'\s*/\s*'),
        ' | ',
      ),
      _ => service.catalogLabel(),
    };

String dashboardDrawerSectionLabel(DashboardDrawerSection section) =>
    switch (section) {
      DashboardDrawerSection.home => S.current.dashboardTab,
      DashboardDrawerSection.modern => S.current.dashboardModernBanking,
      DashboardDrawerSection.cards => S.current.dashboardCardsTab,
      DashboardDrawerSection.cheques => S.current.dashboardChequeServices,
      DashboardDrawerSection.transfers => S.current.dashboardTransferServices,
      DashboardDrawerSection.loans => S.current.dashboardLoansTab,
      DashboardDrawerSection.deposits => S.current.dashboardDepositsTab,
      DashboardDrawerSection.wallet => S.current.dashboardWalletServices,
      DashboardDrawerSection.identity => S.current.dashboardIdentityServices,
      DashboardDrawerSection.requests => S.current.dashboardRequestServices,
    };

Widget dashboardDrawerSectionIcon(DashboardDrawerSection section) =>
    switch (section) {
      DashboardDrawerSection.home => AppDrawerIcons.home(),
      DashboardDrawerSection.modern => AppDrawerIcons.modernBanking(),
      DashboardDrawerSection.cards => AppDrawerIcons.card(),
      DashboardDrawerSection.cheques => AppDrawerIcons.cheque(),
      DashboardDrawerSection.transfers => AppDrawerIcons.moneyTransfer(),
      DashboardDrawerSection.loans => AppDrawerIcons.loan(),
      DashboardDrawerSection.deposits => AppDrawerIcons.deposit(),
      DashboardDrawerSection.wallet => AppDrawerIcons.wallet(),
      DashboardDrawerSection.identity =>
        AppDrawerIcons.personalInformationDeselected(),
      DashboardDrawerSection.requests => const AvpImage(
        image: '${AppConstants.baseImage}drawer_my_requests_deselected.svg',
        width: 20,
        height: 20,
      ),
    };

Widget? dashboardDrawerSelectedIcon(DashboardDrawerSection section) =>
    switch (section) {
      DashboardDrawerSection.identity => AppDrawerIcons.personalInformation(),
      DashboardDrawerSection.requests => AppDrawerIcons.myRequests(),
      _ => null,
    };
