import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/check_auth_status.dart';
import '../../domain/usecases/get_current_user.dart';
import '../../domain/usecases/get_profile.dart';
import '../../domain/usecases/sign_in.dart';
import '../../domain/usecases/sign_out.dart';
import '../../domain/usecases/sign_up.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final SignIn signIn;
  final SignUp signUp;
  final SignOut signOut;
  final GetCurrentUser getCurrentUser;
  final GetProfile getProfile;
  final CheckAuthStatus checkAuthStatus;

  AuthBloc({
    required this.signIn,
    required this.signUp,
    required this.signOut,
    required this.getCurrentUser,
    required this.getProfile,
    required this.checkAuthStatus,
  }) : super(AuthInitial()) {
    on<CheckAuthStatusEvent>(_onCheckAuthStatus);
    on<SignInRequested>(_onSignInRequested);
    on<SignUpRequested>(_onSignUpRequested);
    on<SignOutRequested>(_onSignOutRequested);
    on<LoadProfileRequested>(_onLoadProfileRequested);
  }

  Future<void> _onCheckAuthStatus(
    CheckAuthStatusEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    // Check if user is authenticated
    final authResult = await checkAuthStatus(NoParams());

    await authResult.fold(
      (failure) async {
        emit(Unauthenticated());
      },
      (isAuthenticated) async {
        if (!isAuthenticated) {
          emit(Unauthenticated());
          return;
        }

        // Get current user
        final userResult = await getCurrentUser(NoParams());

        await userResult.fold(
          (failure) async {
            emit(Unauthenticated());
          },
          (user) async {
            if (user == null) {
              emit(Unauthenticated());
              return;
            }

            // Get user profile
            final profileResult = await getProfile(
              GetProfileParams(userId: user.id),
            );

            profileResult.fold(
              (failure) {
                emit(Authenticated(user: user));
              },
              (profile) {
                // Check profile status and completeness
                if (user.isCasis) {
                  if (profile.isPending) {
                    emit(ProfilePendingState(user: user, profile: profile));
                  } else if (profile.isRejected) {
                    emit(ProfileRejectedState(user: user, profile: profile));
                  } else if (!profile.isComplete) {
                    emit(ProfileIncompleteState(user: user, profile: profile));
                  } else if (profile.isApproved) {
                    emit(Authenticated(user: user, profile: profile));
                  } else {
                    emit(Authenticated(user: user, profile: profile));
                  }
                } else {
                  // Coach - always authenticated
                  emit(Authenticated(user: user, profile: profile));
                }
              },
            );
          },
        );
      },
    );
  }

  Future<void> _onSignInRequested(
    SignInRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    final result = await signIn(
      SignInParams(email: event.email, password: event.password),
    );

    await result.fold(
      (failure) async {
        emit(AuthError(failure.message ?? 'Login gagal'));
        emit(Unauthenticated());
      },
      (user) async {
        // Get user profile to check status
        final profileResult = await getProfile(
          GetProfileParams(userId: user.id),
        );

        profileResult.fold(
          (failure) {
            emit(Authenticated(user: user));
          },
          (profile) {
            // Check profile status and completeness
            if (user.isCasis) {
              if (profile.isPending) {
                emit(ProfilePendingState(user: user, profile: profile));
              } else if (profile.isRejected) {
                emit(ProfileRejectedState(user: user, profile: profile));
              } else if (!profile.isComplete) {
                emit(ProfileIncompleteState(user: user, profile: profile));
              } else if (profile.isApproved) {
                emit(Authenticated(user: user, profile: profile));
              } else {
                emit(Authenticated(user: user, profile: profile));
              }
            } else {
              // Coach - always authenticated
              emit(Authenticated(user: user, profile: profile));
            }
          },
        );
      },
    );
  }

  Future<void> _onSignUpRequested(
    SignUpRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    final result = await signUp(
      SignUpParams(email: event.email, password: event.password),
    );

    await result.fold(
      (failure) async {
        emit(AuthError(failure.message ?? 'Registrasi gagal'));
        emit(Unauthenticated());
      },
      (user) async {
        // Get profile (will be incomplete for new user)
        final profileResult = await getProfile(
          GetProfileParams(userId: user.id),
        );

        profileResult.fold(
          (failure) {
            emit(Authenticated(user: user));
          },
          (profile) {
            emit(ProfileIncompleteState(user: user, profile: profile));
          },
        );
      },
    );
  }

  Future<void> _onSignOutRequested(
    SignOutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    final result = await signOut(NoParams());

    result.fold(
      (failure) {
        emit(AuthError(failure.message ?? 'Logout gagal'));
      },
      (_) {
        emit(Unauthenticated());
      },
    );
  }

  Future<void> _onLoadProfileRequested(
    LoadProfileRequested event,
    Emitter<AuthState> emit,
  ) async {
    if (state is! Authenticated) return;

    final currentState = state as Authenticated;
    emit(AuthLoading());

    final result = await getProfile(GetProfileParams(userId: event.userId));

    result.fold(
      (failure) {
        emit(
          Authenticated(user: currentState.user, profile: currentState.profile),
        );
      },
      (profile) {
        emit(Authenticated(user: currentState.user, profile: profile));
      },
    );
  }
}
