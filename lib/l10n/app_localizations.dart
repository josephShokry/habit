import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Habit'**
  String get appTitle;

  /// No description provided for @habits.
  ///
  /// In en, this message translates to:
  /// **'Habits'**
  String get habits;

  /// No description provided for @addHabit.
  ///
  /// In en, this message translates to:
  /// **'Add Habit'**
  String get addHabit;

  /// No description provided for @calendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get calendar;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @todayProgress.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Progress'**
  String get todayProgress;

  /// No description provided for @hp.
  ///
  /// In en, this message translates to:
  /// **'HP'**
  String get hp;

  /// No description provided for @xp.
  ///
  /// In en, this message translates to:
  /// **'XP'**
  String get xp;

  /// No description provided for @habitsSummary.
  ///
  /// In en, this message translates to:
  /// **'{completed}/{total} habits'**
  String habitsSummary(Object completed, Object total);

  /// No description provided for @levelShort.
  ///
  /// In en, this message translates to:
  /// **'Lv {level}'**
  String levelShort(Object level);

  /// No description provided for @editHabit.
  ///
  /// In en, this message translates to:
  /// **'Edit Habit'**
  String get editHabit;

  /// No description provided for @newHabit.
  ///
  /// In en, this message translates to:
  /// **'New Habit'**
  String get newHabit;

  /// No description provided for @enterHabitTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter habit title'**
  String get enterHabitTitle;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @deleteHabitConfirmationTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Habit?'**
  String get deleteHabitConfirmationTitle;

  /// No description provided for @deleteHabitConfirmationMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{title}\"?\n\nThis will be removed from previous days too.'**
  String deleteHabitConfirmationMessage(Object title);

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @habitDeleted.
  ///
  /// In en, this message translates to:
  /// **'{title} deleted'**
  String habitDeleted(Object title);

  /// No description provided for @updateAvailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Update Available'**
  String get updateAvailableTitle;

  /// No description provided for @updateAvailableMessage.
  ///
  /// In en, this message translates to:
  /// **'There is an update available.\n\nYou can download the latest version of Habit from this link.'**
  String get updateAvailableMessage;

  /// No description provided for @later.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get later;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @snack_toggle_limit.
  ///
  /// In en, this message translates to:
  /// **'Habits can only be toggled today or yesterday before 6 AM'**
  String get snack_toggle_limit;

  /// No description provided for @all_done.
  ///
  /// In en, this message translates to:
  /// **'All Done!'**
  String get all_done;

  /// No description provided for @habits_completed_message.
  ///
  /// In en, this message translates to:
  /// **'You completed all your habits for today. Keep up the great work! Your coins will be ready to collect tomorrow.'**
  String get habits_completed_message;

  /// No description provided for @level_up.
  ///
  /// In en, this message translates to:
  /// **'Level Up!'**
  String get level_up;

  /// No description provided for @level_up_message.
  ///
  /// In en, this message translates to:
  /// **'Your consistency is paying off. You\'re becoming better every day!'**
  String get level_up_message;

  /// No description provided for @level_value.
  ///
  /// In en, this message translates to:
  /// **'Level {level}'**
  String level_value(Object level);

  /// No description provided for @new_record.
  ///
  /// In en, this message translates to:
  /// **'New Record!'**
  String get new_record;

  /// No description provided for @new_record_message.
  ///
  /// In en, this message translates to:
  /// **'You\'ve broken your personal best streak. You\'re unstoppable!'**
  String get new_record_message;

  /// No description provided for @days_value.
  ///
  /// In en, this message translates to:
  /// **'{days} Days'**
  String days_value(Object days);

  /// No description provided for @game_over.
  ///
  /// In en, this message translates to:
  /// **'Game Over'**
  String get game_over;

  /// No description provided for @game_over_message.
  ///
  /// In en, this message translates to:
  /// **'Your HP reached zero. You\'ve lost all your levels and XP. But remember, every master was once a beginner. Start your journey again!'**
  String get game_over_message;

  /// No description provided for @hp_lost.
  ///
  /// In en, this message translates to:
  /// **'Health Depleted'**
  String get hp_lost;

  /// No description provided for @hp_loss_message.
  ///
  /// In en, this message translates to:
  /// **'Yesterday\'s missed habits hurt, but today is your comeback. Ready to recover?'**
  String get hp_loss_message;

  /// No description provided for @hp_loss_value.
  ///
  /// In en, this message translates to:
  /// **'-{hpLost} HP'**
  String hp_loss_value(int hpLost);

  /// No description provided for @weekly_activity.
  ///
  /// In en, this message translates to:
  /// **'Weekly Activity'**
  String get weekly_activity;

  /// No description provided for @completion_by_day.
  ///
  /// In en, this message translates to:
  /// **'Completion by Day'**
  String get completion_by_day;

  /// No description provided for @insights.
  ///
  /// In en, this message translates to:
  /// **'Insights'**
  String get insights;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
