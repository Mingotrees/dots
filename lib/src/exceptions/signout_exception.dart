class SignOutException implements Exception {
  final String message;

  const SignOutException([
    this.message = 'An unknown exception occurred.',
  ]);

}