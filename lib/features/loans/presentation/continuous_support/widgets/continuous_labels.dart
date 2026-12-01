import 'package:avp_ui/avp_ui.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import '../../../domain/entities/continuous_support.dart';
import '../../../domain/usecases/continuous_support_rules.dart';
import '../cubit/continuous_support_cubit.dart';

String continuousStepTitle(ContinuousStep step) => switch (step) {
  ContinuousStep.identity => S.current.continuousIdentityStep,
  ContinuousStep.schedule => S.current.continuousScheduleStep,
  ContinuousStep.review => S.current.continuousReviewStep,
};
String continuousStepNext(ContinuousStep step) => switch (step) {
  ContinuousStep.identity => S.current.continuousNextSchedule,
  ContinuousStep.schedule => S.current.continuousNextReview,
  ContinuousStep.review => S.current.depositCreditEnd,
};
String continuousKindLabel(ContinuousRecipientKind kind) => switch (kind) {
  ContinuousRecipientKind.ordinary => S.current.continuousOrdinary,
  ContinuousRecipientKind.organization => S.current.continuousOrganization,
};
String continuousDate(DateTime date) =>
    JalaliDateFormatter.format(date.toUtc().add(continuousBankOffset));
String continuousDateTime(DateTime date) {
  final local = date.toUtc().add(continuousBankOffset);
  return '\u2066${JalaliDateFormatter.format(local)} - ${CurrencyFormatter.toPersianDigits('${local.hour.toString().padLeft(2, '0')}:${local.minute.toString().padLeft(2, '0')}')}\u2069';
}

String continuousInterval(int days) =>
    '${S.current.continuousEvery} ${CurrencyFormatter.toPersianDigits('$days')} ${S.current.continuousDays}';
