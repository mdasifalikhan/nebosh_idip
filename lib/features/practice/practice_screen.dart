import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebosh_idip/core/theme/app_colors.dart';
import 'package:nebosh_idip/data/content.dart';
import 'package:nebosh_idip/providers/providers.dart';
import 'package:nebosh_idip/shared/widgets/glass_card.dart';
import 'package:nebosh_idip/shared/widgets/animated_list_item.dart';

class PracticeScreen extends ConsumerWidget {
  const PracticeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final progress = ref.watch(progressProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('Practice & Quizzes', style: GoogleFonts.outfit(fontWeight: FontWeight.w700)),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Stats card
            AnimatedListItem(
              index: 0,
              child: GlassCard(
                margin: EdgeInsets.zero,
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(colors: [AppColors.primary, AppColors.accent]),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.emoji_events_rounded, color: Colors.white, size: 24),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${progress.quizzesTaken} quizzes taken',
                            style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w600),
                          ),
                          if (progress.quizzesTaken > 0)
                            Text(
                              'Average score: ${progress.averageScore.toStringAsFixed(0)}%',
                              style: GoogleFonts.inter(fontSize: 12, color: theme.colorScheme.onSurface.withValues(alpha: 0.6)),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text('Available Quizzes', style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),

            ...AppContent.quizzes.asMap().entries.map((e) {
              final quiz = e.value;
              final bestScore = progress.bestScores[quiz.id];
              return AnimatedListItem(
                index: e.key + 1,
                child: GlassCard(
                  margin: const EdgeInsets.only(bottom: 12),
                  onTap: () => context.go('/practice/quiz/${quiz.id}'),
                  child: Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.quiz_rounded, color: AppColors.primary, size: 22),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              quiz.moduleName,
                              style: GoogleFonts.outfit(fontSize: 15, fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${quiz.questions.length} questions • ${quiz.difficulty}',
                              style: GoogleFonts.inter(fontSize: 12, color: theme.colorScheme.onSurface.withValues(alpha: 0.6)),
                            ),
                          ],
                        ),
                      ),
                      if (bestScore != null)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: bestScore >= 80 ? AppColors.success.withValues(alpha: 0.15) : AppColors.accentGold.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            '${bestScore.toStringAsFixed(0)}%',
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: bestScore >= 80 ? AppColors.success : AppColors.accentGold,
                            ),
                          ),
                        )
                      else
                        Icon(Icons.play_circle_rounded, color: theme.colorScheme.primary, size: 28),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
