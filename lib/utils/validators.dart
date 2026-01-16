class Validators {
  /// Validates if the input string is not empty or whitespace only
  static String? validateNotEmpty(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName cannot be empty';
    }
    return null;
  }
  
  /// Validates the admin access key
  static String? validateAccessKey(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Access key is required';
    }
    return null;
  }
  
  /// Checks if a string is composed entirely of whitespace
  static bool isWhitespaceOnly(String? value) {
    return value == null || value.trim().isEmpty;
  }
}