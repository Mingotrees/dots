import 'dart:async';
import 'package:dots/src/features/features.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;


class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository _repository;
  StreamSubscription<UserEntity?>? _sub;

  AuthBloc(this._repository) : super(const AuthInitial()) {
    on<AuthStarted>(_onStarted);
    on<AuthUserChanged>(_onUserChanged);
    on<AuthSignInRequested>(_onSignInRequested);
    on<AuthSignUpRequested>(_onSignUpRequested);
    on<AuthSignOutRequested>(_onSignOutRequested);
    on<AuthGoogleSignInRequested>(_onGoogleSignInRequested);
    on<AuthFacebookSignInRequested>(_onFacebookSignInRequested);
  }

  void _onStarted(AuthStarted event, Emitter<AuthState> emit) {
    emit(const AuthLoading());
    _sub?.cancel();
    _sub = _repository.authStateChanges().listen((user) {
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
      await _repository.signInWithEmailAndPassword(
        email: event.email,
        password: event.password,
      );
    } on LoginException catch (e) {
      emit(AuthError(e.toString()));
      emit(const AuthUnauthenticated());
    } catch (e){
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
      await _repository.signUpWithEmailAndPassword(
        email: event.email,
        password: event.password,
        username: event.username
      );
    } on SignupException catch (e) {
      emit(AuthError(e.toString()));
      emit(const AuthUnauthenticated());
    } catch(e){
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
      await _repository.signInWithGoogle();      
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
      await _repository.signInWithFacebook();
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

  Future<void> _onSignOutRequested(
    AuthSignOutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    try{
      await _repository.signOut();
    } on SignOutException catch (e){
      emit(AuthError(e.message));
    } catch(e) {
      emit(const AuthError('Failed to sign out. Please try again.'));
    }
  }

  @override
  Future<void> close() {
    _sub?.cancel();
    return super.close();
  }

 
}
