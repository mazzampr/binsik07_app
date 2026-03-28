import 'package:equatable/equatable.dart';

/// User entity - represents authenticated user with role
class User extends Equatable {
  final String id;
  final String email;
  final String role; // 'coach' or 'casis'

  const User({required this.id, required this.email, required this.role});

  bool get isCoach => role == 'coach';
  bool get isCasis => role == 'casis';

  @override
  List<Object?> get props => [id, email, role];
}
