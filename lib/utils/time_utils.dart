import 'package:intl/intl.dart';

String formatTimestamp(int timestamp) {
  final date = DateTime.fromMillisecondsSinceEpoch(timestamp);
  return DateFormat('HH:mm:ss').format(date);
}

String formatTimestampWithMs(int timestamp) {
  final date = DateTime.fromMillisecondsSinceEpoch(timestamp);
  return '${DateFormat('HH:mm:ss').format(date)}.${(timestamp % 1000).toString().padLeft(3, '0')}';
}
