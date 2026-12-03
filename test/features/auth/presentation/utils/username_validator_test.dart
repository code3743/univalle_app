import 'package:flutter_test/flutter_test.dart';
import 'package:univalle_app/features/auth/auth_strings.dart';
import 'package:univalle_app/features/auth/presentation/utils/username_validator.dart';

void main() {
  test('requires a value', () {
    expect(validateUsername(null), AuthStrings.usernameRequired);
    expect(validateUsername('  '), AuthStrings.usernameRequired);
  });

  test('accepts code-program with a 3+ char alphanumeric program', () {
    expect(validateUsername('2012345-3744'), isNull);
    expect(validateUsername(' 1234-123 '), isNull);
    expect(validateUsername('2012345-3D01'), isNull);
    expect(validateUsername('1234-3d01'), isNull);
  });

  test('normalizeUsername trims and upper-cases', () {
    expect(normalizeUsername(' 1234-3d01 '), '1234-3D01');
  });

  test('rejects malformed usernames', () {
    for (final value in [
      'jdoe',
      '123-45',
      '1234-5',
      '1234',
      '1234-ab',
      '1234-12',
      '1234-3D_1',
      '1234--12',
    ]) {
      expect(
        validateUsername(value),
        AuthStrings.usernameInvalid,
        reason: value,
      );
    }
  });
}
