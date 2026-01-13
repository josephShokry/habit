import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habit/utils/logger.dart';
import 'package:habit/data/models/user_settings.dart';
import 'package:habit/data/riverdrop/providers/user_settings_provider.dart';
import 'package:habit/services/notification_service.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:habit/data/models/habit_model.dart';
import 'package:habit/data/models/user_info.dart';
import 'package:habit/data/riverdrop/providers/habits_provider.dart';
import 'package:habit/data/riverdrop/providers/user_info_provider.dart';
import 'package:habit/ui/pages/habits_page.dart';
import 'package:habit/utils/date_utils.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:habit/l10n/app_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  
  Hive.registerAdapter(UserInfoAdapter());
  Hive.registerAdapter(HabitAdapter());
  Hive.registerAdapter(UserSettingsAdapter());

  await Hive.openBox<Habit>('tasks_box');
  await Hive.openBox<UserInfo>('user_info_box');
  await Hive.openBox<UserSettings>('user_settings_box');

  await NotificationService.initNotifications();
  await NotificationService.scheduleDailyNotifications();

  runApp(
    const ProviderScope(
      child: MyApp()
    )
  );
}

// ✅ Convert to ConsumerStatefulWidget to access ref
class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

// ✅ Add WidgetsBindingObserver to detect app lifecycle
class _MyAppState extends ConsumerState<MyApp> with WidgetsBindingObserver {

  @override
  void initState() {
    super.initState();
    
    // ✅ Register lifecycle observer
    WidgetsBinding.instance.addObserver(this);
    
    // ✅ Check for missed punishments on app start
    WidgetsBinding.instance.addPostFrameCallback((_) {
      logger.i("app_open: user opened the app now!");
      _checkForMissedPunishments();
    });
  }

  @override
  void dispose() {
    // ✅ Unregister observer
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  // ✅ Detect when app resumes from background
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    
    if (state == AppLifecycleState.resumed) {
      // App came back to foreground - check for punishments
      logger.i("app_open: user resumed the app now!");
      _checkForMissedPunishments();
    }
  }

  void _checkForMissedPunishments() {
    final lastCheck = ref.read(userInfoProvider).lastPunishmentCheckDate;
    final now = DateTime.now();
    
    // First time - initialize
    if (lastCheck == null) {
      ref.read(userInfoProvider.notifier).setLastPunishmentCheckDate(now);
      return;
    }
    
    // Count checkpoints
    final checkpointCount = lastCheck.countOfCheckPoints(now);
    
    if (checkpointCount == 0) {
      return; // No checkpoints passed
    }
    
    // Count missed habits
    final missedHabits = ref.read(habitsProvider.notifier).countNumberOfMissedHabits(
      DateTime(now.year, now.month, now.day),
      checkpointCount,
    );
    
    // Apply punishment
    ref.read(userInfoProvider.notifier).punishForMissedHabits(missedHabits);
    
    // Update last check
    ref.read(userInfoProvider.notifier).setLastPunishmentCheckDate(now);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Habit",
      locale: Locale("en"),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      themeMode: ref.watch(themeModeProvider),      
      theme: lightTheme,      
      darkTheme: darkTheme,
      home: HabitsPage(),
    );
  }
  
  ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF6366F1), // Indigo
      brightness: Brightness.light,
    ),
    scaffoldBackgroundColor: const Color(0xFFF8FAFC),
    fontFamily: 'SF Pro Display',
    textTheme: const TextTheme(
      displayLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, letterSpacing: -0.5),
      titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w600, letterSpacing: -0.3),
      titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      bodyLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.normal),
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      color: Colors.white,
    ),
    appBarTheme: const AppBarTheme(
      elevation: 0,
      centerTitle: false,
      backgroundColor: Color(0xFFF8FAFC),
      foregroundColor: Color(0xFF0F172A),
    ),
  );


  ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF818CF8),
      brightness: Brightness.dark,
    ),
    scaffoldBackgroundColor: const Color(0xFF0F172A),
    fontFamily: 'SF Pro Display',
    textTheme: const TextTheme(
      displayLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, letterSpacing: -0.5),
      titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w600, letterSpacing: -0.3),
      titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      bodyLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.normal),
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      color: const Color(0xFF1E293B),
    ),
    appBarTheme: const AppBarTheme(
      elevation: 0,
      centerTitle: false,
      backgroundColor: Color(0xFF0F172A),
      foregroundColor: Color(0xFFF1F5F9),
    ),
  ); 
}