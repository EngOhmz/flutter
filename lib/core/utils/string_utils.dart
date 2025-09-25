import 'package:intl/intl.dart';

/// A utility class for string operations.
class StringUtils {
  // Private constructor to prevent instantiation
  StringUtils._();

  /// Check if a string is null or empty
  static bool isNullOrEmpty(String? str) {
    return str == null || str.trim().isEmpty;
  }

  /// Check if a string is not null and not empty
  static bool isNotNullOrEmpty(String? str) {
    return !isNullOrEmpty(str);
  }

  /// Capitalize the first letter of a string
  static String capitalize(String str) {
    if (isNullOrEmpty(str)) return str ?? '';
    return '${str[0].toUpperCase()}${str.substring(1).toLowerCase()}';
  }

  /// Capitalize the first letter of each word in a string
  static String capitalizeWords(String str) {
    if (isNullOrEmpty(str)) return str ?? '';
    return str.split(' ').map((word) => capitalize(word)).join(' ');
  }

  /// Truncate a string to a specified length and add an ellipsis if needed
  static String truncate(String str, int maxLength, {String ellipsis = '...'}) {
    if (isNullOrEmpty(str)) return str ?? '';
    if (str.length <= maxLength) return str;
    return '${str.substring(0, maxLength)}$ellipsis';
  }

  /// Remove all whitespace from a string
  static String removeWhitespace(String str) {
    if (isNullOrEmpty(str)) return str ?? '';
    return str.replaceAll(RegExp(r'\s+'), '');
  }

  /// Check if a string is a valid email address
  static bool isValidEmail(String? email) {
    if (isNullOrEmpty(email)) return false;
    final emailRegex = RegExp(
      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
      caseSensitive: false,
      multiLine: false,
    );
    return emailRegex.hasMatch(email!);
  }

  /// Check if a string is a valid URL
  static bool isValidUrl(String? url) {
    if (isNullOrEmpty(url)) return false;
    final urlRegex = RegExp(
      r'^(?:http|https):\/\/[\w.-]+(?:\.[\w\.-]+)+[\w\-\._~:/?#[\]@!\$&\'\(\)\*\+,;=.]+$',
      caseSensitive: false,
      multiLine: false,
    );
    return urlRegex.hasMatch(url!);
  }

  /// Check if a string is a valid phone number
  /// This is a basic validation - you might need to adjust the pattern based on your requirements
  static bool isValidPhoneNumber(String? phoneNumber) {
    if (isNullOrEmpty(phoneNumber)) return false;
    final phoneRegex = RegExp(r'^[+]*[(]{0,1}[0-9]{1,4}[)]{0,1}[-\s\./0-9]*$');
    return phoneRegex.hasMatch(phoneNumber!);
  }

  /// Format a number with commas as thousand separators
  static String formatNumber(int number) {
    return NumberFormat('#,###').format(number);
  }

  /// Format a double with a fixed number of decimal places
  static String formatDouble(double number, {int decimalPlaces = 2}) {
    return number.toStringAsFixed(decimalPlaces);
  }

  /// Format a file size in bytes to a human-readable string
  static String formatFileSize(int bytes, {int decimals = 2}) {
    if (bytes <= 0) return '0 B';
    const suffixes = ['B', 'KB', 'MB', 'GB', 'TB', 'PB', 'EB', 'ZB', 'YB'];
    final i = (log(bytes) / log(1024)).floor();
    return '${(bytes / pow(1024, i)).toStringAsFixed(decimals)} ${suffixes[i]}';
  }

  /// Extract all URLs from a string
  static List<String> extractUrls(String text) {
    if (isNullOrEmpty(text)) return [];
    final urlRegex = RegExp(
      r'(?:(?:https?|ftp):\/\/)?[\w/\-?=%.]+\.[\w/\-?=%.]+',
      caseSensitive: false,
      multiLine: false,
    );
    return urlRegex.allMatches(text).map((match) => match.group(0)!).toList();
  }

  /// Mask sensitive information like credit card numbers or SSN
  static String maskSensitiveInfo(String input, {int visibleDigits = 4, String maskChar = '*'}) {
    if (isNullOrEmpty(input)) return input ?? '';
    if (input.length <= visibleDigits) return maskChar * input.length;
    final maskedLength = input.length - visibleDigits;
    return '${maskChar * maskedLength}${input.substring(maskedLength)}';
  }

