import '../../domain/entities/profile.dart';

class ProfileModel extends Profile {
  const ProfileModel({
    required super.id,
    super.noPeserta,
    super.fullName,
    super.gender,
    super.birthDate,
    super.heightCm,
    super.weightKg,
    super.photoUrl,
    required super.status,
    super.rejectReason,
    super.targetStdId,
    required super.role,
    required super.createdAt,
    required super.updatedAt,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: json['id'] as String,
      noPeserta: json['no_peserta'] as int?,
      fullName: json['full_name'] as String?,
      gender: json['gender'] as String?,
      birthDate: json['birth_date'] != null
          ? DateTime.parse(json['birth_date'] as String)
          : null,
      heightCm: json['height_cm'] != null
          ? (json['height_cm'] as num).toDouble()
          : null,
      weightKg: json['weight_kg'] != null
          ? (json['weight_kg'] as num).toDouble()
          : null,
      photoUrl: json['photo_url'] as String?,
      status: _parseStatus(json['status'] as String?),
      rejectReason: json['reject_reason'] as String?,
      targetStdId: json['target_std_id'] as String?,
      role: json['role'] as String? ?? 'casis',
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  static ProfileStatus _parseStatus(String? status) {
    switch (status) {
      case 'approved':
        return ProfileStatus.approved;
      case 'rejected':
        return ProfileStatus.rejected;
      case 'inactive':
        return ProfileStatus.inactive;
      default:
        return ProfileStatus.pending;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'no_peserta': noPeserta,
      'full_name': fullName,
      'gender': gender,
      'birth_date': birthDate?.toIso8601String(),
      'height_cm': heightCm,
      'weight_kg': weightKg,
      'photo_url': photoUrl,
      'status': status.name,
      'reject_reason': rejectReason,
      'target_std_id': targetStdId,
      'role': role,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  Profile toEntity() {
    return Profile(
      id: id,
      noPeserta: noPeserta,
      fullName: fullName,
      gender: gender,
      birthDate: birthDate,
      heightCm: heightCm,
      weightKg: weightKg,
      photoUrl: photoUrl,
      status: status,
      rejectReason: rejectReason,
      targetStdId: targetStdId,
      role: role,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
