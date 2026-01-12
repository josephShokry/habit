import 'package:flutter_test/flutter_test.dart';
import 'package:habit/data/models/user_info.dart';

void main() {
  group('UserInfo.addXp()', () {
    test('Adding XP without leveling up', () {
      final user = UserInfo(level: 0, xp: 0);

      final updated = user.addXp(30);

      expect(updated.level, 0);
      expect(updated.xp, 30);
    });

    test('Exact level up boundary', () {
      final user = UserInfo(level: 0, xp: 0);

      final updated = user.addXp(50);

      expect(updated.level, 1);
      expect(updated.xp, 0);
    });

    test('Level up with remaining XP', () {
      final user = UserInfo(level: 0, xp: 0);

      final updated = user.addXp(75);

      expect(updated.level, 1);
      expect(updated.xp, 25);
    });

    test('Multiple level ups in one addXp call', () {
      final user = UserInfo(level: 0, xp: 0);

      final updated = user.addXp(200);

      expect(updated.level, 2);
      expect(updated.xp, 50);
    });

    test('Adding XP when already inside a level', () {
      final user = UserInfo(level: 1, xp: 20);

      final updated = user.addXp(40);

      expect(updated.level, 1);
      expect(updated.xp, 60);
    });

    test('Crossing level boundary from inside a level', () {
      final user = UserInfo(level: 0, xp: 20);

      final updated = user.addXp(50);

      expect(updated.level, 1);
      expect(updated.xp, 20);
    });

    test('Chained addXp calls behave correctly', () {
      final user = UserInfo();

      final updated = user
          .addXp(30)
          .addXp(30)
          .addXp(30);

      expect(updated.level, 1);
      expect(updated.xp, 40);
    });
  });

  group('UserInfo.xpRequiredForNextLevel', () {
    test('Level 0 requires 50 XP', () {
      final user = UserInfo(level: 0);
      expect(user.xpRequiredForNextLevel, 50);
    });

    test('Level 1 requires 100 XP', () {
      final user = UserInfo(level: 1);
      expect(user.xpRequiredForNextLevel, 100);
    });

    test('Level 2 requires 150 XP', () {
      final user = UserInfo(level: 2);
      expect(user.xpRequiredForNextLevel, 150);
    });

    test('Higher levels scale linearly', () {
      final user = UserInfo(level: 10);
      expect(user.xpRequiredForNextLevel, 550);
    });

    test('xpRequiredForNextLevel updates after addXp()', () {
      final user = UserInfo(level: 0);

      final updated = user.addXp(50); // level up

      expect(updated.level, 1);
      expect(updated.xpRequiredForNextLevel, 100);
    });

    test('xpRequiredForNextLevel unaffected by current XP', () {
      final user = UserInfo(level: 2, xp: 40);

      expect(user.xpRequiredForNextLevel, 150);
    });
  });
}