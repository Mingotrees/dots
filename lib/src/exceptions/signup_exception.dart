class SignupException implements Exception{
  final String message;

  const SignupException([
    this.message = 'An unknown exception occured.',
  ]);

  @override
  String toString() => message;

  factory SignupException.fromCode(String code){
    switch (code) {
      case 'invalid-email':
        return const SignupException(
          'Email is not valid or badly formatted.',
        );
      case 'user-disabled':
        return const SignupException(
          'This user has been disabled. Please contact support for help.',
        );
      case 'email-already-in-use':
        return const SignupException(
          'An account already exists for that email.',
        );
      case 'operation-not-allowed':
        return const SignupException(
          'Operation is not allowed. Please contact support.',
        );
      case 'weak-password':
        return const SignupException(
          'Please enter a stronger password.',
        );
      default:
        return const SignupException();
    }
  }
}