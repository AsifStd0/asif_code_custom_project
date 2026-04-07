import 'package:intl/intl.dart';

class NumberHelper {
  // Format currency (PKR)
  static String formatCurrency(double amount) {
    return 'Rs. ${NumberFormat('#,##0.00').format(amount)}';
  }

  // Format number with commas: 1000000 → 1,000,000
  static String formatNumber(int number) {
    return NumberFormat('#,##0').format(number);
  }

  // Format percentage: 0.75 → 75%
  static String formatPercentage(double value) {
    return '${(value * 100).toStringAsFixed(0)}%';
  }

  // Truncate decimal to 2 places
  static double truncateToTwoDecimals(double value) {
    return double.parse(value.toStringAsFixed(2));
  }

  // Convert string to double safely
  static double? parseDoubleSafely(dynamic value) {
    if (value == null) return null;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value);
    return null;
  }

  // Format file size: 1024 → "1 KB"
  static String formatFileSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    if (bytes < 1024 * 1024 * 1024)
      return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
  }
}

// Usage Example:
// String price = NumberHelper.formatCurrency(1500.5); // "Rs. 1,500.50"
// String size = NumberHelper.formatFileSize(1536000); // "1.5 MB"
