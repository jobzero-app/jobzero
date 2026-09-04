import 'package:flutter_test/flutter_test.dart';
import 'package:jobzero/utils/sri_lankan_nic_validator.dart';

void main() {
  group('SriLankanNicValidator', () {
    test('accepts old male NIC and extracts metadata', () {
      final result = SriLankanNicValidator.validate(
        '850010159V',
        expectedGender: 'Male',
      );

      expect(result?.birthYear, 1985);
      expect(result?.dayOfYear, 1);
      expect(result?.gender, 'Male');
      expect(result?.format, 'Old');
    });

    test('accepts old female NIC with lowercase suffix', () {
      final result = SriLankanNicValidator.validate(
        '005010159x',
        expectedGender: 'Female',
      );

      expect(result?.birthYear, 2000);
      expect(result?.dayOfYear, 1);
      expect(result?.gender, 'Female');
    });

    test('accepts new female NIC', () {
      final result = SriLankanNicValidator.validate(
        '200250112345',
        expectedGender: 'Female',
      );

      expect(result?.birthYear, 2002);
      expect(result?.dayOfYear, 1);
      expect(result?.format, 'New');
    });

    test('accepts day 366 only in a leap year', () {
      expect(
        SriLankanNicValidator.validate('200036612345', expectedGender: 'Male'),
        isNotNull,
      );
      expect(
        SriLankanNicValidator.validate('200136612345', expectedGender: 'Male'),
        isNull,
      );
    });

    test('rejects invalid day ranges and malformed formats', () {
      expect(SriLankanNicValidator.validate('850000159V'), isNull);
      expect(SriLankanNicValidator.validate('853670159V'), isNull);
      expect(SriLankanNicValidator.validate('855000159V'), isNull);
      expect(SriLankanNicValidator.validate('858670159V'), isNull);
      expect(SriLankanNicValidator.validate('1234567890'), isNull);
    });

    test('rejects a NIC whose encoded gender does not match', () {
      expect(
        SriLankanNicValidator.validate('850010159V', expectedGender: 'Female'),
        isNull,
      );
      expect(
        SriLankanNicValidator.validate('855010159V', expectedGender: 'Male'),
        isNull,
      );
    });
  });
}
