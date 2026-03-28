import 'package:equatable/equatable.dart';
import '../../domain/entities/profile.dart';
import '../../domain/entities/user.dart';

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

/// Initial state
class AuthInitial extends AuthState {}

/// Loading state
class AuthLoading extends AuthState {}

/// Authenticated state - user is logged in
class Authenticated extends AuthState {
  final User user;
  final Profile? profile;

  const Authenticated({required this.user, this.profile});

  bool get hasProfile => profile != null;
  bool get isProfileComplete => profile?.isComplete ?? false;
  bool get isProfileApproved => profile?.isApproved ?? false;
  bool get isProfilePending => profile?.isPending ?? false;
  bool get isProfileRejected => profile?.isRejected ?? false;

  @override
  List<Object?> get props => [user, profile];
}

/// Unauthenticated state - user needs to log in
class Unauthenticated extends AuthState {}

/// Error state
class AuthError extends AuthState {
  final String message;

  const AuthError(this.message);

  @override
  List<Object?> get props => [message];
}

/// Profile pending state - for casis waiting approval
class ProfilePendingState extends AuthState {
  final User user;
  final Profile profile;

  const ProfilePendingState({required this.user, required this.profile});

  @override
  List<Object?> get props => [user, profile];
}

/// Profile rejected state
class ProfileRejectedState extends AuthState {
  final User user;
  final Profile profile;

  const ProfileRejectedState({required this.user, required this.profile});

  @override
  List<Object?> get props => [user, profile];
}

/// Profile incomplete state - user needs to complete profile
class ProfileIncompleteState extends AuthState {
  final User user;
  final Profile profile;

  const ProfileIncompleteState({required this.user, required this.profile});

  @override
  List<Object?> get props => [user, profile];
}
