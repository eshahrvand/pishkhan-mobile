import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:pishkhan_mobile/core/router/app_routes.dart';
import 'package:pishkhan_mobile/core/router/navigation_actions.dart';
import 'package:pishkhan_mobile/core/platform/csv_documents.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/shared/widgets/app_service_sheet.dart';
import 'package:pishkhan_mobile/shared/widgets/app_decision_sheet.dart';
import 'package:pishkhan_mobile/shared/widgets/flow_exit_sheet.dart';

import '../../../domain/entities/supporter_csv.dart';
import '../../request/widgets/loan_information_sheet.dart';
import '../../shared/widgets/loan_service_result_sheet.dart';
import '../cubit/supporter_cubit.dart';
import 'supporter_manual_sheet.dart';
import 'supporter_csv_sheet.dart';
import 'supporter_recipients_sheet.dart';

/// Owns Flutter modal/platform effects for the one shared Supporter flow.
class SupporterInteractionListener
    extends BlocListener<SupporterCubit, SupporterState> {
  const SupporterInteractionListener({super.key, super.child})
    : super(listenWhen: _hasEffect, listener: _handleEffect);
  static bool _hasEffect(SupporterState previous, SupporterState current) =>
      previous.effect != current.effect && current.effect != null;
  static Future<void> _handleEffect(
    BuildContext context,
    SupporterState state,
  ) async {
    final cubit = context.read<SupporterCubit>();
    if (state.effect != SupporterEffect.back) {
      cubit.consumeInteraction();
    }
    switch (state.effect!) {
      case SupporterEffect.manual:
        await showAppServiceSheet<void>(
          context,
          BlocProvider.value(value: cubit, child: const SupporterManualSheet()),
          isDismissible: false,
        );
      case SupporterEffect.closeEditor:
        Navigator.of(context, rootNavigator: true).pop();
      case SupporterEffect.deleteRecipient:
        final result = await showAppServiceSheet<bool>(
          context,
          AppDecisionSheet(
            title: S.current.supporterDelete,
            message:
                '${state.deletingRecipient!.identity.name}\n${S.current.supporterDeleteBody}',
            confirmLabel: S.current.supporterDelete,
            cancelLabel: S.current.supporterCancel,
            onConfirm: () =>
                Navigator.of(context, rootNavigator: true).pop(true),
          ),
        );
        if (context.mounted) {
          cubit.applyDeleteConfirmation(result);
        }
      case SupporterEffect.csvUpload:
        final result = await showAppServiceSheet<SupporterCsvResult>(
          context,
          BlocProvider.value(value: cubit, child: const SupporterCsvSheet()),
          isDismissible: false,
        );
        if (context.mounted) {
          cubit.applyCsvResult(result);
        }
      case SupporterEffect.pickCsv:
        await _pickCsv(context, state);
      case SupporterEffect.closeCsv:
        Navigator.of(context, rootNavigator: true).pop(state.csvResult);
      case SupporterEffect.csvLimit:
        final retry = await showAppServiceSheet<bool>(
          context,
          LoanServiceResultSheet(
            title: S.current.supporterCsvLimitTitle,
            backLabel: S.current.supporterCancel,
            body: S.current.supporterCsvLimitBody,
            image: '${AppConstants.baseImage}loan_correction_blocked.svg',
            primaryLabel: S.current.supporterRetryCsv,
            onPrimary: () =>
                Navigator.of(context, rootNavigator: true).pop(true),
            onBack: () => Navigator.of(context, rootNavigator: true).pop(false),
          ),
        );
        if (context.mounted) {
          cubit.applyCsvLimitResult(retry);
        }
      case SupporterEffect.saveTemplate:
        final result = await CsvDocuments.saveCsv(
          'supporter-template.csv',
          supporterTemplateBytes(),
        );
        if (context.mounted) {
          cubit.applyTemplateResult(result);
        }
      case SupporterEffect.details:
        await showAppServiceSheet<void>(
          context,
          SupporterRecipientsSheet(recipients: state.recipients),
        );
      case SupporterEffect.receipt:
        final result = await showAppServiceSheet<SupporterReceiptAction>(
          context,
          LoanServiceResultSheet(
            title: S.current.guaranteeSuccess,
            body: S.current.supporterReceipt,
            trackingId: state.receipt!.trackingId,
            primaryLabel: S.current.depositCreditReports,
            onCopy: cubit.requestCopyTracking,
            onPrimary: () => Navigator.of(
              context,
              rootNavigator: true,
            ).pop(SupporterReceiptAction.reports),
            onBack: () => Navigator.of(
              context,
              rootNavigator: true,
            ).pop(SupporterReceiptAction.back),
            backFlex: 137,
            primaryFlex: 186,
          ),
        );
        if (context.mounted) {
          cubit.applyReceiptResult(result);
        }
      case SupporterEffect.terms:
        await showAppServiceSheet<void>(
          context,
          LoanInformationSheet(
            title: S.current.loanDeferralTerms,
            body: state.catalog!.terms!,
          ),
        );
      case SupporterEffect.termsUnavailable:
        avpSnackBar(
          context: context,
          type: AvpSnackBarType.error,
          message: S.current.issuanceTermsUnavailable,
        );
      case SupporterEffect.help:
        await showAppServiceSheet<void>(
          context,
          LoanInformationSheet(
            title: S.current.supporterTitle,
            body: S.current.supporterRecipientsIntro,
          ),
        );
      case SupporterEffect.unavailable:
        avpSnackBar(
          context: context,
          type: AvpSnackBarType.error,
          message: S.current.loanRequestUnavailable,
        );
      case SupporterEffect.copyTracking:
        await Clipboard.setData(ClipboardData(text: state.receipt!.trackingId));
      case SupporterEffect.confirmExit:
        final result = await showFlowExitSheet(context);
        if (context.mounted) {
          cubit.applyExitConfirmation(result);
        }
      case SupporterEffect.back:
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (context.mounted) {
            NavigationActions.back(context);
          }
        });
      case SupporterEffect.home:
        context.go(AppRoutes.home);
      case SupporterEffect.reports:
        context.go(AppRoutes.requestReports);
    }
  }

  static Future<void> _pickCsv(
    BuildContext context,
    SupporterState state,
  ) async {
    final cubit = context.read<SupporterCubit>();
    try {
      final file = await CsvDocuments.pickCsv(
        onProgress: (name, size, read) {
          if (context.mounted) {
            cubit.applyCsvProgress(
              name: name,
              size: size,
              read: read,
              requestId: state.csvReadRequestId,
            );
          }
        },
      );
      if (context.mounted) {
        cubit.applyCsvSelection(file, state.csvReadRequestId);
      }
    } catch (_) {
      if (context.mounted) {
        cubit.applyCsvPickerFailure(state.csvReadRequestId);
      }
    }
  }
}
