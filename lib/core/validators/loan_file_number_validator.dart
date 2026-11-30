abstract final class LoanFileNumberValidator {
  static bool isValid(String value) =>
      RegExp(r'^[0-9]{1,3}-[0-9]{1,4}-[0-9]{4,12}-[0-9]{1,3}$').hasMatch(value);
}
