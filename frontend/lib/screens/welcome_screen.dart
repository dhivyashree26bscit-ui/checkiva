import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/checkiva_logo.dart';
import 'home_screen.dart';

/// Modern Welcome Page for Checkiva with app introduction, feature highlights,
/// and Get Started, Login, and Create Account actions.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  void _openHome(BuildContext context) {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 450),
        pageBuilder: (_, __, ___) => const HomeScreen(),
        transitionsBuilder: (_, animation, __, child) => FadeTransition(
          opacity: CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
          ),
          child: child,
        ),
      ),
    );
  }

  void _showAuthPlaceholder(BuildContext context, String mode) {
    final textTheme = Theme.of(context).textTheme;
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                mode == 'login' ? 'Welcome Back' : 'Create Your Account',
                style: textTheme.headlineMedium,
              ),
              const SizedBox(height: 8),
              Text(
                mode == 'login'
                    ? 'Sign in will connect to your Checkiva C++ backend account once authentication is enabled.'
                    : 'Account registration will be added in the authentication milestone.',
                style: textTheme.bodyMedium,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(sheetContext).pop();
                  _openHome(context);
                },
                child: Text(
                  mode == 'login'
                      ? 'Continue as Guest'
                      : 'Continue to Workspace',
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Top brand lockup
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CheckivaBrandHeader(
                        logoSize: 38,
                        textColor: isDark
                            ? AppColors.ivoryInk
                            : AppColors.royalIndigo,
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: isDark
                              ? AppColors.peacockTealDark
                              : const Color(0xFFCCFBF1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'v1.0',
                          style: textTheme.labelSmall?.copyWith(
                            color: isDark
                                ? AppColors.ivoryInk
                                : AppColors.peacockTealDark,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),

                  // Hero introduction card
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          AppColors.royalIndigo,
                          AppColors.peacockTealDark,
                        ],
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const CheckivaLogo(size: 58),
                        const SizedBox(height: 18),
                        Text(
                          'Verify, track &\nsimplify with ease.',
                          style: textTheme.headlineMedium?.copyWith(
                            color: AppColors.ivoryInk,
                            height: 1.2,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Checkiva brings offline-first SQLite reliability and a fast C++ REST backend together in one refined workspace.',
                          style: textTheme.bodyMedium?.copyWith(
                            color: AppColors.ivoryInk.withValues(alpha: 0.85),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),

                  // Feature highlights
                  const _FeatureHighlight(
                    icon: Icons.verified_outlined,
                    iconColor: AppColors.tulsiSuccess,
                    title: 'Accurate Verification',
                    subtitle: 'Organize and validate items with clear status.',
                  ),
                  const SizedBox(height: 10),
                  const _FeatureHighlight(
                    icon: Icons.cloud_done_outlined,
                    iconColor: AppColors.peacockTeal,
                    title: 'Offline-First SQLite',
                    subtitle: 'Keep working seamlessly with or without network.',
                  ),
                  const SizedBox(height: 10),
                  const _FeatureHighlight(
                    icon: Icons.bolt_outlined,
                    iconColor: AppColors.saffronGold,
                    title: 'High-Speed C++ API',
                    subtitle: 'Lightweight JSON REST backend built for speed.',
                  ),
                  const SizedBox(height: 28),

                  // Primary & Secondary CTAs
                  ElevatedButton.icon(
                    onPressed: () => _openHome(context),
                    icon: const Icon(Icons.arrow_forward_rounded),
                    label: const Text('Get Started'),
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size.fromHeight(52),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () =>
                              _showAuthPlaceholder(context, 'login'),
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size.fromHeight(48),
                            side: BorderSide(
                              color: isDark
                                  ? AppColors.peacockTealLight
                                  : AppColors.peacockTeal,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text('Login'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilledButton.tonal(
                          onPressed: () =>
                              _showAuthPlaceholder(context, 'signup'),
                          style: FilledButton.styleFrom(
                            minimumSize: const Size.fromHeight(48),
                            backgroundColor: isDark
                                ? const Color(0xFF451A03)
                                : AppColors.saffronGoldSoft,
                            foregroundColor: isDark
                                ? AppColors.saffronGoldLight
                                : const Color(0xFF92400E),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text('Create Account'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Built with Flutter, C++17 & SQLite',
                    textAlign: TextAlign.center,
                    style: textTheme.labelSmall,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FeatureHighlight extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;

  const _FeatureHighlight({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: iconColor.withValues(alpha: 0.14),
              child: Icon(icon, color: iconColor, size: 20),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: textTheme.titleMedium),
                  const SizedBox(height: 2),
                  Text(subtitle, style: textTheme.bodyMedium),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
