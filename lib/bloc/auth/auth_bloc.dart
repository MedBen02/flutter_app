import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_flutter_app/services/auth_service.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthService _authService;

  AuthBloc(this._authService) : super(AuthInitial()) {
    on<AuthCheckRequested>(_onAuthCheckRequested);
    on<LoginRequested>(_onLoginRequested);
    on<RegisterRequested>(_onRegisterRequested);
    on<LogoutRequested>(_onLogoutRequested);
    on<UpdateProfileRequested>(_onUpdateProfileRequested);

    // Check initial auth state
    add(AuthCheckRequested());

    // Listen to auth state changes
    _authService.authStateChanges.listen((user) {
      if (user != null) {
        add(AuthCheckRequested());
      } else {
        add(AuthCheckRequested()); // Will emit Unauthenticated
      }
    });
  }

  Future<void> _onAuthCheckRequested(
    AuthCheckRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      // Wait a bit for Firebase to be ready (especially on web)
      await Future.delayed(const Duration(milliseconds: 500));
      
      final user = _authService.currentUser;
      if (user != null) {
        debugPrint('User authenticated: ${user.uid}');
        emit(Authenticated(
          userId: user.uid,
          email: user.email ?? '',
          displayName: user.displayName,
          photoUrl: user.photoURL,
        ));
      } else {
        debugPrint('No user found, emitting Unauthenticated');
        emit(Unauthenticated());
      }
    } catch (e) {
      debugPrint('Auth check error: $e');
      emit(AuthError('Failed to check auth: ${e.toString()}'));
    }
  }

  Future<void> _onLoginRequested(
    LoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      final user = await _authService.signInWithEmailAndPassword(
        email: event.email,
        password: event.password,
      );
      if (user != null) {
        emit(Authenticated(
          userId: user.uid,
          email: user.email ?? '',
          displayName: user.displayName,
          photoUrl: user.photoURL,
        ));
      } else {
        emit(Unauthenticated());
      }
    } on FirebaseAuthException catch (e) {
      emit(AuthError(_getErrorMessage(e.code)));
    } catch (e) {
      emit(AuthError('Login failed: ${e.toString()}'));
    }
  }

  Future<void> _onRegisterRequested(
    RegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      final user = await _authService.signUpWithEmailAndPassword(
        email: event.email,
        password: event.password,
        displayName: event.displayName,
      );
      if (user != null) {
        emit(Authenticated(
          userId: user.uid,
          email: user.email ?? '',
          displayName: user.displayName,
          photoUrl: user.photoURL,
        ));
      } else {
        emit(Unauthenticated());
      }
    } on FirebaseAuthException catch (e) {
      emit(AuthError(_getErrorMessage(e.code)));
    } catch (e) {
      emit(AuthError('Registration failed: ${e.toString()}'));
    }
  }

  Future<void> _onLogoutRequested(
    LogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      await _authService.signOut();
      emit(Unauthenticated());
    } catch (e) {
      emit(AuthError('Logout failed: ${e.toString()}'));
    }
  }

  Future<void> _onUpdateProfileRequested(
    UpdateProfileRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      debugPrint('Updating profile with displayName: ${event.displayName}');
      final user = await _authService.updateProfile(
        displayName: event.displayName,
        photoUrl: event.photoUrl,
      );
      if (user != null) {
        // Reload user to get latest data
        await user.reload();
        final updatedUser = _authService.currentUser;
        if (updatedUser != null) {
          // Always use the event value directly as it's the most up-to-date
          // Firebase might not update user.displayName immediately after reload
          final displayName = event.displayName.isNotEmpty 
              ? event.displayName 
              : (updatedUser.displayName ?? '');
          debugPrint('Profile updated successfully. New displayName: $displayName');
          debugPrint('Updated user displayName from Firebase: ${updatedUser.displayName}');
          emit(Authenticated(
            userId: updatedUser.uid,
            email: updatedUser.email ?? '',
            displayName: displayName,
            photoUrl: updatedUser.photoURL ?? event.photoUrl,
          ));
        } else {
          emit(AuthError('Failed to reload user after update'));
        }
      } else {
        emit(AuthError('Failed to update profile: user is null'));
      }
    } catch (e) {
      debugPrint('Update profile error: $e');
      emit(AuthError('Update profile failed: ${e.toString()}'));
    }
  }

  String _getErrorMessage(String code) {
    switch (code) {
      case 'user-not-found':
        return 'No user found with this email.';
      case 'wrong-password':
        return 'Wrong password provided.';
      case 'email-already-in-use':
        return 'Email already in use.';
      case 'weak-password':
        return 'Password is too weak.';
      case 'invalid-email':
        return 'Invalid email address.';
      case 'user-disabled':
        return 'User account has been disabled.';
      case 'too-many-requests':
        return 'Too many requests. Please try again later.';
      default:
        return 'An error occurred: $code';
    }
  }
}
