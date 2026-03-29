import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habit/core/themes/dark_theme.dart';
import 'package:habit/core/themes/light_theme.dart';
import 'package:habit/core/utils/logger.dart';
import 'package:habit/core/utils/startup_utils.dart';
import 'package:habit/data/models/habit/group_model.dart';
import 'package:habit/data/models/user_settings.dart';
import 'package:habit/data/riverdrop/providers/user_settings_provider.dart';
import 'package:habit/services/notification_service.dart';
import 'package:habit/ui/pages/main_navigator.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:habit/data/models/habit_model.dart';
import 'package:habit/data/models/user_info.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:habit/l10n/app_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  
  Hive.registerAdapter(UserInfoAdapter());
  Hive.registerAdapter(HabitAdapter());
  Hive.registerAdapter(UserSettingsAdapter());
  Hive.registerAdapter(GroupAdapter());

  await Hive.openBox<Habit>('tasks_box');
  await Hive.openBox<UserInfo>('user_info_box');
  await Hive.openBox<UserSettings>('user_settings_box');
  await Hive.openBox<Group>('groups_box');

  await NotificationService.initNotifications();
  await NotificationService.scheduleDailyNotifications();

  runApp(
    const ProviderScope(
      child: MyApp()
    )
  );
}

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> with WidgetsBindingObserver {

  @override
  void initState() {
    super.initState();
    
    WidgetsBinding.instance.addObserver(this);
    
    WidgetsBinding.instance.addPostFrameCallback((_) {
      logger.i("app_open: user opened the app now!");
      handleAppStartupAndResume(ref);
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    
    if (state == AppLifecycleState.resumed) {
      logger.i("app_open: user resumed the app now!");
      handleAppStartupAndResume(ref);
    }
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
      home: const MainNavigator(),
    );
  }
}