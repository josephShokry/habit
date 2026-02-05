import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:hive_test/hive_test.dart';
import 'package:habit/data/models/user_info.dart';
import 'package:habit/data/riverdrop/providers/user_info_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  
  late Box<UserInfo> testBox;
  late UserInfoNotifier notifier;

  setUpAll(() async {
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(UserInfoAdapter());
    }
  });

  setUp(() async {
    await setUpTestHive();
    
    testBox = await Hive.openBox<UserInfo>('test_user_info_box');
    
    notifier = UserInfoNotifier(testBox);
  });

  tearDown(() async {
    await testBox.clear();
    await testBox.close();
    await tearDownTestHive();
  });

  group('HP punishment', () {
    test('punishment decreases HP', () {
      int numberOfMissedHabits = 3;
      int expectedDecrease = numberOfMissedHabits * UserInfoNotifier.missedHabitHpPunishmentValue;
      notifier.punishForMissedHabits(numberOfMissedHabits);
      expect(notifier.state.hp, notifier.state.maxHp - expectedDecrease);
    });
  });
}