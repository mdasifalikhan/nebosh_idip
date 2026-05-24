import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebosh_idip/core/theme/app_colors.dart';
import 'package:nebosh_idip/data/content.dart';
import 'package:nebosh_idip/data/models.dart';
import 'package:nebosh_idip/shared/widgets/glass_card.dart';
import 'package:nebosh_idip/shared/widgets/animated_list_item.dart';

class InterviewScreen extends StatefulWidget {
  const InterviewScreen({super.key});

  @override
  State<InterviewScreen> createState() => _InterviewScreenState();
}

class _InterviewScreenState extends State<InterviewScreen> {
  String _selectedCategory = 'All';
  String _selectedDifficulty = 'All';
  final Set<String> _expandedIds = {};

  final _categories = ['All', 'Risk Management', 'Legal Framework', 'Safety Culture', 'Occupational Health', 'Practical Application'];
  final _difficulties = ['All', 'Beginner', 'Intermediate', 'Advanced'];

  List<InterviewQuestion> get _filtered =>
      AppContent.filterInterviewQuestions(category: _selectedCategory, difficulty: _selectedDifficulty);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back_rounded), onPressed: () => context.pop()),
        title: Text('Interview Preparation', style: GoogleFonts.outfit(fontWeight: FontWeight.w700)),
      ),
      body: Column(
        children: [
          // Category filter
          SizedBox(
            height: 44,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                final cat = _categories[index];
                final isSelected = cat == _selectedCategory;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(cat),
                    selected: isSelected,
                    onSelected: (_) => setState(() => _selectedCategory = cat),
                    selectedColor: theme.colorScheme.primary.withValues(alpha: 0.15),
                    checkmarkColor: theme.colorScheme.primary,
                    labelStyle: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                      color: isSelected ? theme.colorScheme.primary : theme.colorScheme.onSurface.withValues(alpha: 0.7),
                    ),
                  ),
                );
              },
            ),
          ),
          // Difficulty filter
          SizedBox(
            height: 44,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _difficulties.length,
              itemBuilder: (context, index) {
                final diff = _difficulties[index];
                final isSelected = diff == _selectedDifficulty;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(diff),
                    selected: isSelected,
                    onSelected: (_) => setState(() => _selectedDifficulty = diff),
                    selectedColor: AppColors.secondary.withValues(alpha: 0.15),
                    labelStyle: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                      color: isSelected ? AppColors.secondary : theme.colorScheme.onSurface.withValues(alpha: 0.7),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: _filtered.isEmpty
                ? Center(
                    child: Text('No questions match your filters', style: GoogleFonts.inter(color: theme.colorScheme.onSurface.withValues(alpha: 0.5))),
                  )
                : ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                    itemCount: _filtered.length,
                    itemBuilder: (context, index) {
                      final q = _filtered[index];
                      final isExpanded = _expandedIds.contains(q.id);
                      return AnimatedListItem(
                        index: index,
                        child: GlassCard(
                          onTap: () => setState(() {
                            if (isExpanded) {
                              _expandedIds.remove(q.id);
                            } else {
                              _expandedIds.add(q.id);
                            }
                          }),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      q.question,
                                      style: GoogleFonts.outfit(fontSize: 15, fontWeight: FontWeight.w600, height: 1.4),
                                    ),
                                  ),
                                  AnimatedRotation(
                                    turns: isExpanded ? 0.5 : 0,
                                    duration: const Duration(milliseconds: 200),
                                    child: Icon(Icons.expand_more_rounded, color: theme.colorScheme.primary),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  _Badge(label: q.category, color: AppColors.primary),
                                  const SizedBox(width: 6),
                                  _Badge(
                                    label: q.difficulty,
                                    color: q.difficulty == 'Advanced'
                                        ? AppColors.error
                                        : q.difficulty == 'Intermediate'
                                            ? AppColors.accentGold
                                            : AppColors.success,
                                  ),
                                ],
                              ),
                              AnimatedCrossFade(
                                firstChild: const SizedBox.shrink(),
                                secondChild: Padding(
                                  padding: const EdgeInsets.only(top: 14),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Divider(color: theme.colorScheme.onSurface.withValues(alpha: 0.1)),
                                      const SizedBox(height: 8),
                                      Text(
                                        q.answer,
                                        style: GoogleFonts.inter(
                                          fontSize: 13,
                                          height: 1.7,
                                          color: theme.colorScheme.onSurface.withValues(alpha: 0.8),
                                        ),
                                      ),
                                      if (q.tags.isNotEmpty) ...[
                                        const SizedBox(height: 10),
                                        Wrap(
                                          spacing: 6,
                                          runSpacing: 4,
                                          children: q.tags.map((t) => Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                            decoration: BoxDecoration(
                                              color: theme.colorScheme.primary.withValues(alpha: 0.08),
                                              borderRadius: BorderRadius.circular(6),
                                            ),
                                            child: Text(t, style: GoogleFonts.inter(fontSize: 10, color: theme.colorScheme.primary)),
                                          )).toList(),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                                crossFadeState: isExpanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
                                duration: const Duration(milliseconds: 250),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String label;
  final Color color;
  const _Badge({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(label, style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w600, color: color)),
    );
  }
}
