import '../../auth_strings.dart';

final _usernamePattern = RegExp(r'^\d{4,}-[A-Za-z0-9]{3,}$');

String? validateUsername(String? value) {
  final username = value?.trim() ?? '';
  if (username.isEmpty) return AuthStrings.usernameRequired;
  if (!_usernamePattern.hasMatch(username)) return AuthStrings.usernameInvalid;
  return null;
}

/// Program codes can contain letters (e.g. `3D01`) and SIRA expects them in
/// upper case.
String normalizeUsername(String value) => value.trim().toUpperCase();
