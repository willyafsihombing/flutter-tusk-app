import 'package:intl/intl.dart';

class DateFormatter {
  static String toDisplay(String rawDate) {
    if (rawDate.isEmpty) return '-';
    try {
      final date = DateTime.parse(rawDate);
      return DateFormat('dd MMM yyyy, HH:mm').format(date);
    } catch (_) {
      return rawDate;
    }
  }

  static String toApiFormat(DateTime date) {
    return DateFormat('yyyy-MM-dd').format(date);
  }
}
