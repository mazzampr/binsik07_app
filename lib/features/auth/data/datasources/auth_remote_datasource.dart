import 'package:supabase_flutter/supabase_flutter.dart' hide AuthException;
import '../../../../core/error/exceptions.dart';
import '../../../../core/constants/supabase_tables.dart';
import '../models/user_model.dart';
import '../models/profile_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> signIn({required String email, required String password});
  Future<UserModel> signUp({required String email, required String password});
  Future<void> signOut();
  Future<UserModel?> getCurrentUser();
  Future<ProfileModel> getProfile(String userId);
  Future<bool> checkAuthStatus();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final SupabaseClient supabaseClient;

  AuthRemoteDataSourceImpl({required this.supabaseClient});

  @override
  Future<UserModel> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final response = await supabaseClient.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (response.user == null) {
        throw const AuthException('Login gagal');
      }

      // Get user role from profiles table
      final profileData = await supabaseClient
          .from(SupabaseTables.profiles)
          .select('role')
          .eq('id', response.user!.id)
          .single();

      return UserModel(
        id: response.user!.id,
        email: response.user!.email!,
        role: profileData['role'] as String? ?? 'casis',
      );
    } on AuthException catch (e) {
      throw AuthException(e.message);
    } catch (e) {
      throw ServerException('Gagal login: ${e.toString()}');
    }
  }

  @override
  Future<UserModel> signUp({
    required String email,
    required String password,
  }) async {
    try {
      final response = await supabaseClient.auth.signUp(
        email: email,
        password: password,
      );

      if (response.user == null) {
        throw const AuthException('Registrasi gagal');
      }

      // Create profile record (trigger will handle it, but we check)
      // Role defaults to 'casis' from database
      final profileData = await supabaseClient
          .from(SupabaseTables.profiles)
          .select('role')
          .eq('id', response.user!.id)
          .maybeSingle();

      return UserModel(
        id: response.user!.id,
        email: response.user!.email!,
        role: profileData?['role'] as String? ?? 'casis',
      );
    } on AuthException catch (e) {
      throw AuthException(e.message);
    } catch (e) {
      throw ServerException('Gagal registrasi: ${e.toString()}');
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await supabaseClient.auth.signOut();
    } catch (e) {
      throw ServerException('Gagal logout: ${e.toString()}');
    }
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    try {
      final session = supabaseClient.auth.currentSession;

      if (session == null || session.user == null) {
        return null;
      }

      // Get user role from profiles table
      final profileData = await supabaseClient
          .from(SupabaseTables.profiles)
          .select('role')
          .eq('id', session.user.id)
          .single();

      return UserModel(
        id: session.user.id,
        email: session.user.email!,
        role: profileData['role'] as String? ?? 'casis',
      );
    } catch (e) {
      return null;
    }
  }

  @override
  Future<ProfileModel> getProfile(String userId) async {
    try {
      final response = await supabaseClient
          .from(SupabaseTables.profiles)
          .select()
          .eq('id', userId)
          .single();

      return ProfileModel.fromJson(response);
    } catch (e) {
      throw ServerException('Gagal mengambil profil: ${e.toString()}');
    }
  }

  @override
  Future<bool> checkAuthStatus() async {
    try {
      final session = supabaseClient.auth.currentSession;
      return session != null && session.user != null;
    } catch (e) {
      return false;
    }
  }
}
