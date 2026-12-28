import 'package:intl/intl.dart';

class AppFormatters {
  AppFormatters._();

  static final NumberFormat _intFormatter = NumberFormat('#,##0', 'en_US');

  /// 1234567 -> "1 234 567"
  static String formatInt(num value) {
    return _intFormatter.format(value.round()).replaceAll(',', ' ');
  }

  /// 1234567.8 -> "1 234 568 so'm"
  static String formatSom(num value) {
    return "${formatInt(value)} so'm";
  }

  /// 77383528.15 -> "77 383 528.15", 0.0 -> "0"
  static String formatAmount(double value) {
    if (value == value.roundToDouble()) {
      return formatInt(value);
    }
    final fixed = value.toStringAsFixed(2);
    final parts = fixed.split('.');
    final intPart =
        _intFormatter.format(int.parse(parts[0])).replaceAll(',', ' ');
    return '$intPart.${parts[1]}';
  }
}
