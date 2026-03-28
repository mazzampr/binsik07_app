import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

/// Event to check if user is already authenticated
class CheckAuthStatusEvent extends AuthEvent {}

/// Event to sign in
class SignInRequested extends AuthEvent {
  final String email;
  final String password;

  const SignInRequested({required this.email, required this.password});

  @override
  List<Object?> get props => [email, password];
}

/// Event to sign up
class SignUpRequested extends AuthEvent {
  final String email;
  final String password;

  const SignUpRequested({required this.email, required this.password});

  @override
  List<Object?> get props => [email, password];
}

/// Event to sign out
class SignOutRequested extends AuthEvent {}

/// Event to load user profile
class LoadProfileRequested extends AuthEvent {
  final String userId;

  const LoadProfileRequested({required this.userId});

  @override
  List<Object?> get props => [userId];
}
