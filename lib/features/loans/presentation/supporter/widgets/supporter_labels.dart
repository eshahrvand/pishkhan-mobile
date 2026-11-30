import 'package:pishkhan_mobile/generated/l10n.dart';

import '../cubit/supporter_cubit.dart';

String supporterStepTitle(SupporterStep step) => switch (step) {
  SupporterStep.source => S.current.supporterSource,
  SupporterStep.recipients => S.current.supporterRecipientsStep,
  SupporterStep.review => S.current.supporterReview,
};
String supporterStepNext(SupporterStep step) => switch (step) {
  SupporterStep.source => S.current.supporterRecipientsStep,
  SupporterStep.recipients => S.current.supporterReview,
  SupporterStep.review => S.current.depositCreditEnd,
};
String supporterIntro(SupporterStep step) => switch (step) {
  SupporterStep.source => S.current.supporterSourceIntro,
  SupporterStep.recipients => S.current.supporterRecipientsIntro,
  SupporterStep.review => S.current.supporterReviewIntro,
};
String? supporterDepositError(SupporterDepositIssue issue) => switch (issue) {
  SupporterDepositIssue.none => null,
  SupporterDepositIssue.format => S.current.supporterAccountInvalid,
  SupporterDepositIssue.sameSource => S.current.supporterSelf,
  SupporterDepositIssue.duplicate => S.current.supporterDuplicate,
};
