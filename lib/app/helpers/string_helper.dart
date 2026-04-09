class StringHelper {
  // Capitalize first letter
  static String capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1).toLowerCase();
  }

  // Capitalize each word
  static String capitalizeEachWord(String text) {
    if (text.isEmpty) return text;
    return text
        .split(' ')
        .map(
          (word) => word.isNotEmpty
              ? word[0].toUpperCase() + word.substring(1).toLowerCase()
              : '',
        )
        .join(' ');
  }

  // Truncate text with ellipsis
  static String truncate(String text, int maxLength) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}...';
  }

  // Check if string is empty or null
  static bool isNullOrEmpty(String? text) {
    return text == null || text.trim().isEmpty;
  }

  // Remove all whitespace
  static String removeWhitespace(String text) {
    return text.replaceAll(RegExp(r'\s+'), '');
  }

  // Mask email: "john@gmail.com" → "j***@gmail.com"
  static String maskEmail(String email) {
    final parts = email.split('@');
    if (parts.length != 2) return email;

    final username = parts[0];
    if (username.length <= 2) return email;

    final masked =
        '${username[0]}${'*' * (username.length - 2)}${username[username.length - 1]}';
    return '$masked@${parts[1]}';
  }

  // Mask phone: "03001234567" → "0300*****67"
  static String maskPhone(String phone) {
    if (phone.length < 8) return phone;
    return '${phone.substring(0, 4)}${'*' * 5}${phone.substring(phone.length - 2)}';
  }
}

// Usage Example:
// String name = StringHelper.capitalizeEachWord('john doe'); // "John Doe"
// String short = StringHelper.truncate('Very long text here', 10); // "Very long..."
// String masked = StringHelper.maskEmail('john@gmail.com'); // "j***@gmail.com"
