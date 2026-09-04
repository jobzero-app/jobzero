class SriLankanNicData {
  final int birthYear;
  final int dayOfYear;
  final String gender;
  final String format;
  final DateTime birthDate;

  const SriLankanNicData({
    required this.birthYear,
    required this.dayOfYear,
    required this.gender,
    required this.format,
    required this.birthDate,
  });
}

class SriLankanNicValidator {
  static final RegExp oldNicRegex = RegExp(r'^[0-9]{9}[vVxX]$');
  static final RegExp newNicRegex = RegExp(r'^[0-9]{12}$');

  static SriLankanNicData? validate(String value, {String? expectedGender}) {
    final nic = value.trim();
    final isOldFormat = oldNicRegex.hasMatch(nic);
    final isNewFormat = newNicRegex.hasMatch(nic);
    if (!isOldFormat && !isNewFormat) return null;

    final birthYear = isOldFormat
        ? _oldBirthYear(nic.substring(0, 2))
        : int.parse(nic.substring(0, 4));
    final encodedDay = int.parse(
      isOldFormat ? nic.substring(2, 5) : nic.substring(4, 7),
    );

    final gender = encodedDay >= 501 ? 'Female' : 'Male';
    final dayOfYear = gender == 'Female' ? encodedDay - 500 : encodedDay;
    if (dayOfYear < 1 || dayOfYear > 366) return null;
    if (expectedGender != null &&
        expectedGender != 'Other' &&
        expectedGender != gender) {
      return null;
    }

    final maxDay = _isLeapYear(birthYear) ? 366 : 365;
    if (dayOfYear > maxDay) return null;

    return SriLankanNicData(
      birthYear: birthYear,
      dayOfYear: dayOfYear,
      gender: gender,
      format: isOldFormat ? 'Old' : 'New',
      birthDate: _dateFromDayOfYear(birthYear, dayOfYear),
    );
  }

  static int _oldBirthYear(String year) {
    final twoDigitYear = int.parse(year);
    return twoDigitYear <= 15 ? 2000 + twoDigitYear : 1900 + twoDigitYear;
  }

  static bool _isLeapYear(int year) =>
      year % 4 == 0 && (year % 100 != 0 || year % 400 == 0);

  static DateTime _dateFromDayOfYear(int year, int dayOfYear) =>
      DateTime(year, 1, 1).add(Duration(days: dayOfYear - 1));
}
