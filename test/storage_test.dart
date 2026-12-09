import 'package:flutter_test/flutter_test.dart';
import 'package:fuel_track/models/refill.dart';
import 'package:fuel_track/services/storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  final refill = Refill(
    date: DateTime(2026, 12, 1),
    liters: 3.5,
    price: 35000,
    station: 'Pertamina',
  );

  const settings = UserSettings(
    name: 'Raka',
    email: 'raka@gmail.com',
    vehicle: 'Motorcycle',
    refillPeriodDays: 21,
    reminderDays: 2,
    unit: 'Liter (L)',
  );

  test('Refill survives toJson and fromJson', () {
    final copy = Refill.fromJson(refill.toJson());
    expect(copy.date, refill.date);
    expect(copy.liters, 3.5);
    expect(copy.price, 35000);
    expect(copy.station, 'Pertamina');
  });

  test('Refill.fromJson accepts whole-number liters', () {
    final json = refill.toJson()..['liters'] = 4;
    expect(Refill.fromJson(json).liters, 4.0);
  });

  test('Refill.fromJson rejects bad data', () {
    expect(() => Refill.fromJson({'date': 1}), throwsFormatException);
  });

  test('UserSettings survives toJson and fromJson', () {
    final copy = UserSettings.fromJson(settings.toJson());
    expect(copy.vehicle, 'Motorcycle');
    expect(copy.refillPeriodDays, 21);
    expect(copy.unitShort, 'L');
  });

  test('StorageService saves and loads refills and settings', () async {
    SharedPreferences.setMockInitialValues({});
    expect(await StorageService.loadRefills(), isNull);

    await StorageService.saveRefills([refill]);
    await StorageService.saveSettings(settings);

    final refills = await StorageService.loadRefills();
    expect(refills, hasLength(1));
    expect(refills!.first.station, 'Pertamina');
    expect((await StorageService.loadSettings())!.name, 'Raka');
  });

  test('StorageService returns null for corrupted data', () async {
    SharedPreferences.setMockInitialValues({'refills': 'not json'});
    expect(await StorageService.loadRefills(), isNull);
  });
}
