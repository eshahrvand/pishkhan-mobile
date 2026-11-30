import 'package:pishkhan_mobile/generated/l10n.dart';

import '../../../domain/entities/deposit_credit.dart';
import '../cubit/deposit_credit_cubit.dart';

String creditDepositTypeLabel(CreditDepositType type) => switch (type) {
  CreditDepositType.current => S.current.depositCreditCurrent,
  CreditDepositType.interestFree => S.current.depositCreditInterestFree,
};
String depositCreditStepTitle(DepositCreditStep step) => switch (step) {
  DepositCreditStep.destination => S.current.depositCreditDestinationStep,
  DepositCreditStep.sources => S.current.depositCreditSourcesStep,
  DepositCreditStep.review => S.current.depositCreditReviewStep,
};
String depositCreditStepNext(DepositCreditStep step) => switch (step) {
  DepositCreditStep.destination => S.current.depositCreditNextSources,
  DepositCreditStep.sources => S.current.depositCreditNextReview,
  DepositCreditStep.review => S.current.depositCreditEnd,
};
String depositCreditIntro(DepositCreditStep step) => switch (step) {
  DepositCreditStep.destination => S.current.depositCreditDestinationIntro,
  DepositCreditStep.sources => S.current.depositCreditSourcesIntro,
  DepositCreditStep.review => S.current.depositCreditReviewIntro,
};
