import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebosh_idip/core/theme/app_colors.dart';
import 'package:nebosh_idip/data/content.dart';
import 'package:nebosh_idip/data/models.dart';
import 'package:nebosh_idip/providers/providers.dart';
import 'package:nebosh_idip/shared/widgets/glass_card.dart';
import 'package:nebosh_idip/shared/widgets/animated_list_item.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    return 'Good Evening';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final progress = ref.watch(progressProvider);
    final totalLessons = AppContent.modules.fold<int>(0, (sum, m) => sum + m.lessons.length);
    final completedPercent = totalLessons > 0 ? progress.completedLessons.length / totalLessons : 0.0;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),

                // Greeting Header
                AnimatedListItem(
                  index: 0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _greeting(),
                            style: GoogleFonts.outfit(
                              fontSize: 28,
                              fontWeight: FontWeight.w700,
                              color: theme.colorScheme.onSurface,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Continue your learning journey',
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                            ),
                          ),
                        ],
                      ),
                      IconButton(
                        onPressed: () => context.go('/more'),
                        icon: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primary.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.settings_rounded,
                            color: theme.colorScheme.primary,
                            size: 22,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Search Bar
                AnimatedListItem(
                  index: 1,
                  child: GestureDetector(
                    onTap: () => context.push('/search'),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      decoration: BoxDecoration(
                        color: isDark
                            ? Colors.white.withValues(alpha: 0.06)
                            : Colors.grey.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: isDark
                              ? Colors.white.withValues(alpha: 0.1)
                              : Colors.grey.withValues(alpha: 0.15),
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.search_rounded,
                            color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            'Search modules, lessons, quizzes...',
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 28),

                // Progress Overview Dashboard Card
                AnimatedListItem(
                  index: 2,
                  child: GlassCard(
                    margin: EdgeInsets.zero,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [AppColors.primary, AppColors.accent],
                                ),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(Icons.analytics_rounded, color: Colors.white, size: 20),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Your Learning Journey',
                                    style: GoogleFonts.outfit(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                      color: theme.colorScheme.onSurface,
                                    ),
                                  ),
                                  Text(
                                    progress.completedLessons.isEmpty
                                        ? 'Start your first lesson to track progress!'
                                        : 'Keep going, you are doing great!',
                                    style: GoogleFonts.inter(
                                      fontSize: 11,
                                      color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _StatItem(
                              title: 'Completed',
                              value: '${progress.completedLessons.length}/$totalLessons',
                              subtitle: 'Lessons',
                            ),
                            _StatItem(
                              title: 'Quizzes',
                              value: '${progress.quizzesTaken}',
                              subtitle: 'Taken',
                            ),
                            _StatItem(
                              title: 'Average',
                              value: progress.quizzesTaken > 0
                                  ? '${progress.averageScore.toStringAsFixed(0)}%'
                                  : '—',
                              subtitle: 'Quiz Score',
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: completedPercent,
                            minHeight: 6,
                            backgroundColor: theme.colorScheme.primary.withValues(alpha: 0.1),
                            valueColor: const AlwaysStoppedAnimation(AppColors.primary),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 28),

                // Learning Paths
                AnimatedListItem(
                  index: 3,
                  child: Text(
                    'Learning Paths',
                    style: GoogleFonts.outfit(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                ...AppContent.modules.asMap().entries.map((entry) {
                  final i = entry.key;
                  final module = entry.value;
                  return AnimatedListItem(
                    index: 4 + i,
                    child: _ModuleCard(module: module),
                  );
                }),

                const SizedBox(height: 28),

                // Quick Actions
                AnimatedListItem(
                  index: 8,
                  child: Text(
                    'Quick Actions',
                    style: GoogleFonts.outfit(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                AnimatedListItem(
                  index: 9,
                  child: Row(
                    children: [
                      _QuickAction(
                        icon: Icons.quiz_rounded,
                        label: 'Practice',
                        color: AppColors.primary,
                        onTap: () => context.go('/practice'),
                      ),
                      _QuickAction(
                        icon: Icons.record_voice_over_rounded,
                        label: 'Interview',
                        color: AppColors.secondary,
                        onTap: () => context.push('/interview'),
                      ),
                      _QuickAction(
                        icon: Icons.architecture_rounded,
                        label: 'Projects',
                        color: AppColors.accent,
                        onTap: () => context.push('/projects'),
                      ),
                      _QuickAction(
                        icon: Icons.menu_book_rounded,
                        label: 'Resources',
                        color: AppColors.accentGold,
                        onTap: () => context.push('/resources'),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 28),

                // Bookmarks shortcut
                AnimatedListItem(
                  index: 10,
                  child: GlassCard(
                    margin: EdgeInsets.zero,
                    onTap: () => context.push('/bookmarks'),
                    child: Row(
                      children: [
                        Icon(Icons.bookmark_rounded, color: AppColors.accentGold, size: 24),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'View Bookmarked Lessons',
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: theme.colorScheme.onSurface,
                            ),
                          ),
                        ),
                        Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: 16,
                          color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ModuleCard extends ConsumerWidget {
  final NeboshModule module;
  const _ModuleCard({required this.module});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final progress = ref.watch(progressProvider);
    final gradients = [
      [AppColors.primary, const Color(0xFF8B83FF)],
      [AppColors.secondary, const Color(0xFFFF8FB1)],
      [AppColors.accent, const Color(0xFF26E8C0)],
      [AppColors.accentGold, const Color(0xFFFFD180)],
    ];
    final index = AppContent.modules.indexOf(module);
    final gradient = gradients[index % gradients.length];

    final completedCount =
        module.lessons.where((l) => progress.completedLessons.contains(l.id)).length;
    final totalLessons = module.lessons.length;
    final progressPercent = totalLessons > 0 ? completedCount / totalLessons : 0.0;

    return GlassCard(
      margin: const EdgeInsets.only(bottom: 12),
      onTap: () => context.go('/learn/${module.id}'),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: gradient),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Center(
              child: Text(module.icon, style: const TextStyle(fontSize: 24)),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  module.title,
                  style: GoogleFonts.outfit(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  module.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: progressPercent,
                          minHeight: 4,
                          backgroundColor: gradient[0].withValues(alpha: 0.12),
                          valueColor: AlwaysStoppedAnimation(gradient[0]),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      '$completedCount/$totalLessons',
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: theme.colorScheme.primary.withValues(alpha: 0.7),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Icon(
            Icons.arrow_forward_ios_rounded,
            size: 16,
            color: theme.colorScheme.onSurface.withValues(alpha: 0.3),
          ),
        ],
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _QuickAction({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;

  const _StatItem({
    required this.title,
    required this.value,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.inter(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: GoogleFonts.outfit(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: theme.colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          subtitle,
          style: GoogleFonts.inter(
            fontSize: 10,
            color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
          ),
        ),
      ],
    );
  }
}
