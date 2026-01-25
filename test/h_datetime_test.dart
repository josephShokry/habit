import 'package:flutter_test/flutter_test.dart';
import 'package:habit/core/utils/date_utils.dart';

void main() {
  test('Test count of checkPoints before 6 Am (the threshold)', () {
    DateTime dateAt5Am = DateTime(2025, 1, 10, 5);
    DateTime before2Days = DateTime(2025, 1, 8, 5);
    int numberOfCheckPoints = before2Days.countOfCheckPoints(dateAt5Am, checkpointHour: 6);
    expect(numberOfCheckPoints, 2);
  });

  test('Test count of checkPoints at 6 Am (the threshold)', () {
    DateTime dateAt5Am = DateTime(2025, 1, 10, 6);
    DateTime before2Days = DateTime(2025, 1, 8, 5);
    int numberOfCheckPoints = before2Days.countOfCheckPoints(dateAt5Am, checkpointHour: 6);
    expect(numberOfCheckPoints, 3);
  });

  test('Test count of checkPoints for after 6 Am (the threshold)', () {
    DateTime dateAt5Am = DateTime(2025, 1, 10, 7);
    DateTime before2Days = DateTime(2025, 1, 8, 5);
    int numberOfCheckPoints = before2Days.countOfCheckPoints(dateAt5Am, checkpointHour: 6);
    expect(numberOfCheckPoints, 3);
  });
}