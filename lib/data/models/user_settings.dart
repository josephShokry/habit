import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

part 'user_settings.g.dart';

@HiveType(typeId: 2)
class UserSettings extends HiveObject {
  @HiveField(0)
  final int themeModeIndex;

  ThemeMode get themeMode => ThemeMode.values[themeModeIndex];
  
  UserSettings({int? themeModeIndex}) :
    themeModeIndex = themeModeIndex ?? ThemeMode.light.index;

  UserSettings toggleTheme(){
    ThemeMode newMode = (themeMode == ThemeMode.light) 
      ? ThemeMode.dark 
      : ThemeMode.light;  
    
    return copyWith(
      themeModeIndex: newMode.index
    );
  }

  UserSettings copyWith({int? themeModeIndex}) {
    return UserSettings(
      themeModeIndex:  themeModeIndex ?? this.themeModeIndex
    );
  }
}