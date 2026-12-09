/// One fuel refill entered by the user.
class Refill {
  final DateTime date;
  final double liters;
  final int price;
  final String station;

  const Refill({
    required this.date,
    required this.liters,
    required this.price,
    required this.station,
  });

  Refill copyWith({
    DateTime? date,
    double? liters,
    int? price,
    String? station,
  }) {
    return Refill(
      date: date ?? this.date,
      liters: liters ?? this.liters,
      price: price ?? this.price,
      station: station ?? this.station,
    );
  }

  /// Builds a Refill from a map saved in local storage.
  factory Refill.fromJson(Map<String, dynamic> json) {
    return switch (json) {
      {
        'date': String date,
        'liters': num liters,
        'price': num price,
        'station': String station,
      } =>
        Refill(
          date: DateTime.parse(date),
          liters: liters.toDouble(),
          price: price.toInt(),
          station: station,
        ),
      _ => throw const FormatException('Invalid refill data'),
    };
  }

  /// Turns this Refill into a map that can be saved in local storage.
  Map<String, dynamic> toJson() {
    return {
      'date': date.toIso8601String(),
      'liters': liters,
      'price': price,
      'station': station,
    };
  }
}

/// The user's settings shown on the Profile screen.
class UserSettings {
  final String name;
  final String email;
  final String vehicle;
  final int refillPeriodDays;
  final int reminderDays;
  final String unit;

  const UserSettings({
    required this.name,
    required this.email,
    required this.vehicle,
    required this.refillPeriodDays,
    required this.reminderDays,
    required this.unit,
  });

  UserSettings copyWith({
    String? vehicle,
    int? refillPeriodDays,
    int? reminderDays,
    String? unit,
  }) {
    return UserSettings(
      name: name,
      email: email,
      vehicle: vehicle ?? this.vehicle,
      refillPeriodDays: refillPeriodDays ?? this.refillPeriodDays,
      reminderDays: reminderDays ?? this.reminderDays,
      unit: unit ?? this.unit,
    );
  }

  /// Builds UserSettings from a map saved in local storage.
  factory UserSettings.fromJson(Map<String, dynamic> json) {
    return switch (json) {
      {
        'name': String name,
        'email': String email,
        'vehicle': String vehicle,
        'refillPeriodDays': int refillPeriodDays,
        'reminderDays': int reminderDays,
        'unit': String unit,
      } =>
        UserSettings(
          name: name,
          email: email,
          vehicle: vehicle,
          refillPeriodDays: refillPeriodDays,
          reminderDays: reminderDays,
          unit: unit,
        ),
      _ => throw const FormatException('Invalid settings data'),
    };
  }

  /// Turns these settings into a map that can be saved in local storage.
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'vehicle': vehicle,
      'refillPeriodDays': refillPeriodDays,
      'reminderDays': reminderDays,
      'unit': unit,
    };
  }

  /// Short unit label, for example "L" or "gal".
  String get unitShort => unit == 'Liter (L)' ? 'L' : 'gal';
}
