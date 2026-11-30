/// Normalize only Persian/Arabic digits and surrounding whitespace. Separators
/// remain intact for the owning field validator.
String normalizeBankInputDigits(String value) =>
    value.trim().split('').map((char) {
      final code = char.codeUnitAt(0);
      return code >= 0x06f0 && code <= 0x06f9
          ? '${code - 0x06f0}'
          : code >= 0x0660 && code <= 0x0669
          ? '${code - 0x0660}'
          : char;
    }).join();
