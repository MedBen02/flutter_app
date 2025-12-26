import 'package:intl/intl.dart';

extension DateExtension on DateTime {
  String toLocalDate() => DateFormat.yMMMd('en').format(this);
}
