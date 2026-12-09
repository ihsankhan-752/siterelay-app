/// Password strength evaluation result for registration feedback.
class PasswordStrengthResult {
  final int score; // 0 to 4
  final String label;

  const PasswordStrengthResult({required this.score, required this.label});
}

/// Frontend-only form validators and password complexity helpers.
abstract final class Validators {
  static final RegExp _emailRegex = RegExp(
    r'^[\w\.-]+@([\w-]+\.)+[\w-]{2,}$',
  );

  static String? requiredField(String? value, {String fieldName = 'This field'}) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  static String? fullName(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Full name is required';
    }
    if (trimmed.length < 2) {
      return 'Enter at least 2 characters';
    }
    return null;
  }

  static String? email(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Work email is required';
    }
    if (!_emailRegex.hasMatch(trimmed)) {
      return 'Enter a valid work email address';
    }
    return null;
  }

  static String? password(String? value, {int minLength = 8}) {
    final raw = value ?? '';
    if (raw.isEmpty) {
      return 'Password is required';
    }
    if (raw.length < minLength) {
      return 'Password must be at least $minLength characters';
    }
    return null;
  }

  static String? confirmPassword(String? value, String originalPassword) {
    final raw = value ?? '';
    if (raw.isEmpty) {
      return 'Please confirm your password';
    }
    if (raw != originalPassword) {
      return 'Passwords do not match';
    }
    return null;
  }

  static PasswordStrengthResult evaluatePasswordStrength(String password) {
    if (password.isEmpty) {
      return const PasswordStrengthResult(score: 0, label: 'Empty');
    }

    var score = 0;
    if (password.length >= 8) score++;
    if (RegExp(r'[A-Z]').hasMatch(password) && RegExp(r'[a-z]').hasMatch(password)) {
      score++;
    }
    if (RegExp(r'\d').hasMatch(password)) score++;
    if (RegExp(r'[!@#\$%\^&\*\(\),.?":\{\}\|<>_\-]').hasMatch(password)) score++;

    switch (score) {
      case 0:
      case 1:
        return const PasswordStrengthResult(score: 1, label: 'Weak');
      case 2:
        return const PasswordStrengthResult(score: 2, label: 'Fair');
      case 3:
        return const PasswordStrengthResult(score: 3, label: 'Good');
      default:
        return const PasswordStrengthResult(score: 4, label: 'Strong');
    }
  }
}
