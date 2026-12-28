import 'dart:convert';
import 'dart:math';
import 'package:crypto/crypto.dart';

/// One shared password policy (M9): minimum 8 characters, at least one
/// letter and one digit, and must not equal the username. Returns a
/// human-readable error, or null when the password satisfies the policy.
/// The policy is deliberately the stricter of the two minima the app
/// previously enforced in different places (6 for new users, 8 for
/// change-password); a 12-character minimum would be a bigger behaviour
/// change and is left as a decision for the maintainer.
class PasswordPolicy {
  static const int minLength = 8;

  static String? validate(String? password, {required String username}) {
    if (password == null || password.isEmpty) {
      return 'Password is required.';
    }
    if (password.length < minLength) {
      return 'Password must be at least 8 characters.';
    }
    if (!RegExp(r'[A-Za-z]').hasMatch(password)) {
      return 'Password must contain at least one letter.';
    }
    if (!RegExp(r'[0-9]').hasMatch(password)) {
      return 'Password must contain at least one digit.';
    }
    if (password.toLowerCase() == username.trim().toLowerCase()) {
      return 'Password cannot be the same as your username.';
    }
    return null;
  }
}

class PasswordUtils {
  /// Returns a SHA-256 hex hash of the given plain-text password.
  /// Kept for backward compatibility during migration.
  static String hash(String password) {
    final bytes = utf8.encode(password);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  /// Generates a cryptographically secure random salt (32 bytes, base64url encoded).
  static String generateSalt() {
    final random = Random.secure();
    final bytes = List<int>.generate(32, (_) => random.nextInt(256));
    return base64Url.encode(bytes);
  }

  /// Returns an HMAC-SHA256 hex hash of the password using the given salt.
  static String hashWithSalt(String password, String salt) {
    final key = utf8.encode(salt);
    final message = utf8.encode(password);
    final hmac = Hmac(sha256, key);
    return hmac.convert(message).toString();
  }

  /// Verifies a password against a stored hash.
  /// If [salt] is null, falls back to plain SHA-256 (legacy accounts).
  /// If [salt] is provided, uses HMAC-SHA256.
  static bool verify(String password, String storedHash, String? salt) {
    if (salt == null) {
      return hash(password) == storedHash;
    }
    return hashWithSalt(password, salt) == storedHash;
  }
}
