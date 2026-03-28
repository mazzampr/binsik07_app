import 'package:equatable/equatable.dart';

/// Profile status enum
enum ProfileStatus { pending, approved, rejected, inactive }

/// Profile entity - represents user profile data
class Profile extends Equatable {
  final String id;
  final int? noPeserta;
  final String? fullName;
  final String? gender;
  final DateTime? birthDate;
  final double? heightCm;
  final double? weightKg;
  final String? photoUrl;
  final ProfileStatus status;
  final String? rejectReason;
  final String? targetStdId;
  final String role;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Profile({
    required this.id,
    this.noPeserta,
    this.fullName,
    this.gender,
    this.birthDate,
    this.heightCm,
    this.weightKg,
    this.photoUrl,
    required this.status,
    this.rejectReason,
    this.targetStdId,
    required this.role,
    required this.createdAt,
    required this.updatedAt,
  });

  bool get isComplete =>
      fullName != null &&
      gender != null &&
      birthDate != null &&
      heightCm != null &&
      weightKg != null;

  bool get isApproved => status == ProfileStatus.approved;
  bool get isPending => status == ProfileStatus.pending;
  bool get isRejected => status == ProfileStatus.rejected;

  @override
  List<Object?> get props => [
    id,
    noPeserta,
    fullName,
    gender,
    birthDate,
    heightCm,
    weightKg,
    photoUrl,
    status,
    rejectReason,
    targetStdId,
    role,
    createdAt,
    updatedAt,
  ];
}
