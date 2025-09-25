import 'package:intl/intl.dart';

/// A utility class for handling date and time operations.
class AppDateUtils {
  // Private constructor to prevent instantiation
  AppDateUtils._();

  /// Format a DateTime to a string with the given format pattern
  /// 
  /// Example:
  /// ```dart
  /// formatDate(DateTime(2023, 1, 1), 'yyyy-MM-dd') // '2023-01-01'
  /// formatDate(DateTime(2023, 1, 1, 13, 30), 'hh:mm a') // '01:30 PM'
  /// ```
  static String formatDate(DateTime? date, String formatPattern) {
    if (date == null) return '';
    return DateFormat(formatPattern).format(date);
  }

  /// Parse a date string with the given format pattern
  /// 
  /// Returns null if the string cannot be parsed
  static DateTime? parseDate(String? dateString, String formatPattern) {
    if (dateString == null || dateString.isEmpty) return null;
    try {
      return DateFormat(formatPattern).parse(dateString);
    } catch (e) {
      return null;
    }
  }

  /// Format a date to a relative time string (e.g., '2 hours ago', 'yesterday')
  static String formatRelativeTime(DateTime date, {bool numericDates = true}) {
    final now = DateTime.now();
    final difference = now.difference(date);
    
    if (difference.inDays > 365) {
      final years = (difference.inDays / 365).floor();
      return numericDates ? '$years year${years > 1 ? 's' : ''} ago' : 'Last year';
    } else if (difference.inDays > 30) {
      final months = (difference.inDays / 30).floor();
      return numericDates ? '$months month${months > 1 ? 's' : ''} ago' : 'Last month';
    } else if (difference.inDays > 1) {
      return '${difference.inDays} days ago';
    } else if (difference.inDays == 1) {
      return numericDates ? '1 day ago' : 'Yesterday';
    } else if (difference.inHours > 1) {
      return '${difference.inHours} hours ago';
    } else if (difference.inMinutes > 1) {
      return '${difference.inMinutes} minutes ago';
    } else if (difference.inSeconds > 30) {
      return '${difference.inSeconds} seconds ago';
    } else {
      return 'Just now';
    }
  }

  /// Format a duration to a human-readable string
  /// 
  /// Example:
  /// ```dart
  /// formatDuration(Duration(hours: 2, minutes: 30)) // '2h 30m'
  /// formatDuration(Duration(minutes: 45)) // '45m'
  /// formatDuration(Duration(seconds: 90)) // '1m 30s'
  /// ```
  static String formatDuration(Duration duration) {
    final buffer = StringBuffer();
    
    if (duration.inHours > 0) {
      buffer.write('${duration.inHours}h ');
    }
    
    final minutes = duration.inMinutes.remainder(60);
    if (minutes > 0 || duration.inHours > 0) {
      buffer.write('${minutes}m ');
    }
    
    final seconds = duration.inSeconds.remainder(60);
    if (seconds > 0 || (duration.inMinutes == 0 && duration.inHours == 0)) {
      buffer.write('${seconds}s');
    }
    
    return buffer.toString().trim();
  }

