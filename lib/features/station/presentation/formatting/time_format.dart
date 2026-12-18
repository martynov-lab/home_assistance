/// "just now", "12 s ago", "5 min ago", "2 h ago".
String formatAgo(DateTime time, DateTime now) {
  final elapsed = now.difference(time);
  if (elapsed.inSeconds < 5) return 'just now';
  if (elapsed.inMinutes < 1) return '${elapsed.inSeconds} s ago';
  if (elapsed.inHours < 1) return '${elapsed.inMinutes} min ago';
  return '${elapsed.inHours} h ago';
}

/// 24-hour clock time, `HH:mm`.
String formatClock(DateTime time) =>
    '${_twoDigits(time.hour)}:${_twoDigits(time.minute)}';

/// "3 d 4 h", "4 h 12 min", "12 min".
String formatUptime(Duration uptime) {
  final days = uptime.inDays;
  final hours = uptime.inHours % Duration.hoursPerDay;
  final minutes = uptime.inMinutes % Duration.minutesPerHour;
  if (days > 0) return '$days d $hours h';
  if (hours > 0) return '$hours h $minutes min';
  return '$minutes min';
}

String _twoDigits(int value) => value.toString().padLeft(2, '0');
