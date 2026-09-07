import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';

/// States for [AuthCubit].
sealed class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

/// Before auth status is checked.
class AuthInitial extends AuthState {
  const AuthInitial();
}

/// Google Sign-In in progress.
class AuthLoading extends AuthState {
  const AuthLoading();
}

/// User is signed in.
class Authenticated extends AuthState {
  const Authenticated(this.user);

  final User user;

  @override
  List<Object?> get props => [user.uid];
}

/// User is not signed in.
class Unauthenticated extends AuthState {
  const Unauthenticated();
}

/// Sign-in failed.
class AuthError extends AuthState {
  const AuthError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
