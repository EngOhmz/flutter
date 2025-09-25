import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// A utility class for handling platform-specific operations.
class PlatformUtils {
  // Private constructor to prevent instantiation
  PlatformUtils._();

  /// Check if the app is running on iOS
  static bool get isIOS => !kIsWeb && Platform.isIOS;

  /// Check if the app is running on Android
  static bool get isAndroid => !kIsWeb && Platform.isAndroid;

  /// Check if the app is running on web
  static bool get isWeb => kIsWeb;

  /// Check if the app is running on macOS
  static bool get isMacOS => !kIsWeb && Platform.isMacOS;

  /// Check if the app is running on Windows
  static bool get isWindows => !kIsWeb && Platform.isWindows;

  /// Check if the app is running on Linux
  static bool get isLinux => !kIsWeb && Platform.isLinux;

  /// Check if the app is running on a mobile device (iOS or Android)
  static bool get isMobile => isAndroid || isIOS;

  /// Check if the app is running on a desktop (macOS, Windows, or Linux)
  static bool get isDesktop => isMacOS || isWindows || isLinux;

  /// Check if the app is running on a tablet
  static bool isTablet(BuildContext context) {
    if (kIsWeb) return false;
    final size = MediaQuery.of(context).size;
    final isTablet = size.shortestSide >= 600;
    return isTablet;
  }

  /// Check if the app is running on a phone
  static bool isPhone(BuildContext context) => !isTablet(context);

  /// Copy text to clipboard
  static Future<void> copyToClipboard(String text, {String? successMessage}) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (successMessage != null) {
      // You might want to show a snackbar or toast here
      debugPrint('Copied to clipboard: $text');
    }
  }

  /// Get the platform-specific file separator
  static String get fileSeparator => Platform.pathSeparator;

  /// Get the application documents directory path
  static String get documentsPath {
    if (kIsWeb) return ''; // Web doesn't have a filesystem
    
    if (isAndroid || isIOS) {
      // For mobile, we'll use the path_provider package
      // This is just a placeholder - you should use path_provider in your code
      return '/data/user/0/com.example.my_life_manager/app_flutter';
    } else if (isWindows) {
      return 'C:\\Users\\[Username]\\AppData\\Local\\my_life_manager';
    } else if (isMacOS) {
      return '/Users/[Username]/Library/Application Support/my_life_manager';
    } else if (isLinux) {
      return '/home/[username]/.local/share/my_life_manager';
    } else {
      return '.'; // Fallback to current directory
    }
  }

  /// Get the application temporary directory path
  static String get tempPath {
    if (kIsWeb) return ''; // Web doesn't have a filesystem
    
    if (isAndroid || isIOS) {
      // For mobile, we'll use the path_provider package
      // This is just a placeholder - you should use path_provider in your code
      return '/data/user/0/com.example.my_life_manager/cache';
    } else if (isWindows) {
      return 'C:\\Users\\[Username]\\AppData\\Local\\Temp\\my_life_manager';
    } else if (isMacOS) {
      return '/var/folders/xx/xxxxxxxxxxxxxxxxxxxxxxxxxxxxxx/T/my_life_manager';
    } else if (isLinux) {
      return '/tmp/my_life_manager';
    } else {
      return '/tmp'; // Fallback to /tmp
    }
  }

  /// Get the application version
  static Future<String> getAppVersion() async {
    // In a real app, you would use package_info_plus or similar
    return '1.0.0';
  }

  /// Get the device model
  static Future<String> getDeviceModel() async {
    if (kIsWeb) return 'Web Browser';
    if (isAndroid) return 'Android Device';
    if (isIOS) return 'iOS Device';
    if (isWindows) return 'Windows PC';
    if (isMacOS) return 'Mac';
    if (isLinux) return 'Linux PC';
    return 'Unknown Device';
  }

  /// Exit the application
  static void exitApp() {
    if (isAndroid || isIOS) {
      // On mobile, we can't force exit the app as it's against platform guidelines
      // Instead, we'll just pop all routes and go to the home screen
      // You should implement this in your app's navigation logic
    } else {
      // On desktop and web, we can exit the app
      exit(0);
    }
  }

  /// Launch a URL in the default browser
  static Future<bool> launchUrl(String url) async {
    // In a real app, you would use url_launcher package
    debugPrint('Launching URL: $url');
    return true;
  }

  /// Check if the device has an internet connection
  static Future<bool> hasInternetConnection() async {
    // In a real app, you would use connectivity_plus and try to reach a known server
    return true;
  }

  /// Get the device's locale
  static String getDeviceLocale(BuildContext context) {
    return Localizations.localeOf(context).toString();
  }

  /// Check if the device is in dark mode
  static bool isDarkMode(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark;
  }

  /// Get the status bar height
  static double getStatusBarHeight(BuildContext context) {
    return MediaQuery.of(context).padding.top;
  }

  /// Get the bottom safe area height
  static double getBottomSafeAreaHeight(BuildContext context) {
    return MediaQuery.of(context).padding.bottom;
  }

  /// Get the keyboard height
  static double getKeyboardHeight(BuildContext context) {
    return MediaQuery.of(context).viewInsets.bottom;
  }

  /// Hide the keyboard
  static void hideKeyboard(BuildContext context) {
    FocusScope.of(context).unfocus();
  }

  /// Show a snackbar
  static void showSnackBar(
    BuildContext context, {
    required String message,
    Duration duration = const Duration(seconds: 4),
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: duration,
        action: actionLabel != null && onAction != null
            ? SnackBarAction(
                label: actionLabel,
                onPressed: onAction,
              )
            : null,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  /// Show a confirmation dialog
  static Future<bool?> showConfirmationDialog(
    BuildContext context, {
    required String title,
    required String message,
    String confirmText = 'OK',
    String cancelText = 'Cancel',
    bool barrierDismissible = true,
  }) async {
    return showDialog<bool>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(cancelText),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(confirmText),
            ),
          ],
        );
      },
    );
  }
}
