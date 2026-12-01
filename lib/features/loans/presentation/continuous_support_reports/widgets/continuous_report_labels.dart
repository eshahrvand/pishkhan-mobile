import 'package:avp_ui/avp_ui.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import '../../../domain/entities/continuous_support.dart';
import '../../../domain/entities/supporter.dart';
import '../../continuous_support/widgets/continuous_labels.dart';

String continuousStatusLabel(ContinuousOccurrenceStatus status) =>
    switch (status) {
      ContinuousOccurrenceStatus.pending => S.current.continuousWaiting,
      ContinuousOccurrenceStatus.transferred => S.current.continuousTransferred,
      ContinuousOccurrenceStatus.cancelled => S.current.continuousCancelled,
    };
AppBadgeColor continuousStatusColor(ContinuousOccurrenceStatus status) =>
    switch (status) {
      ContinuousOccurrenceStatus.pending => AppBadgeColor.gray,
      ContinuousOccurrenceStatus.transferred => AppBadgeColor.success,
      ContinuousOccurrenceStatus.cancelled => AppBadgeColor.warning,
    };
String continuousCreditDescription(ContinuousTransfer transfer) =>
    transfer.mode == SupporterTransferMode.all
    ? S.current.continuousAll
    : S.current.continuousCreditDescription(
        CurrencyFormatter.format(transfer.amountRial!),
        CurrencyFormatter.toPersianDigits('${transfer.months}'),
      );
String continuousCancelOccurrenceMessage(
  ContinuousPlan plan,
  ContinuousOccurrence occurrence,
) => S.current.continuousCancelOneBody(
  continuousCreditDescription(plan.request.transfer),
  continuousDate(occurrence.scheduledAt),
  CurrencyFormatter.toPersianDigits(plan.request.source.number),
  plan.request.recipient.name,
);
String continuousCancelPlanMessage(ContinuousPlan plan) =>
    S.current.continuousCancelPlanBody(
      CurrencyFormatter.toPersianDigits(plan.request.source.number),
      plan.request.recipient.name,
    );
