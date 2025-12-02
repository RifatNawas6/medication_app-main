import 'package:intl/intl.dart';

class DateTimeHelper {
  // Format date to "EEEE, dd MMM yyyy"
  static String formatFullDayMonthYear(DateTime dateTime) =>
      DateFormat("EEEE, dd MMM yyyy").format(DateTime.now());
}
