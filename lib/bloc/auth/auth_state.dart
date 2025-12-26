part of 'auth_bloc.dart';

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object> get props => [];
}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class Authenticated extends AuthState {
  final String userId;
  final String email;
  final String? displayName;
  final String? photoUrl;

  const Authenticated({
    required this.userId,
    required this.email,
    this.displayName,
    this.photoUrl,
  });

  @override
  List<Object> get props => [userId, email, displayName ?? '', photoUrl ?? ''];
}

class Unauthenticated extends AuthState {}

class AuthError extends AuthState {
  final String message;

  const AuthError(this.message);

  @override
  List<Object> get props => [message];
}
