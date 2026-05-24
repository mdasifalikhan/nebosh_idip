import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebosh_idip/core/theme/app_colors.dart';
import 'package:nebosh_idip/data/content.dart';
import 'package:nebosh_idip/data/models.dart';
import 'package:nebosh_idip/providers/providers.dart';
import 'package:nebosh_idip/shared/widgets/glass_card.dart';

class LessonScreen extends ConsumerStatefulWidget {
  final String moduleId;
  final String? initialLessonId;
  const LessonScreen({super.key, required this.moduleId, this.initialLessonId});

  @override
  ConsumerState<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends ConsumerState<LessonScreen> {
  late NeboshModule? _module;
  int _currentLessonIndex = 0;
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _module = AppContent.modules.cast<NeboshModule?>().firstWhere(
      (m) => m!.id == widget.moduleId,
      orElse: () => null,
    );
    if (_module != null && widget.initialLessonId != null) {
      final index = _module!.lessons.indexWhere((l) => l.id == widget.initialLessonId);
      if (index != -1) {
        _currentLessonIndex = index;
      }
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _changeLesson(int index) {
    if (index >= 0 && index < (_module?.lessons.length ?? 0)) {
      setState(() {
        _currentLessonIndex = index;
      });
      if (_scrollController.hasClients) {
        _scrollController.jumpTo(0.0);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final progress = ref.watch(progressProvider);
    final bookmarks = ref.watch(bookmarkProvider);

    if (_module == null || _module!.lessons.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Lesson')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.school_rounded, size: 64, color: theme.colorScheme.primary.withValues(alpha: 0.3)),
              const SizedBox(height: 16),
              Text(
                'Content coming soon',
                style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w600, color: theme.colorScheme.onSurface),
              ),
              const SizedBox(height: 8),
              Text(
                'This module is being prepared.',
                style: GoogleFonts.inter(fontSize: 14, color: theme.colorScheme.onSurface.withValues(alpha: 0.6)),
              ),
            ],
          ),
        ),
      );
    }

    final lesson = _module!.lessons[_currentLessonIndex];
    final isBookmarked = bookmarks.any((b) => b.lessonId == lesson.id);
    final isCompleted = progress.completedLessons.contains(lesson.id);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
        title: Text(
          _module!.title,
          style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        actions: [
          IconButton(
            icon: Icon(
              isBookmarked ? Icons.bookmark_rounded : Icons.bookmark_outline_rounded,
              color: isBookmarked ? AppColors.accentGold : null,
            ),
            onPressed: () {
              if (isBookmarked) {
                ref.read(bookmarkProvider.notifier).removeBookmark(lesson.id);
              } else {
                ref.read(bookmarkProvider.notifier).addBookmark(
                  Bookmark(
                    lessonId: lesson.id,
                    lessonTitle: lesson.title,
                    moduleName: _module!.title,
                    dateBookmarked: DateTime.now(),
                  ),
                );
              }
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Lesson navigation tabs
          if (_module!.lessons.length > 1)
            SizedBox(
              height: 44,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _module!.lessons.length,
                itemBuilder: (context, index) {
                  final isActive = index == _currentLessonIndex;
                  final lessonCompleted = progress.completedLessons.contains(_module!.lessons[index].id);
                  return GestureDetector(
                    onTap: () => _changeLesson(index),
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: isActive
                            ? theme.colorScheme.primary.withValues(alpha: 0.15)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: isActive
                              ? theme.colorScheme.primary.withValues(alpha: 0.3)
                              : theme.colorScheme.onSurface.withValues(alpha: 0.1),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (lessonCompleted)
                            Padding(
                              padding: const EdgeInsets.only(right: 6),
                              child: Icon(Icons.check_circle_rounded, size: 14, color: AppColors.success),
                            ),
                          Text(
                            'Lesson ${index + 1}',
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                              color: isActive ? theme.colorScheme.primary : theme.colorScheme.onSurface.withValues(alpha: 0.6),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          const SizedBox(height: 8),

          // Lesson content
          Expanded(
            child: SingleChildScrollView(
              controller: _scrollController,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Lesson title
                  Text(
                    lesson.title,
                    style: GoogleFonts.outfit(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: theme.colorScheme.onSurface,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.timer_outlined, size: 14, color: theme.colorScheme.onSurface.withValues(alpha: 0.5)),
                      const SizedBox(width: 4),
                      Text(
                        '${lesson.readTimeMinutes} min read',
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                        ),
                      ),
                      if (isCompleted) ...[
                        const SizedBox(width: 12),
                        Icon(Icons.check_circle_rounded, size: 14, color: AppColors.success),
                        const SizedBox(width: 4),
                        Text(
                          'Completed',
                          style: GoogleFonts.inter(fontSize: 12, color: AppColors.success, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Content (rendered as rich text)
                  _buildContent(lesson.content, theme, isDark),

                  const SizedBox(height: 32),

                  // Mark complete button
                  if (!isCompleted)
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          ref.read(progressProvider.notifier).completeLesson(lesson.id);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Lesson marked as complete!', style: GoogleFonts.inter()),
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            ),
                          );
                        },
                        icon: const Icon(Icons.check_rounded),
                        label: Text('Mark as Complete', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                    ),

                  // Navigation buttons
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      if (_currentLessonIndex > 0)
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () => _changeLesson(_currentLessonIndex - 1),
                            icon: const Icon(Icons.arrow_back_rounded, size: 18),
                            label: Text('Previous', style: GoogleFonts.inter(fontSize: 13)),
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                          ),
                        ),
                      if (_currentLessonIndex > 0 && _currentLessonIndex < _module!.lessons.length - 1)
                        const SizedBox(width: 12),
                      if (_currentLessonIndex < _module!.lessons.length - 1)
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () => _changeLesson(_currentLessonIndex + 1),
                            label: Text('Next Lesson', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600)),
                            icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              backgroundColor: theme.colorScheme.primary,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(String content, ThemeData theme, bool isDark) {
    // Parse content into sections split by double newlines
    final paragraphs = content.split('\n\n');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: paragraphs.map((para) {
        final trimmed = para.trim();
        if (trimmed.isEmpty) return const SizedBox.shrink();

        // Check for bullet points
        if (trimmed.contains('\n•') || trimmed.startsWith('•')) {
          final lines = trimmed.split('\n');
          final title = lines.first.startsWith('•') ? null : lines.first;
          final bullets = lines.where((l) => l.trim().startsWith('•')).toList();

          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: GlassCard(
              margin: EdgeInsets.zero,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (title != null && title.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Text(
                        title.replaceAll(':', ''),
                        style: GoogleFonts.outfit(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                    ),
                  ...bullets.map((b) => Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          margin: const EdgeInsets.only(top: 7),
                          width: 5,
                          height: 5,
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primary,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            b.trim().replaceFirst('• ', ''),
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              height: 1.6,
                              color: theme.colorScheme.onSurface.withValues(alpha: 0.8),
                            ),
                          ),
                        ),
                      ],
                    ),
                  )),
                ],
              ),
            ),
          );
        }

        // Check for numbered lists
        if (RegExp(r'^\d+\.').hasMatch(trimmed)) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: GlassCard(
              margin: EdgeInsets.zero,
              child: Text(
                trimmed,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  height: 1.7,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.8),
                ),
              ),
            ),
          );
        }

        // Regular paragraph
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Text(
            trimmed,
            style: GoogleFonts.inter(
              fontSize: 15,
              height: 1.7,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.85),
            ),
          ),
        );
      }).toList(),
    );
  }
}
