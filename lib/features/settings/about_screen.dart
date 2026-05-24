import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebosh_idip/core/theme/app_colors.dart';
import 'package:nebosh_idip/core/constants/app_constants.dart';
import 'package:nebosh_idip/shared/widgets/glass_card.dart';
import 'package:nebosh_idip/shared/widgets/animated_list_item.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back_rounded), onPressed: () => context.pop()),
        title: Text('About', style: GoogleFonts.outfit(fontWeight: FontWeight.w700)),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
        child: Column(
          children: [
            const SizedBox(height: 24),

            // App icon
            AnimatedListItem(
              index: 0,
              child: Center(
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.primary, AppColors.accent],
                    ),
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: const Icon(Icons.security_rounded, color: Colors.white, size: 40),
                ),
              ),
            ),
            const SizedBox(height: 16),
            AnimatedListItem(
              index: 1,
              child: Center(
                child: Column(
                  children: [
                    Text(
                      AppConstants.appName,
                      style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.w700, color: theme.colorScheme.onSurface),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Version ${AppConstants.appVersion}',
                      style: GoogleFonts.inter(fontSize: 13, color: theme.colorScheme.onSurface.withValues(alpha: 0.5)),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 28),

            // Philosophy
            AnimatedListItem(
              index: 2,
              child: GlassCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.auto_awesome_rounded, size: 20, color: AppColors.accentGold),
                        const SizedBox(width: 8),
                        Text('Our Philosophy', style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w700)),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'We believe in practical, human-readable education that respects your time and intelligence. '
                      'Every lesson is designed to be clear, actionable, and genuinely useful — not filled with jargon or padding.\n\n'
                      'NEBOSH iDiP was built for learners who want to truly understand occupational health and safety, '
                      'not just pass an exam. We focus on real-world application, structured progression, and '
                      'the kind of deep understanding that makes you a better practitioner.',
                      style: GoogleFonts.inter(fontSize: 13, height: 1.7, color: theme.colorScheme.onSurface.withValues(alpha: 0.75)),
                    ),
                  ],
                ),
              ),
            ),

            // Privacy
            AnimatedListItem(
              index: 3,
              child: GlassCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.shield_rounded, size: 20, color: AppColors.accent),
                        const SizedBox(width: 8),
                        Text('Privacy Commitment', style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w700)),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Your privacy is not negotiable. This app:\n\n'
                      '• Has no login or signup\n'
                      '• Collects zero analytics\n'
                      '• Tracks nothing about you\n'
                      '• Stores everything locally on your device\n'
                      '• Has no cloud database\n'
                      '• Makes no network requests for user data\n\n'
                      'Your learning journey is yours alone.',
                      style: GoogleFonts.inter(fontSize: 13, height: 1.7, color: theme.colorScheme.onSurface.withValues(alpha: 0.75)),
                    ),
                  ],
                ),
              ),
            ),

            // Technology
            AnimatedListItem(
              index: 4,
              child: GlassCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.code_rounded, size: 20, color: AppColors.primary),
                        const SizedBox(width: 8),
                        Text('Built With', style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w700)),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Built with Flutter for beautiful, cross-platform performance. '
                      'State management powered by Riverpod. Local storage handled by Hive. '
                      'Typography by Google Fonts. Navigation by GoRouter.\n\n'
                      'Designed to feel premium, minimal, and focused on your learning.',
                      style: GoogleFonts.inter(fontSize: 13, height: 1.7, color: theme.colorScheme.onSurface.withValues(alpha: 0.75)),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),
            AnimatedListItem(
              index: 5,
              child: Center(
                child: Text(
                  'Made with ❤️ for safety professionals',
                  style: GoogleFonts.inter(fontSize: 12, color: theme.colorScheme.onSurface.withValues(alpha: 0.4)),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
