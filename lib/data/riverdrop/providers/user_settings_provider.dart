import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habit/data/models/user_settings.dart';
import 'package:hive/hive.dart';

class UserSettingsNotifier extends StateNotifier<UserSettings> {
  final Box<UserSettings> box;

  UserSettingsNotifier(this.box)
    : super(box.get('user_settings', defaultValue: UserSettings())!);

  void toggleTheme() {  
    UserSettings updated = state.toggleTheme();
    state = updated;
    box.put('user_settings', updated);
  }
}

final userSettingsNotifierProvider = StateNotifierProvider<UserSettingsNotifier, UserSettings>((ref) {
  final box = Hive.box<UserSettings>('user_settings_box');
  return UserSettingsNotifier(box);
});

final themeModeProvider = Provider<ThemeMode>((ref) {
  UserSettings userSettings = ref.watch(userSettingsNotifierProvider);
  return userSettings.themeMode;
});