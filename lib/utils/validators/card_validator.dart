class CardValidator {
  static const _errorMsg = "Please enter a valid expiry date";

  final String cardNumber;
  final String securityCode;
  final String expiry;

  CardValidator({
    required this.cardNumber,
    required this.expiry,
    required this.securityCode,
  });

// A helper method that converts a two-digit string to an integer
  int _toInt(String value) {
    return int.tryParse(value) ?? 0;
  }

// A helper method that returns the current year as a two-digit integer
  int _currentYear() {
    return DateTime.now().year;
  }

// A helper method that returns the current month as an integer
  int _currentMonth() {
    return DateTime.now().month;
  }

  String? validate() {
    if (cardNumber.isEmpty) {
      return "Please enter your card number";
    }
    if (cardNumber.length != 16) {
      return "Please enter valid card number";
    }

    if (expiry.isEmpty) {
      return "Please enter your card's expiry date";
    }

    final msg = (validateExpiry(expiry) ?? "");
    if (msg.isNotEmpty) {
      return msg;
    }
    if (securityCode.isEmpty) {
      return "Please enter the security code";
    }
    if (securityCode.length < 3) {
      return "Invalid security code";
    }
    return null;
  }

// The main method that validates the card expiry date

  String? validateExpiry(String value) {
// If the value is empty or If the value does not contain a '/', return error message
    if (value.isEmpty || !value.contains("/")) {
      return _errorMsg;
    }

// Split the value by '/' and get the month and year parts
    final parts = value.split("/");
    final month = parts.first;
    final year = parts.last;

// // If the month or year parts are not two digits, return an error message
//     if (month.length != 2 || year.length != 2) {
//       return _errorMsg;
//     }

    // if (month.hasDigitsOnly.not || year.hasDigitsOnly.not) {
    //   return _errorMsg;
    // }

    if (month.length > 2 || year.length > 4) {
      return _errorMsg;
    }

// Convert the month and year parts to integers
    final monthInt = _toInt(month);
    final yearInt = _toInt(year);

// If the month is not between 1 and 12, return an error message
    if (monthInt < 1 || monthInt > 12) {
      return _errorMsg;
    }

// If the year is less than the current year, return an error message
    if (yearInt < _currentYear()) {
      return _errorMsg;
    }

// If the year is equal to the current year and the month is less than or equal to the current month, return an error message
    if (yearInt == _currentYear() && monthInt <= _currentMonth()) {
      return _errorMsg;
    }

// If all checks pass, return null to indicate no error
    return null;
  }
}
