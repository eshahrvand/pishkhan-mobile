import 'package:avp_ui/avp_ui.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

import '../../../domain/entities/guarantee_document.dart';

String guaranteeTypeLabel(GuaranteeDocumentType type) => switch (type) {
  GuaranteeDocumentType.electronicCheque => S.current.guaranteeCheque,
  GuaranteeDocumentType.digitalNote => S.current.guaranteeNote,
};
String guaranteeStatusLabel(GuaranteeDocumentStatus status) => switch (status) {
  GuaranteeDocumentStatus.underReview => S.current.guaranteeUnderReview,
  GuaranteeDocumentStatus.returnable => S.current.guaranteeReturnable,
  GuaranteeDocumentStatus.returned => S.current.guaranteeReturned,
  GuaranteeDocumentStatus.rejected => S.current.guaranteeRejected,
  GuaranteeDocumentStatus.inUse => S.current.guaranteeInUse,
};
AppBadgeColor guaranteeStatusColor(GuaranteeDocumentStatus status) =>
    switch (status) {
      GuaranteeDocumentStatus.underReview => AppBadgeColor.warning,
      GuaranteeDocumentStatus.returnable => AppBadgeColor.primary,
      GuaranteeDocumentStatus.returned => AppBadgeColor.success,
      GuaranteeDocumentStatus.rejected => AppBadgeColor.error,
      GuaranteeDocumentStatus.inUse => AppBadgeColor.indigo,
    };
