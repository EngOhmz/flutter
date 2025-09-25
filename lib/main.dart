import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

import 'core/config/app_config.dart';
import 'core/theme/app_theme.dart';
import 'core/utils/logger.dart';
import 'data/models/profile_model.dart';
import 'presentation/providers/profile_provider.dart';
import 'presentation/screens/error/error_screen.dart';
import 'presentation/screens/profile/profile_screen.dart';

Future<void> main() async {
  // Add error handling for Flutter framework errors
  FlutterError.onError = (details) {
    FlutterError.presentError(details);
    Logger.e('Flutter Error: ${details.exception}',xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
        stackTrace: details.stack, error: details.exception);
  };

  // Add error handling for Dart errors
  PlatformDispatcher.instance.onError = (error, stack) {
    Logger.e('Dart Error: $error', error: error, stackTrace: stack);
    return true;
  };

  // Run the app with error handling
  await runZonedGuarded<Future<void>>(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      try {
        // Set preferred orientations
        await SystemChrome.setPreferredOrientations([
          DeviceOrientation.portraitUp,
          if (!Platform.isAndroid && !Platform.isIOS) // Allow landscape on desktop
            DeviceOrientation.landscapeLeft,
          if (!Platform.isAndroid && !Platform.isIOS)
            DeviceOrientation.landscapeRight,
        ]);

        // Initialize app configuration
        await AppConfig.initialize();

        // Initialize Hive
        await Hive.initFlutter();

        // Register Hive adapters
        if (!Hive.isAdapterRegistered(0)) {
          Hive.registerAdapter(ProfileModelAdapter());
          Hive.registerAdapter(EducationAdapter());
        }

        // Open Hive boxes
        await Hive.openBox<ProfileModel>('profile_box');

        // Set system UI overlay style
        SystemChrome.setSystemUIOverlayStyle(
          const SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: Brightness.dark,
            systemNavigationBarColor: Colors.white,
            systemNavigationBarIconBrightness: Brightness.dark,
          ),
        );

        runApp(
          MultiProvider(
            providers: [
              ChangeNotifierProvider(create: (_) => ProfileProvider()),
              // Add other providers here
              // ChangeNotifierProvider(create: (_) => AuthProvider()),
              // ChangeNotifierProvider(create: (_) => DocumentProvider()),
            ],
            child: const MyApp(),
          ),
        );
      } catch (error, stackTrace) {
        Logger.e('Error during app initialization',
            error: error, stackTrace: stackTrace);
        runApp(const ErrorApp());
      }
    },
    (error, stackTrace) {
      Logger.e('Uncaught error in app', error: error, stackTrace: stackTrace);
    },
  );
}

class ErrorApp extends StatelessWidget {
  const ErrorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: ErrorScreen(
          error: 'An unexpected error occurred',
          onRetry: () {
            // You might want to implement a retry mechanism
          },
        ),
      ),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConfig().appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system, // Use system theme mode
      builder: (context, child) {
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: Theme.of(context).brightness == Brightness.dark
                ? Brightness.light
                : Brightness.dark,
            systemNavigationBarColor: Theme.of(context).scaffoldBackgroundColor,
            systemNavigationBarIconBrightness:
                Theme.of(context).brightness == Brightness.dark
                    ? Brightness.light
                    : Brightness.dark,
          ),
          child: child!,
        );
      },
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  bool _isLocked = false; // Will be used for app lock

  // Placeholder pages - we'll implement these next
  final List<Widget> _pages = [
    const PlaceholderWidget(title: 'Home'),
    const ProfileScreen(),
    const PlaceholderWidget(title: 'Documents'),
    const PlaceholderWidget(title: 'Settings'),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.description_outlined),
            activeIcon: Icon(Icons.description),
            label: 'Documents',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            activeIcon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: true,
        showUnselectedLabels: true,
      ),
    );
  }
}

// Placeholder widget for tabs
class PlaceholderWidget extends StatelessWidget {
  final String title;

  const PlaceholderWidget({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        '$title Page\n(Coming Soon)',
        style: Theme.of(context).textTheme.headlineMedium,
        textAlign: TextAlign.center,
      ),
    );
  }
}
