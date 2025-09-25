import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'logger.dart';

/// A utility class for handling navigation in the app.
class NavigationUtils {
  // Private constructor to prevent instantiation
  NavigationUtils._();

  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  /// Get the current context
  static BuildContext? get currentContext => navigatorKey.currentContext;

  /// Get the current state
  static NavigatorState? get currentState => navigatorKey.currentState;

  /// Push a named route
  static Future<T?> pushNamed<T extends Object?>(
    String routeName, {
    Object? arguments,
    bool fullscreenDialog = false,
  }) async {
    try {
      return await currentState?.pushNamed<T>(
        routeName,
        arguments: arguments,
      );
    } catch (e, stackTrace) {
      Logger.e(
        'Error pushing named route: $routeName',
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  /// Push a named route and remove all previous routes
  static Future<T?> pushNamedAndRemoveUntil<T extends Object?>(
    String newRouteName,
    RoutePredicate predicate, {
    Object? arguments,
    bool fullscreenDialog = false,
  }) async {
    try {
      return await currentState?.pushNamedAndRemoveUntil<T>(
        newRouteName,
        predicate,
        arguments: arguments,
      );
    } catch (e, stackTrace) {
      Logger.e(
        'Error pushing named route and removing until: $newRouteName',
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  /// Push a named route and remove all previous routes
  static Future<T?> pushNamedAndRemoveAll<T extends Object?>(
    String newRouteName, {
    Object? arguments,
    bool fullscreenDialog = false,
  }) async {
    return pushNamedAndRemoveUntil<T>(
      newRouteName,
      (route) => false, // Remove all previous routes
      arguments: arguments,
      fullscreenDialog: fullscreenDialog,
    );
  }

  /// Push a route
  static Future<T?> push<T extends Object?>(
    Route<T> route, {
    bool fullscreenDialog = false,
  }) async {
    try {
      return await currentState?.push<T>(route);
    } catch (e, stackTrace) {
      Logger.e(
        'Error pushing route: ${route.settings.name}',
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  /// Push a route with a fade transition
  static Future<T?> pushFade<T extends Object?>(
    Widget page, {
    RouteSettings? settings,
    bool fullscreenDialog = false,
  }) async {
    return push<T>(
      PageRouteBuilder<T>(
        pageBuilder: (context, animation, secondaryAnimation) => page,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
        settings: settings,
        fullscreenDialog: fullscreenDialog,
      ),
    );
  }

  /// Push a route with a slide transition
  static Future<T?> pushSlide<T extends Object?>(
    Widget page, {
    RouteSettings? settings,
    bool fullscreenDialog = false,
    AxisDirection direction = AxisDirection.right,
  }) async {
    return push<T>(
      PageRouteBuilder<T>(
        pageBuilder: (context, animation, secondaryAnimation) => page,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(1.0, 0.0);
          const end = Offset.zero;
          const curve = Curves.easeInOut;

          var tween = Tween(begin: begin, end: end).chain(
            CurveTween(curve: curve),
          );

          var offsetAnimation = animation.drive(tween);

          return SlideTransition(
            position: offsetAnimation,
            child: child,
          );
        },
        settings: settings,
        fullscreenDialog: fullscreenDialog,
      ),
    );
  }

  /// Push a route with a scale transition
  static Future<T?> pushScale<T extends Object?>(
    Widget page, {
    RouteSettings? settings,
    bool fullscreenDialog = false,
  }) async {
    return push<T>(
      PageRouteBuilder<T>(
        pageBuilder: (context, animation, secondaryAnimation) => page,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return ScaleTransition(
            scale: Tween<double>(
              begin: 0.0,
              end: 1.0,
            ).animate(
              CurvedAnimation(
                parent: animation,
                curve: Curves.fastOutSlowIn,
              ),
            ),
            child: child,
          );
        },
        settings: settings,
        fullscreenDialog: fullscreenDialog,
      ),
    );
  }

  /// Push a route with a rotation transition
  static Future<T?> pushRotation<T extends Object?>(
    Widget page, {
    RouteSettings? settings,
    bool fullscreenDialog = false,
  }) async {
    return push<T>(
      PageRouteBuilder<T>(
        pageBuilder: (context, animation, secondaryAnimation) => page,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return RotationTransition(
            turns: Tween<double>(
              begin: 0.0,
              end: 1.0,
            ).animate(
              CurvedAnimation(
                parent: animation,
                curve: Curves.linear,
              ),
            ),
            child: child,
          );
        },
        settings: settings,
        fullscreenDialog: fullscreenDialog,
      ),
    );
  }

  /// Push a route and replace the current route
  static Future<T?> pushReplacementNamed<T extends Object?, TO extends Object?>(
    String routeName, {
    TO? result,
    Object? arguments,
    bool fullscreenDialog = false,
  }) async {
    try {
      return await currentState?.pushReplacementNamed<T, TO>(
        routeName,
        result: result,
        arguments: arguments,
      );
    } catch (e, stackTrace) {
      Logger.e(
        'Error pushing replacement named route: $routeName',
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  /// Push a route and replace the current route
  static Future<T?> pushReplacement<T extends Object?, TO extends Object?>(
    Route<T> route, {
    TO? result,
    bool fullscreenDialog = false,
  }) async {
    try {
      return await currentState?.pushReplacement<T, TO>(
        route,
        result: result,
      );
    } catch (e, stackTrace) {
      Logger.e(
        'Error pushing replacement route: ${route.settings.name}',
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  /// Pop the current route
  static void pop<T extends Object?>([T? result]) {
    try {
      if (currentState?.canPop() ?? false) {
        currentState?.pop<T>(result);
      }
    } catch (e, stackTrace) {
      Logger.e(
        'Error popping route',
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  /// Pop until a named route
  static void popUntil(String routeName) {
    try {
      currentState?.popUntil((route) => route.settings.name == routeName);
    } catch (e, stackTrace) {
      Logger.e(
        'Error popping until route: $routeName',
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  /// Pop to the first route
  static void popToFirst() {
    try {
      currentState?.popUntil((route) => route.isFirst);
    } catch (e, stackTrace) {
      Logger.e(
        'Error popping to first route',
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  /// Check if a route can be popped
  static bool canPop() {
    return currentState?.canPop() ?? false;
  }

  /// Show a dialog
  static Future<T?> showDialog<T>({
    required WidgetBuilder builder,
    bool barrierDismissible = true,
    Color? barrierColor = Colors.black54,
    String? barrierLabel,
    bool useSafeArea = true,
    bool useRootNavigator = true,
    RouteSettings? routeSettings,
    Offset? anchorPoint,
  }) async {
    try {
      return await showDialog<T>(
        context: navigatorKey.currentContext!,
        builder: builder,
        barrierDismissible: barrierDismissible,
        barrierColor: barrierColor,
        barrierLabel: barrierLabel,
        useSafeArea: useSafeArea,
        useRootNavigator: useRootNavigator,
        routeSettings: routeSettings,
        anchorPoint: anchorPoint,
      );
    } catch (e, stackTrace) {
      Logger.e(
        'Error showing dialog',
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  /// Show a bottom sheet
  static Future<T?> showBottomSheet<T>({
    required WidgetBuilder builder,
    Color? backgroundColor,
    double? elevation,
    ShapeBorder? shape,
    Clip? clipBehavior,
    BoxConstraints? constraints,
    Color? barrierColor,
    bool isScrollControlled = false,
    bool useRootNavigator = false,
    bool isDismissible = true,
    bool enableDrag = true,
    RouteSettings? routeSettings,
    AnimationController? transitionAnimationController,
  }) async {
    try {
      return await showModalBottomSheet<T>(
        context: navigatorKey.currentContext!,
        builder: builder,
        backgroundColor: backgroundColor,
        elevation: elevation,
        shape: shape,
        clipBehavior: clipBehavior,
        constraints: constraints,
        barrierColor: barrierColor,
        isScrollControlled: isScrollControlled,
        useRootNavigator: useRootNavigator,
        isDismissible: isDismissible,
        enableDrag: enableDrag,
        routeSettings: routeSettings,
        transitionAnimationController: transitionAnimationController,
      );
    } catch (e, stackTrace) {
      Logger.e(
        'Error showing bottom sheet',
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  /// Show a general dialog
  static Future<T?> showGeneralDialog<T>({
    required RoutePageBuilder pageBuilder,
    bool barrierDismissible = true,
    String? barrierLabel,
    Color barrierColor = const Color(0x80000000),
    Duration transitionDuration = const Duration(milliseconds: 200),
    RouteTransitionsBuilder? transitionBuilder,
    bool useRootNavigator = true,
    RouteSettings? routeSettings,
  }) async {
    try {
      return await showGeneralDialog<T>(
        context: navigatorKey.currentContext!,
        pageBuilder: pageBuilder,
        barrierDismissible: barrierDismissible,
        barrierLabel: barrierLabel,
        barrierColor: barrierColor,
        transitionDuration: transitionDuration,
        transitionBuilder: transitionBuilder ??
            (context, animation, secondaryAnimation, child) {
              return FadeTransition(
                opacity: animation,
                child: ScaleTransition(
                  scale: Tween<double>(
                    begin: 0.8,
                    end: 1.0,
                  ).animate(
                    CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeOutCubic,
                    ),
                  ),
                  child: child,
                ),
              );
            },
        useRootNavigator: useRootNavigator,
        routeSettings: routeSettings,
      );
    } catch (e, stackTrace) {
      Logger.e(
        'Error showing general dialog',
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  /// Set the system UI overlay style
  static void setSystemUIOverlayStyle(SystemUiOverlayStyle style) {
    try {
      SystemChrome.setSystemUIOverlayStyle(style);
    } catch (e, stackTrace) {
      Logger.e(
        'Error setting system UI overlay style',
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  /// Set the preferred orientations
  static Future<void> setPreferredOrientations(
    List<DeviceOrientation> orientations,
  ) async {
    try {
      await SystemChrome.setPreferredOrientations(orientations);
    } catch (e, stackTrace) {
      Logger.e(
        'Error setting preferred orientations',
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  /// Set the system UI mode
  static Future<void> setSystemUIMode(
    SystemUiMode mode, {
    List<SystemUiOverlay>? overlays,
  }) async {
    try {
      await SystemChrome.setEnabledSystemUIMode(mode, overlays: overlays);
    } catch (e, stackTrace) {
      Logger.e(
        'Error setting system UI mode',
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  /// Set the system UI visibility
  static void setSystemUIOverlayVisibility({
    bool top = true,
    bool bottom = true,
  }) {
    try {
      SystemChrome.setEnabledSystemUIMode(
        top && bottom
            ? SystemUiMode.edgeToEdge
            : top
                ? SystemUiMode.manual
                : bottom
                    ? SystemUiMode.manual
                    : SystemUiMode.immersiveSticky,
        overlays: [
          if (top) SystemUiOverlay.top,
          if (bottom) SystemUiOverlay.bottom,
        ],
      );
    } catch (e, stackTrace) {
      Logger.e(
        'Error setting system UI overlay visibility',
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  /// Restore the system UI to default
  static void restoreSystemUI() {
    try {
      SystemChrome.setEnabledSystemUIMode(
        SystemUiMode.edgeToEdge,
        overlays: [
          SystemUiOverlay.top,
          SystemUiOverlay.bottom,
        ],
      );
      SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: Colors.transparent,
      ));
    } catch (e, stackTrace) {
      Logger.e(
        'Error restoring system UI',
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  /// Restart the app by navigating to the root and then to the home route
  static void restartApp(String homeRouteName) {
    try {
      navigatorKey.currentState?.pushNamedAndRemoveUntil(
        homeRouteName,
        (route) => false,
      );
    } catch (e, stackTrace) {
      Logger.e(
        'Error restarting app',
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  /// Get the current route name
  static String? getCurrentRouteName() {
    try {
      String? currentRouteName;
      navigatorKey.currentState?.popUntil((route) {
        currentRouteName = route.settings.name;
        return true;
      });
      return currentRouteName;
    } catch (e, stackTrace) {
      Logger.e(
        'Error getting current route name',
        error: e,
        stackTrace: stackTrace,
      );
      return null;
    }
  }

  /// Check if the current route is the given route name
  static bool isCurrentRoute(String routeName) {
    return getCurrentRouteName() == routeName;
  }

  /// Push a route and wait for a result
  static Future<T?> pushForResult<T extends Object?>(
    Route<T> route,
  ) async {
    try {
      return await currentState?.push<T>(route);
    } catch (e, stackTrace) {
      Logger.e(
        'Error pushing route for result: ${route.settings.name}',
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  /// Push a named route and wait for a result
  static Future<T?> pushNamedForResult<T extends Object?>(
    String routeName, {
    Object? arguments,
    bool fullscreenDialog = false,
  }) async {
    try {
      return await currentState?.pushNamed<T>(
        routeName,
        arguments: arguments,
      );
    } catch (e, stackTrace) {
      Logger.e(
        'Error pushing named route for result: $routeName',
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  /// Show a loading dialog
  static void showLoadingDialog({
    String message = 'Loading...',
    bool barrierDismissible = false,
  }) {
    try {
      showDialog(
        context: navigatorKey.currentContext!,
        barrierDismissible: barrierDismissible,
        builder: (context) => WillPopScope(
          onWillPop: () async => barrierDismissible,
          child: AlertDialog(
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircularProgressIndicator(),
                const SizedBox(height: 16),
                Text(message),
              ],
            ),
          ),
        ),
      );
    } catch (e, stackTrace) {
      Logger.e(
        'Error showing loading dialog',
        error: e,
        stackTrace: stackTrace,
      );
    }
  }

  /// Hide the current dialog
  static void hideDialog() {
    try {
      if (navigatorKey.currentState?.canPop() ?? false) {
        navigatorKey.currentState?.pop();
      }
    } catch (e, stackTrace) {
      Logger.e(
        'Error hiding dialog',
        error: e,
        stackTrace: stackTrace,
      );
    }
  }
}
