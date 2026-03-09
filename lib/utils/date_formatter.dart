import 'package:intl/intl.dart';

class DateFormatter {
  static String formatDate(String? date) {
    if (date == null || date.isEmpty) return "-";
    try {
      final DateTime parsedDate = DateTime.parse(date);
      return DateFormat('dd MM yyyy').format(parsedDate);
    } catch (e) {
      return "-";
    }
  }
}
