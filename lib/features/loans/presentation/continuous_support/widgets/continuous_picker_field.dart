import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:pishkhan_mobile/shared/widgets/certificate_fields.dart';

/// Shared date/time presentation; selection and validation remain in Cubit.
class ContinuousPickerField extends StatelessWidget {
  const ContinuousPickerField({
    super.key,
    required this.label,
    required this.hint,
    required this.value,
    required this.icon,
    required this.onPressed,
  });
  final String label, hint, value, icon;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: InkWell(
        onTap: onPressed,
        hoverColor: Colors.transparent,
        highlightColor: Colors.transparent,
        splashFactory: NoSplash.splashFactory,
        child: IgnorePointer(
          child: CertificateInput(
            label: label,
            hint: hint,
            value: value,
            readOnly: true,
            addonEnd: ColoredBox(
              color: context.colors.primary,
              child: SizedBox(
                width: 48,
                height: 44,
                child: Center(
                  child: AvpImage(image: icon, width: 20, height: 20),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
