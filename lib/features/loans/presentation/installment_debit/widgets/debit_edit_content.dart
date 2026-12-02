import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import '../cubit/installment_debit_cubit.dart';
import 'debit_loan_banner.dart';
import 'debit_payer_card.dart';

class DebitEditContent extends StatelessWidget {
  const DebitEditContent({
    super.key,
    required this.state,
    required this.controller,
  });
  final InstallmentDebitState state;
  final ScrollController controller;
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<InstallmentDebitCubit>();
    return CustomScrollView(
      controller: controller,
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DebitLoanBanner(loan: state.selectedLoan!),
                const SizedBox(height: 16),
                Text(
                  state.selectedLoan!.isMine
                      ? S.current.debitOwnEditIntro
                      : S.current.debitOtherEditIntro,
                  style: AppTypography.bodyMedium.copyWith(
                    fontWeight: FontWeight.w500,
                    height: 20 / 14,
                    letterSpacing: 0,
                  ),
                ),
                const SizedBox(height: 16),
                const AvpImage(
                  image: '${AppConstants.baseImage}card_features_separator.png',
                  width: double.infinity,
                  height: 1,
                  fit: BoxFit.fill,
                ),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 76),
          sliver: SliverReorderableList(
            itemCount: state.draft.length,
            onReorderItem: cubit.reorderPayers,
            itemBuilder: (context, index) {
              return Padding(
                // Dragging must retain the payer card's element and interaction state.
                key: ValueKey(state.draft[index].payer.id),
                padding: EdgeInsets.only(
                  bottom:
                      state.draft[index].canMove ||
                          index == state.draft.length - 1 ||
                          state.draft[index + 1].canMove
                      ? 12
                      : 0,
                ),
                child: DebitPayerCard(
                  view: state.draft[index],
                  loan: state.selectedLoan!,
                  editing: true,
                  borderRadius: !state.draft[index].canMove
                      ? BorderRadius.vertical(
                          top: index == 0 || state.draft[index - 1].canMove
                              ? const Radius.circular(12)
                              : Radius.zero,
                          bottom:
                              index == state.draft.length - 1 ||
                                  state.draft[index + 1].canMove
                              ? const Radius.circular(12)
                              : Radius.zero,
                        )
                      : null,
                  fixedDivider:
                      !state.draft[index].canMove &&
                      index < state.draft.length - 1 &&
                      !state.draft[index + 1].canMove,
                  dragHandle: state.draft[index].canMove
                      ? ReorderableDragStartListener(
                          index: index,
                          // Keep the existing handle area draggable while its
                          // asynchronous SVG is still showing an empty placeholder.
                          child: ColoredBox(
                            color: Colors.transparent,
                            child: Semantics(
                              label: S.current.debitDragHandle,
                              child: const SizedBox(
                                width: 22,
                                height: 22,
                                child: Center(
                                  child: AvpImage(
                                    image:
                                        '${AppConstants.baseImage}installment_drag.svg',
                                    width: 14.2083,
                                    height: 9.625,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        )
                      : null,
                  onDelete: () => cubit.requestDelete(state.draft[index].payer),
                ),
              );
            },
            proxyDecorator: (child, index, animation) =>
                Material(color: Colors.transparent, child: child),
          ),
        ),
      ],
    );
  }
}
