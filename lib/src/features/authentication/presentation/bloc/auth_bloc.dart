import 'dart:async';
import 'package:dots/src/features/features.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/user.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final WatchAuthState _watchAuthState;
  final SignInWithEmailAndPassword _signInWithEmailAndPassword;
  final SignUpWithEmailAndPassword _signUpWithEmailAndPassword;
  final SignInWithGoogle _signInWithGoogle;
  final SignInWithFacebook _signInWithFacebook;
  final SendPasswordResetEmail _sendPasswordResetEmail;
  final SignOut _signOut;
  StreamSubscription<UserEntity?>? _sub;

  AuthBloc({
    required WatchAuthState watchAuthState,
    required SignInWithEmailAndPassword signInWithEmailAndPassword,
    required SignUpWithEmailAndPassword signUpWithEmailAndPassword,
    required SignInWithGoogle signInWithGoogle,
    required SignInWithFacebook signInWithFacebook,
    required SendPasswordResetEmail sendPasswordResetEmail,
    required SignOut signOut,
  }) : _watchAuthState = watchAuthState,
       _signInWithEmailAndPassword = signInWithEmailAndPassword,
       _signUpWithEmailAndPassword = signUpWithEmailAndPassword,
       _signInWithGoogle = signInWithGoogle,
       _signInWithFacebook = signInWithFacebook,
       _sendPasswordResetEmail = sendPasswordResetEmail,
       _signOut = signOut,
       super(const AuthInitial()) {
    on<AuthStarted>(_onStarted);
    on<AuthUserChanged>(_onUserChanged);
    on<AuthSignInRequested>(_onSignInRequested);
    on<AuthSignUpRequested>(_onSignUpRequested);
    on<AuthSignOutRequested>(_onSignOutRequested);
    on<AuthGoogleSignInRequested>(_onGoogleSignInRequested);
    on<AuthFacebookSignInRequested>(_onFacebookSignInRequested);
    on<AuthPasswordResetRequested>(_onPasswordResetRequested);
  }

  void _onStarted(AuthStarted event, Emitter<AuthState> emit) {
    emit(const AuthLoading());
    _sub?.cancel();
    _sub = _watchAuthState().listen((user) {
      add(AuthUserChanged(user));
    });
  }

  void _onUserChanged(AuthUserChanged event, Emitter<AuthState> emit) {
    final user = event.user;
    if (user == null) {
      emit(const AuthUnauthenticated());
    } else {
      emit(AuthAuthenticated(user));
    }
  }

  Future<void> _onSignInRequested(
    AuthSignInRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    try {
      await _signInWithEmailAndPassword(
        email: event.email,
        password: event.password,
      );
    } on LoginException catch (e) {
      emit(AuthError(e.message));
      emit(const AuthUnauthenticated());
    } catch (e) {
      emit(AuthError('An unexpected error occured'));
      emit(const AuthUnauthenticated());
    }
  }

  Future<void> _onSignUpRequested(
    AuthSignUpRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    try {
      await _signUpWithEmailAndPassword(
        email: event.email,
        password: event.password,
        username: event.username,
      );
    } on SignupException catch (e) {
      emit(AuthError(e.message));
      emit(const AuthUnauthenticated());
    } catch (e) {
      emit(AuthError('An unexpected error occured'));
      emit(const AuthUnauthenticated());
    }
  }

  Future<void> _onGoogleSignInRequested(
    AuthGoogleSignInRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    try {
      await _signInWithGoogle();
    } on GoogleSignInException catch (e) {
      if (e.code != GoogleSignInExceptionCode.canceled) {
        emit(AuthError(e.toString()));
      }
      emit(const AuthUnauthenticated());
    } catch (e) {
      emit(AuthError('An unexpected error occurred'));
      emit(const AuthUnauthenticated());
    }
  }

  Future<void> _onFacebookSignInRequested(
    AuthFacebookSignInRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    try {
      await _signInWithFacebook();
    } on LoginException catch (e) {
      emit(AuthError(e.toString()));
      emit(const AuthUnauthenticated());
    } on fb.FirebaseAuthException catch (e) {
      emit(AuthError(e.message ?? 'Facebook sign-in failed'));
      emit(const AuthUnauthenticated());
    } catch (e, stack) {
      print('Facebook error type: ${e.runtimeType}');
      print('Facebook error: $e');
      print('Stack: $stack');
      emit(AuthError('An unexpected error occurred'));
      emit(const AuthUnauthenticated());
    }
  }

  Future<void> _onPasswordResetRequested(
    AuthPasswordResetRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      await _sendPasswordResetEmail(email: event.email);
      emit(const AuthPasswordResetEmailSent());
    } catch (e) {
      emit(AuthError('Failed to send password reset email. Please try again.'));
    }
  }

  Future<void> _onSignOutRequested(
    AuthSignOutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    try {
      await _signOut();
    } on SignOutException catch (e) {
      emit(AuthError(e.message));
    } catch (e) {
      emit(const AuthError('Failed to sign out. Please try again.'));
    }
  }

  @override
  Future<void> close() {
    _sub?.cancel();
    return super.close();
  }
}
