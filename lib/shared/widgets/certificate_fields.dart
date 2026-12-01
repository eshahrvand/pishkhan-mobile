import 'package:pishkhan_mobile/core/config/constant.dart';
import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';

TextStyle certificateLabelStyle(BuildContext context) =>
    Theme.of(context).textTheme.bodySmall!.copyWith(
      fontWeight: FontWeight.w500,

      letterSpacing: 0,
      color: context.colors.textSecondary,
    );
TextStyle certificateValueStyle(BuildContext context) =>
    Theme.of(context).textTheme.bodyMedium!
        .copyWith(letterSpacing: 0, color: context.colors.textPrimary);

class CertificateSelect<T> extends StatelessWidget {
  const CertificateSelect({
    super.key,
    required this.label,
    required this.hint,
    required this.options,
    required this.onChanged,
    this.value,
    this.trailing,
    this.enabled = true,
    this.emptyMessage,
  });
  final String label;
  final String hint;
  final List<AppSelectOption<T>> options;
  final ValueChanged<T> onChanged;
  final T? value;
  final Widget? trailing;
  final bool enabled;
  final String? emptyMessage;

  Future<T?> _showOptions(
    BuildContext context,
    List<AppSelectOption<T>> options,
    T? selected,
  ) {
    return showAppSelectSheetContent<T>(
      context,
      builder: (sheetContext) => AppSelectSheet<T>(
        title: label,
        options: options,
        selected: selected,
        onSelected: (value) => Navigator.of(sheetContext).pop(value),
        onClose: () => Navigator.of(sheetContext).pop(),
        footer: options.isEmpty
            ? Text(emptyMessage!, style: certificateValueStyle(sheetContext))
            : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppSelect<T>(
      label: label,
      hintText: hint,
      value: value,
      options: options,
      onChanged: onChanged,
      enabled: enabled,
      menuBuilder: emptyMessage == null ? null : _showOptions,
      labelSpacing: 8,
      labelStyle: certificateLabelStyle(context),
      textStyle: certificateValueStyle(context).copyWith(
        color: value == null
            ? context.colors.textDisabled
            : context.colors.textPrimary,
      ),
      trailing:
          trailing ??
          SizedBox.square(
            dimension: 20,
            child: Center(
              child: AvpImage(
                image: value == null
                    ? '${AppConstants.baseImage}certificate_certChevronHint.svg'
                    : '${AppConstants.baseImage}certificate_certChevron.svg',
              ),
            ),
          ),
    );
  }
}

/// Labeled package input with certificate-instance typography.
class CertificateInput extends StatelessWidget {
  const CertificateInput({
    super.key,
    required this.label,
    required this.hint,
    required this.value,
    this.onChanged,
    this.readOnly = false,
    this.numeric = false,
    this.latin = false,
    this.addonEnd,
    this.maxLength,
    this.textStyle,
    this.errorText,
    this.enabled = true,
  });
  final String label;
  final String hint;
  final String value;
  final ValueChanged<String>? onChanged;
  final bool readOnly;
  final bool numeric;
  final bool latin;
  final Widget? addonEnd;
  final int? maxLength;
  final TextStyle? textStyle;
  final String? errorText;
  final bool enabled;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(label, style: certificateLabelStyle(context)),
        const SizedBox(height: 8),
        AppTextField(
          value: value,
          enabled: enabled,
          errorText: errorText,
          hintText: hint,
          onChanged: onChanged,
          readOnly: readOnly,
          normalizeDigits: numeric,
          maxLength: maxLength,
          keyboardType: numeric ? TextInputType.number : TextInputType.text,
          textDirection: latin ? TextDirection.ltr : TextDirection.rtl,
          textAlign: TextAlign.right,
          hintTextDirection: TextDirection.rtl,
          textStyle: textStyle ?? certificateValueStyle(context),
          suffixIcon: addonEnd,
        ),
      ],
    );
  }
}
