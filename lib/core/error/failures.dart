import 'package:equatable/equatable.dart';

/// Base class for all failures in the application
abstract class Failure extends Equatable {
  const Failure([this.message]);

  final String? message;

  @override
  List<Object?> get props => [message];
}

// ==================== General Failures ====================
class ServerFailure extends Failure {
  const ServerFailure([super.message = 'Terjadi kesalahan server']);
}

class CacheFailure extends Failure {
  const CacheFailure([super.message = 'Terjadi kesalahan cache']);
}

class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'Tidak ada koneksi internet']);
}

// ==================== Auth Failures ====================
class AuthFailure extends Failure {
  const AuthFailure([super.message = 'Terjadi kesalahan autentikasi']);
}

class InvalidCredentialsFailure extends Failure {
  const InvalidCredentialsFailure([
    super.message = 'Email atau password salah',
  ]);
}

class EmailAlreadyInUseFailure extends Failure {
  const EmailAlreadyInUseFailure([super.message = 'Email sudah terdaftar']);
}

class WeakPasswordFailure extends Failure {
  const WeakPasswordFailure([super.message = 'Password terlalu lemah']);
}

class EmailNotVerifiedFailure extends Failure {
  const EmailNotVerifiedFailure([super.message = 'Email belum diverifikasi']);
}

// ==================== Profile Failures ====================
class ProfileNotFoundFailure extends Failure {
  const ProfileNotFoundFailure([super.message = 'Profil tidak ditemukan']);
}

class ProfileIncompleteFailure extends Failure {
  const ProfileIncompleteFailure([super.message = 'Profil belum lengkap']);
}

class ProfilePendingFailure extends Failure {
  const ProfilePendingFailure([
    super.message = 'Profil sedang menunggu persetujuan',
  ]);
}

class ProfileRejectedFailure extends Failure {
  const ProfileRejectedFailure([super.message = 'Profil ditolak oleh pelatih']);
}

// ==================== Validation Failures ====================
class ValidationFailure extends Failure {
  const ValidationFailure([super.message = 'Data tidak valid']);
}