  /// Convert a string to a slug (URL-friendly string)
  static String toSlug(String str) {
    if (isNullOrEmpty(str)) return '';
    return str
        .toLowerCase()
        .replaceAll(RegExp(r'[^\w\s-]'), '') // Remove special characters
        .replaceAll(RegExp(r'\s+'), '-') // Replace spaces with -
        .replaceAll(RegExp('-+'), '-') // Replace multiple - with single -
        .trim();
  }

  /// Check if a string contains only digits
  static bool isDigitsOnly(String str) {
    if (isNullOrEmpty(str)) return false;
    return RegExp(r'^\d+$').hasMatch(str);
  }

  /// Check if a string contains only letters
  static bool isAlpha(String str) {
    if (isNullOrEmpty(str)) return false;
    return RegExp(r'^[a-zA-Z]+$').hasMatch(str);
  }

  /// Check if a string contains only alphanumeric characters
  static bool isAlphanumeric(String str) {
    if (isNullOrEmpty(str)) return false;
    return RegExp(r'^[a-zA-Z0-9]+$').hasMatch(str);
  }

  /// Count the number of words in a string
  static int countWords(String str) {
    if (isNullOrEmpty(str)) return 0;
    return str.trim().split(RegExp(r'\s+')).length;
  }

  /// Check if a string is a palindrome
  static bool isPalindrome(String str) {
    if (isNullOrEmpty(str)) return false;
    final cleanStr = str.replaceAll(RegExp(r'[^\w]'), '').toLowerCase();
    return cleanStr == cleanStr.split('').reversed.join('');
  }

  /// Generate a random string of a given length
  static String generateRandomString(int length, {bool includeSpecialChars = false}) {
    const chars = 'AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsTtUuVvWwXxYyZz1234567890';
    final specialChars = r'!@#%^&*()_+-=[]{}|;:,.<>?';
    final allChars = includeSpecialChars ? chars + specialChars : chars;
    
    return String.fromCharCodes(
      Iterable.generate(
        length,
        (_) => allChars.codeUnitAt(Random().nextInt(allChars.length)),
      ),
    );
  }

  /// Convert a string to a boolean
  /// Returns true for 'true', '1', 'yes', 'y', 't' (case-insensitive)
  static bool toBool(String str) {
    if (isNullOrEmpty(str)) return false;
    return ['true', '1', 'yes', 'y', 't'].contains(str.trim().toLowerCase());
  }

  /// Convert a string to a list of characters
  static List<String> toChars(String str) {
    if (isNullOrEmpty(str)) return [];
    return str.split('');
  }

  /// Convert a string to title case
  static String toTitleCase(String str) {
    if (isNullOrEmpty(str)) return str ?? '';
    return str.split(' ').map((word) {
      if (word.isEmpty) return '';
      return '${word[0].toUpperCase()}${word.substring(1).toLowerCase()}';
    }).join(' ');
  }

  /// Check if a string starts with any of the given prefixes
  static bool startsWithAny(String str, List<String> prefixes, {bool ignoreCase = false}) {
    if (isNullOrEmpty(str)) return false;
    return prefixes.any((prefix) => ignoreCase 
        ? str.toLowerCase().startsWith(prefix.toLowerCase())
        : str.startsWith(prefix));
  }

  /// Check if a string ends with any of the given suffixes
  static bool endsWithAny(String str, List<String> suffixes, {bool ignoreCase = false}) {
    if (isNullOrEmpty(str)) return false;
    return suffixes.any((suffix) => ignoreCase
        ? str.toLowerCase().endsWith(suffix.toLowerCase())
        : str.endsWith(suffix));
  }

  /// Remove all non-alphanumeric characters from a string
  static String removeNonAlphanumeric(String str) {
    if (isNullOrEmpty(str)) return str ?? '';
    return str.replaceAll(RegExp(r'[^a-zA-Z0-9]'), '');
  }

  /// Convert a string to a valid filename
  static String toFilename(String str, {String replacement = '_'}) {
    if (isNullOrEmpty(str)) return '';
    return str
        .replaceAll(RegExp(r'[\\/:*?"<>|]'), replacement) // Remove invalid filename characters
        .replaceAll(RegExp('\s+'), replacement) // Replace whitespace with replacement
        .replaceAll(RegExp('$replacement+'), replacement) // Replace multiple replacements with single
        .trim();
  }
}
