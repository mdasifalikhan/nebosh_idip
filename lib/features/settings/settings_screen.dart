import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:share_plus/share_plus.dart';
import 'package:nebosh_idip/core/theme/app_colors.dart';
import 'package:nebosh_idip/core/constants/app_constants.dart';
import 'package:nebosh_idip/providers/providers.dart';
import 'package:nebosh_idip/providers/theme_provider.dart';
import 'package:nebosh_idip/shared/widgets/glass_card.dart';
import 'package:nebosh_idip/shared/widgets/animated_list_item.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final currentTheme = ref.watch(themeProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('Settings', style: GoogleFonts.outfit(fontWeight: FontWeight.w700)),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Appearance
            AnimatedListItem(
              index: 0,
              child: _SectionTitle(title: 'Appearance', icon: Icons.palette_rounded),
            ),
            AnimatedListItem(
              index: 1,
              child: GlassCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Theme', style: GoogleFonts.outfit(fontSize: 15, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 12),
                    SegmentedButton<ThemeMode>(
                      segments: const [
                        ButtonSegment(value: ThemeMode.light, icon: Icon(Icons.light_mode_rounded, size: 18), label: Text('Light')),
                        ButtonSegment(value: ThemeMode.system, icon: Icon(Icons.auto_mode_rounded, size: 18), label: Text('System')),
                        ButtonSegment(value: ThemeMode.dark, icon: Icon(Icons.dark_mode_rounded, size: 18), label: Text('Dark')),
                      ],
                      selected: {currentTheme},
                      onSelectionChanged: (set) {
                        ref.read(themeProvider.notifier).setThemeMode(set.first);
                      },
                      style: SegmentedButton.styleFrom(
                        textStyle: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // General
            AnimatedListItem(
              index: 2,
              child: _SectionTitle(title: 'General', icon: Icons.tune_rounded),
            ),
            AnimatedListItem(
              index: 3,
              child: GlassCard(
                child: Column(
                  children: [
                    _SettingsTile(
                      icon: Icons.info_outline_rounded,
                      title: 'About',
                      subtitle: 'Learn about the app',
                      onTap: () => context.push('/about'),
                    ),
                    Divider(color: theme.colorScheme.onSurface.withValues(alpha: 0.08)),
                    _SettingsTile(
                      icon: Icons.share_rounded,
                      title: 'Share App',
                      subtitle: 'Tell others about NEBOSH iDiP',
                      onTap: () {
                        SharePlus.instance.share(
                          ShareParams(text: 'Check out NEBOSH iDiP — a modern learning platform for occupational health & safety! ${AppConstants.appName}'),
                        );
                      },
                    ),
                    Divider(color: theme.colorScheme.onSurface.withValues(alpha: 0.08)),
                    _SettingsTile(
                      icon: Icons.star_outline_rounded,
                      title: 'Rate App',
                      subtitle: 'Leave a review',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Rating feature coming soon', style: GoogleFonts.inter()),
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                        );
                      },
                    ),
                    Divider(color: theme.colorScheme.onSurface.withValues(alpha: 0.08)),
                    _SettingsTile(
                      icon: Icons.update_rounded,
                      title: 'Check for Updates',
                      subtitle: 'You\'re on version ${AppConstants.appVersion}',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('You\'re running the latest version', style: GoogleFonts.inter()),
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),

            // Privacy
            AnimatedListItem(
              index: 4,
              child: _SectionTitle(title: 'Privacy', icon: Icons.shield_rounded),
            ),
            AnimatedListItem(
              index: 5,
              child: GlassCard(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.lock_rounded, size: 20, color: AppColors.accent),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Your data stays on your device',
                            style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'This app has no login, no cloud storage, no analytics, and no user tracking. All your bookmarks, progress, and settings are stored locally on your device.',
                            style: GoogleFonts.inter(fontSize: 12, height: 1.6, color: theme.colorScheme.onSurface.withValues(alpha: 0.7)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Learning
            AnimatedListItem(
              index: 6,
              child: _SectionTitle(title: 'Learning', icon: Icons.school_rounded),
            ),
            AnimatedListItem(
              index: 7,
              child: GlassCard(
                child: _SettingsTile(
                  icon: Icons.restart_alt_rounded,
                  title: 'Reset Progress',
                  subtitle: 'Clear all completed lessons and quiz scores',
                  iconColor: AppColors.error,
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: Text('Reset Progress?', style: GoogleFonts.outfit(fontWeight: FontWeight.w600)),
                        content: Text(
                          'This will clear all your completed lessons, quiz scores, and bookmarks. This action cannot be undone.',
                          style: GoogleFonts.inter(fontSize: 14, height: 1.5),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.of(ctx).pop(),
                            child: Text('Cancel', style: GoogleFonts.inter()),
                          ),
                          TextButton(
                            onPressed: () {
                              ref.read(progressProvider.notifier).resetProgress();
                              ref.read(bookmarkProvider.notifier).clearAll();
                              Navigator.of(ctx).pop();
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Progress has been reset', style: GoogleFonts.inter()),
                                  behavior: SnackBarBehavior.floating,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                ),
                              );
                            },
                            child: Text('Reset', style: GoogleFonts.inter(color: AppColors.error, fontWeight: FontWeight.w600)),
                          ),
                        ],
                      ),
                    );
                  },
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

class _SectionTitle extends StatelessWidget {
  final String title;
  final IconData icon;
  const _SectionTitle({required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
      child: Row(
        children: [
          Icon(icon, size: 18, color: theme.colorScheme.primary),
          const SizedBox(width: 8),
          Text(
            title,
            style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w700, color: theme.colorScheme.onSurface),
          ),
        ],
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color? iconColor;
  final VoidCallback onTap;

  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Icon(icon, size: 22, color: iconColor ?? theme.colorScheme.primary),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500)),
                  Text(subtitle, style: GoogleFonts.inter(fontSize: 11, color: theme.colorScheme.onSurface.withValues(alpha: 0.5))),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios_rounded, size: 14, color: theme.colorScheme.onSurface.withValues(alpha: 0.3)),
          ],
        ),
      ),
    );
  }
}
