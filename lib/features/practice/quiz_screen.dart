import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebosh_idip/core/theme/app_colors.dart';
import 'package:nebosh_idip/data/content.dart';
import 'package:nebosh_idip/data/models.dart';
import 'package:nebosh_idip/providers/providers.dart';
import 'package:nebosh_idip/shared/widgets/glass_card.dart';

class QuizScreen extends ConsumerStatefulWidget {
  final String quizId;
  const QuizScreen({super.key, required this.quizId});

  @override
  ConsumerState<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends ConsumerState<QuizScreen> {
  int _currentIndex = 0;
  int? _selectedAnswer;
  bool _showExplanation = false;
  int _score = 0;
  bool _quizFinished = false;

  Quiz? get _quiz => AppContent.getQuizById(widget.quizId);

  QuizQuestion get _currentQuestion => _quiz!.questions[_currentIndex];

  void _submitAnswer() {
    if (_selectedAnswer == null) return;
    setState(() {
      _showExplanation = true;
      if (_selectedAnswer == _currentQuestion.correctIndex) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentIndex < _quiz!.questions.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedAnswer = null;
        _showExplanation = false;
      });
    } else {
      final percentage = (_score / _quiz!.questions.length) * 100;
      ref.read(progressProvider.notifier).recordQuizScore(widget.quizId, percentage);
      setState(() => _quizFinished = true);
    }
  }

  void _retake() {
    setState(() {
      _currentIndex = 0;
      _selectedAnswer = null;
      _showExplanation = false;
      _score = 0;
      _quizFinished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (_quiz == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Quiz')),
        body: const Center(child: Text('Quiz not found')),
      );
    }

    if (_quizFinished) return _buildResults(theme);

    final progress = (_currentIndex + 1) / _quiz!.questions.length;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'Question ${_currentIndex + 1} of ${_quiz!.questions.length}',
          style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500),
        ),
      ),
      body: Column(
        children: [
          // Progress bar
          LinearProgressIndicator(
            value: progress,
            minHeight: 4,
            backgroundColor: theme.colorScheme.primary.withValues(alpha: 0.1),
            valueColor: AlwaysStoppedAnimation(theme.colorScheme.primary),
          ),

          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  Text(
                    _currentQuestion.question,
                    style: GoogleFonts.outfit(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: theme.colorScheme.onSurface,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Answer options
                  ...List.generate(_currentQuestion.options.length, (index) {
                    final isSelected = _selectedAnswer == index;
                    final isCorrect = index == _currentQuestion.correctIndex;
                    Color borderColor = theme.colorScheme.onSurface.withValues(alpha: 0.15);
                    Color bgColor = Colors.transparent;
                    IconData? trailingIcon;
                    Color? iconColor;

                    if (_showExplanation) {
                      if (isCorrect) {
                        borderColor = AppColors.success;
                        bgColor = AppColors.success.withValues(alpha: 0.08);
                        trailingIcon = Icons.check_circle_rounded;
                        iconColor = AppColors.success;
                      } else if (isSelected && !isCorrect) {
                        borderColor = AppColors.error;
                        bgColor = AppColors.error.withValues(alpha: 0.08);
                        trailingIcon = Icons.cancel_rounded;
                        iconColor = AppColors.error;
                      }
                    } else if (isSelected) {
                      borderColor = theme.colorScheme.primary;
                      bgColor = theme.colorScheme.primary.withValues(alpha: 0.08);
                    }

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(14),
                            onTap: _showExplanation ? null : () => setState(() => _selectedAnswer = index),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 250),
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: bgColor,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(color: borderColor, width: 1.5),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 28,
                                    height: 28,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: isSelected && !_showExplanation
                                          ? theme.colorScheme.primary
                                          : Colors.transparent,
                                      border: Border.all(
                                        color: isSelected && !_showExplanation
                                            ? theme.colorScheme.primary
                                            : theme.colorScheme.onSurface.withValues(alpha: 0.3),
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        String.fromCharCode(65 + index),
                                        style: GoogleFonts.inter(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                          color: isSelected && !_showExplanation
                                              ? Colors.white
                                              : theme.colorScheme.onSurface.withValues(alpha: 0.6),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Text(
                                      _currentQuestion.options[index],
                                      style: GoogleFonts.inter(
                                        fontSize: 14,
                                        height: 1.4,
                                        color: theme.colorScheme.onSurface,
                                      ),
                                    ),
                                  ),
                                  if (trailingIcon != null)
                                    Icon(trailingIcon, color: iconColor, size: 22),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }),

                  // Explanation
                  if (_showExplanation)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: GlassCard(
                        margin: EdgeInsets.zero,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.lightbulb_rounded, color: AppColors.accentGold, size: 20),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                _currentQuestion.explanation,
                                style: GoogleFonts.inter(
                                  fontSize: 13,
                                  height: 1.6,
                                  color: theme.colorScheme.onSurface.withValues(alpha: 0.8),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),

          // Bottom button
          Padding(
            padding: const EdgeInsets.all(20),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _showExplanation ? _nextQuestion : (_selectedAnswer != null ? _submitAnswer : null),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: theme.colorScheme.primary,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: theme.colorScheme.primary.withValues(alpha: 0.3),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                child: Text(
                  _showExplanation
                      ? (_currentIndex < _quiz!.questions.length - 1 ? 'Next Question' : 'See Results')
                      : 'Submit Answer',
                  style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResults(ThemeData theme) {
    final percentage = (_score / _quiz!.questions.length) * 100;
    final isPassing = percentage >= 60;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: isPassing
                          ? [AppColors.success, const Color(0xFF66BB6A)]
                          : [AppColors.accentGold, const Color(0xFFFFCC80)],
                    ),
                  ),
                  child: Icon(
                    isPassing ? Icons.celebration_rounded : Icons.refresh_rounded,
                    color: Colors.white,
                    size: 48,
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  isPassing ? 'Well Done!' : 'Keep Practising',
                  style: GoogleFonts.outfit(fontSize: 28, fontWeight: FontWeight.w700, color: theme.colorScheme.onSurface),
                ),
                const SizedBox(height: 8),
                Text(
                  'You scored $_score out of ${_quiz!.questions.length}',
                  style: GoogleFonts.inter(fontSize: 16, color: theme.colorScheme.onSurface.withValues(alpha: 0.7)),
                ),
                const SizedBox(height: 16),
                Text(
                  '${percentage.toStringAsFixed(0)}%',
                  style: GoogleFonts.outfit(fontSize: 56, fontWeight: FontWeight.w800, color: theme.colorScheme.primary),
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _retake,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: theme.colorScheme.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                    child: Text('Retake Quiz', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600)),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () => context.pop(),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                    child: Text('Back to Practice', style: GoogleFonts.inter(fontSize: 15)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
