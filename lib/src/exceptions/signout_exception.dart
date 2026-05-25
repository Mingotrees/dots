class SignOutException implements Exception {
  final String message;
  
  @override
  String toString() => message;

  const SignOutException([
    this.message = 'An unknown exception occurred.',
  ]);

}