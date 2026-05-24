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

class ModuleDetailScreen extends ConsumerWidget {
  final String moduleId;
  const ModuleDetailScreen({super.key, required this.moduleId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final progress = ref.watch(progressProvider);

    final module = AppContent.modules.cast<NeboshModule?>().firstWhere(
      (m) => m!.id == moduleId,
      orElse: () => null,
    );

    if (module == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Module')),
        body: const Center(child: Text('Module not found')),
      );
    }

    final completedCount =
        module.lessons.where((l) => progress.completedLessons.contains(l.id)).length;
    final totalLessons = module.lessons.length;
    final progressPercent = totalLessons > 0 ? completedCount / totalLessons : 0.0;

    final gradients = [
      [AppColors.primary, const Color(0xFF8B83FF)],
      [AppColors.secondary, const Color(0xFFFF8FB1)],
      [AppColors.accent, const Color(0xFF26E8C0)],
      [AppColors.accentGold, const Color(0xFFFFD180)],
    ];
    final idx = AppContent.modules.indexOf(module);
    final gradient = gradients[idx % gradients.length];

    return Scaffold(
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // Hero header
          SliverAppBar(
            expandedHeight: 250,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: gradient,
                      ),
                    ),
                  ),
                  Positioned(
                    left: 24,
                    right: 24,
                    bottom: 16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          module.icon,
                          style: const TextStyle(fontSize: 36),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          module.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.outfit(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          module.description,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.inter(
                            fontSize: 13,
                            color: Colors.white.withValues(alpha: 0.85),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            leading: IconButton(
              icon: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.arrow_back_rounded, color: Colors.white),
              ),
              onPressed: () => context.pop(),
            ),
          ),

          // Progress bar
          SliverToBoxAdapter(
            child: AnimatedListItem(
              index: 0,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Progress',
                          style: GoogleFonts.outfit(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                        Text(
                          '$completedCount / $totalLessons lessons',
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: LinearProgressIndicator(
                        value: progressPercent,
                        minHeight: 8,
                        backgroundColor: theme.colorScheme.primary.withValues(alpha: 0.1),
                        valueColor: AlwaysStoppedAnimation(gradient[0]),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Start / continue button
          if (totalLessons > 0)
            SliverToBoxAdapter(
              child: AnimatedListItem(
                index: 1,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        final uncompleted = module.lessons.firstWhere(
                          (l) => !progress.completedLessons.contains(l.id),
                          orElse: () => module.lessons.first,
                        );
                        context.push('/learn/$moduleId/lessons?lessonId=${uncompleted.id}');
                      },
                      icon: Icon(
                        completedCount == 0
                            ? Icons.play_arrow_rounded
                            : Icons.play_circle_rounded,
                        size: 20,
                      ),
                      label: Text(
                        completedCount == 0
                            ? 'Start Learning'
                            : completedCount >= totalLessons
                                ? 'Review Lessons'
                                : 'Continue Learning',
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        backgroundColor: gradient[0],
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

          // Lesson list header
          SliverToBoxAdapter(
            child: AnimatedListItem(
              index: 2,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
                child: Text(
                  'Lessons',
                  style: GoogleFonts.outfit(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
              ),
            ),
          ),

          // Lesson cards
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final lesson = module.lessons[index];
                  final isCompleted =
                      progress.completedLessons.contains(lesson.id);

                  return AnimatedListItem(
                    index: 3 + index,
                    child: GlassCard(
                      onTap: () {
                        context.push('/learn/$moduleId/lessons?lessonId=${lesson.id}');
                      },
                      child: Row(
                        children: [
                          // Lesson number
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: isCompleted
                                  ? AppColors.success.withValues(alpha: 0.12)
                                  : gradient[0].withValues(alpha: 0.12),
                            ),
                            child: Center(
                              child: isCompleted
                                  ? Icon(Icons.check_rounded,
                                      size: 18, color: AppColors.success)
                                  : Text(
                                      '${index + 1}',
                                      style: GoogleFonts.inter(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                        color: gradient[0],
                                      ),
                                    ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  lesson.title,
                                  style: GoogleFonts.outfit(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: theme.colorScheme.onSurface,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '${lesson.readTimeMinutes} min read',
                                  style: GoogleFonts.inter(
                                    fontSize: 11,
                                    color: theme.colorScheme.onSurface
                                        .withValues(alpha: 0.5),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (isCompleted)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: AppColors.success.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                'Done',
                                style: GoogleFonts.inter(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.success,
                                ),
                              ),
                            )
                          else
                            Icon(
                              Icons.arrow_forward_ios_rounded,
                              size: 14,
                              color: theme.colorScheme.onSurface
                                  .withValues(alpha: 0.3),
                            ),
                        ],
                      ),
                    ),
                  );
                },
                childCount: module.lessons.length,
              ),
            ),
          ),

          // Related quiz shortcut
          SliverToBoxAdapter(
            child: Builder(
              builder: (context) {
                final quiz = AppContent.quizzes.cast<Quiz?>().firstWhere(
                  (q) => q!.moduleId == moduleId,
                  orElse: () => null,
                );
                if (quiz == null) return const SizedBox(height: 40);

                return AnimatedListItem(
                  index: 3 + module.lessons.length,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: GlassCard(
                      onTap: () =>
                          context.go('/practice/quiz/${quiz.id}'),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(Icons.quiz_rounded,
                                color: AppColors.primary, size: 20),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Test Your Knowledge',
                                  style: GoogleFonts.outfit(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  '${quiz.questions.length} questions • ${quiz.difficulty}',
                                  style: GoogleFonts.inter(
                                    fontSize: 11,
                                    color: theme.colorScheme.onSurface
                                        .withValues(alpha: 0.5),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Icon(Icons.play_circle_rounded,
                              color: theme.colorScheme.primary, size: 28),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 40)),
        ],
      ),
    );
  }
}