  /// Check if two dates are the same day
  static bool isSameDay(DateTime? a, DateTime? b) {
    if (a == null || b == null) return false;
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  /// Check if a date is today
  static bool isToday(DateTime date) {
    return isSameDay(date, DateTime.now());
  }

  /// Check if a date is yesterday
  static bool isYesterday(DateTime date) {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return isSameDay(date, yesterday);
  }

  /// Get the start of the day (00:00:00) for a given date
  static DateTime startOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  /// Get the end of the day (23:59:59.999) for a given date
  static DateTime endOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day, 23, 59, 59, 999);
  }

  /// Get the start of the week (Monday) for a given date
  static DateTime startOfWeek(DateTime date) {
    // Find the previous Monday
    var monday = date.subtract(Duration(days: date.weekday - 1));
    return DateTime(monday.year, monday.month, monday.day);
  }

  /// Get the end of the week (Sunday) for a given date
  static DateTime endOfWeek(DateTime date) {
    // Find the next Sunday
    var sunday = date.add(Duration(days: DateTime.daysPerWeek - date.weekday));
    return DateTime(sunday.year, sunday.month, sunday.day, 23, 59, 59, 999);
  }

  /// Get the start of the month for a given date
  static DateTime startOfMonth(DateTime date) {
    return DateTime(date.year, date.month, 1);
  }

  /// Get the end of the month for a given date
  static DateTime endOfMonth(DateTime date) {
    // Get the first day of the next month and subtract one day
    final nextMonth = DateTime(date.year, date.month + 1, 1);
    return DateTime(nextMonth.year, nextMonth.month, 0, 23, 59, 59, 999);
  }

  /// Get the start of the year for a given date
  static DateTime startOfYear(DateTime date) {
    return DateTime(date.year, 1, 1);
  }

  /// Get the end of the year for a given date
  static DateTime endOfYear(DateTime date) {
    return DateTime(date.year, 12, 31, 23, 59, 59, 999);
  }

  /// Get a list of days in a month
  static List<DateTime> daysInMonth(DateTime month) {
    final first = startOfMonth(month);
    final last = endOfMonth(month);
    final days = last.difference(first).inDays + 1;
    
    return List.generate(
      days,
      (i) => DateTime.utc(first.year, first.month, i + 1),
    );
  }

  /// Get a list of weeks in a month
  static List<List<DateTime?>> weeksInMonth(DateTime month) {
    final first = startOfMonth(month);
    final last = endOfMonth(month);
    
    // Find the first day of the first week (Monday)
    final firstDayOfWeek = first.subtract(Duration(days: first.weekday - 1));
    
    // Find the last day of the last week (Sunday)
    final lastDayOfWeek = last.add(Duration(days: DateTime.daysPerWeek - last.weekday));
    
    final days = lastDayOfWeek.difference(firstDayOfWeek).inDays + 1;
    final weeks = <List<DateTime?>>[];
    
    for (var i = 0; i < days; i += DateTime.daysPerWeek) {
      final week = <DateTime?>[];
      
      for (var j = 0; j < DateTime.daysPerWeek; j++) {
        final day = firstDayOfWeek.add(Duration(days: i + j));
        week.add(day.month == month.month ? day : null);
      }
      
      weeks.add(week);
    }
    
    return weeks;
  }

  /// Get the age from a birth date
  static int calculateAge(DateTime birthDate) {
    final now = DateTime.now();
    var age = now.year - birthDate.year;
    
    // Adjust age if birthday hasn't occurred yet this year
    if (now.month < birthDate.month || 
        (now.month == birthDate.month && now.day < birthDate.day)) {
      age--;
    }
    
    return age;
  }

  /// Check if a year is a leap year
  static bool isLeapYear(int year) {
    return (year % 4 == 0 && year % 100 != 0) || (year % 400 == 0);
  }

  /// Get the number of days in a month
  static int daysInMonthCount(int year, int month) {
    return month == DateTime.february
        ? (isLeapYear(year) ? 29 : 28)
        : const [31, -1, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31][month - 1];
  }

  /// Format a date range to a string
  /// 
  /// Example:
  /// ```dart
  /// final start = DateTime(2023, 1, 1);
  /// final end = DateTime(2023, 1, 15);
  /// formatDateRange(start, end, 'MMM d', ' - ') // 'Jan 1 - 15, 2023'
  /// ```
  static String formatDateRange(
    DateTime? start,
    DateTime? end, {
    String format = 'MMM d, yyyy',
    String separator = ' - ',
  }) {
    if (start == null && end == null) return '';
    if (start == null) return formatDate(end, format);
    if (end == null) return formatDate(start, format);
    
    if (isSameDay(start, end)) {
      return formatDate(start, format);
    }
    
    if (start.year == end.year) {
      if (start.month == end.month) {
        return '${formatDate(start, 'MMM d')}${separator}${formatDate(end, 'd, yyyy')}';
      } else {
        return '${formatDate(start, 'MMM d')}${separator}${formatDate(end, 'MMM d, yyyy')}';
      }
    }
    
    return '${formatDate(start, format)}$separator${formatDate(end, format)}';
  }
}
