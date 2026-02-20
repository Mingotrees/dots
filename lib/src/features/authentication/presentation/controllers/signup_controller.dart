class SignupController {
  String? validatePasswords({
    required String password,
    required String confirmPassword,
  }) {
    if (password.isEmpty || confirmPassword.isEmpty) {
      return "Password fields cannot be empty";
    }

    if (password != confirmPassword) {
      return "Passwords do not match";
    }

    return null; // valid
  }
}
