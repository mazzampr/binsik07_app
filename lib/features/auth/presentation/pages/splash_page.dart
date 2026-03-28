import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_state.dart';
import 'login_page.dart';
import '../../../coach/presentation/pages/coach_home_screen.dart';
import '../../../casis/presentation/pages/casis_dashboard.dart';
import 'pending_status_page.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is Unauthenticated) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const LoginPage()),
          );
        } else if (state is Authenticated) {
          // Role-based navigation
          if (state.user.isCoach) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const CoachHomeScreen()),
            );
          } else if (state.user.isCasis && state.isProfileApproved) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const CasisDashboard()),
            );
          }
        } else if (state is ProfilePendingState) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => PendingStatusPage(profile: state.profile),
            ),
          );
        } else if (state is ProfileIncompleteState) {
          // TODO: Navigate to ProfileFormPage
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const LoginPage()),
          );
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.primary,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.fitness_center, size: 100, color: Colors.white),
              const SizedBox(height: AppSpacing.lg),
              Text(
                'Binsik-Digital',
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                'Persiapan TNI/Polri/Kedinasan',
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge?.copyWith(color: Colors.white70),
              ),
              const SizedBox(height: AppSpacing.xxl),
              const CircularProgressIndicator(color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }
}
