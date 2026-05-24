import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebosh_idip/core/theme/app_colors.dart';
import 'package:nebosh_idip/data/content.dart';
import 'package:nebosh_idip/data/models.dart';
import 'package:nebosh_idip/shared/widgets/glass_card.dart';
import 'package:nebosh_idip/shared/widgets/animated_list_item.dart';

class ProjectsScreen extends StatefulWidget {
  const ProjectsScreen({super.key});

  @override
  State<ProjectsScreen> createState() => _ProjectsScreenState();
}

class _ProjectsScreenState extends State<ProjectsScreen> {
  String _filter = 'All';
  final Set<String> _expandedIds = {};

  List<Project> get _filtered => AppContent.filterProjects(difficulty: _filter);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back_rounded), onPressed: () => context.pop()),
        title: Text('Build Real Projects', style: GoogleFonts.outfit(fontWeight: FontWeight.w700)),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: ['All', 'Beginner', 'Intermediate', 'Advanced'].map((d) {
                final isSelected = d == _filter;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(d),
                    selected: isSelected,
                    onSelected: (_) => setState(() => _filter = d),
                    selectedColor: theme.colorScheme.primary.withValues(alpha: 0.15),
                    checkmarkColor: theme.colorScheme.primary,
                    labelStyle: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                      color: isSelected ? theme.colorScheme.primary : theme.colorScheme.onSurface.withValues(alpha: 0.7),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
              itemCount: _filtered.length,
              itemBuilder: (context, index) {
                final project = _filtered[index];
                final isExpanded = _expandedIds.contains(project.id);

                final diffColor = project.difficulty == 'Advanced'
                    ? AppColors.error
                    : project.difficulty == 'Intermediate'
                        ? AppColors.accentGold
                        : AppColors.success;

                return AnimatedListItem(
                  index: index,
                  child: GlassCard(
                    onTap: () => setState(() {
                      if (isExpanded) {
                        _expandedIds.remove(project.id);
                      } else {
                        _expandedIds.add(project.id);
                      }
                    }),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                project.title,
                                style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w600),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: diffColor.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                project.difficulty,
                                style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w600, color: diffColor),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          project.description,
                          style: GoogleFonts.inter(fontSize: 13, height: 1.5, color: theme.colorScheme.onSurface.withValues(alpha: 0.7)),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Icon(Icons.timer_outlined, size: 14, color: theme.colorScheme.onSurface.withValues(alpha: 0.5)),
                            const SizedBox(width: 4),
                            Text(project.estimatedTime, style: GoogleFonts.inter(fontSize: 11, color: theme.colorScheme.onSurface.withValues(alpha: 0.5))),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 6,
                          runSpacing: 4,
                          children: project.skills.map((s) => Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.primary.withValues(alpha: 0.08),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(s, style: GoogleFonts.inter(fontSize: 10, color: theme.colorScheme.primary)),
                          )).toList(),
                        ),
                        AnimatedCrossFade(
                          firstChild: const SizedBox.shrink(),
                          secondChild: Padding(
                            padding: const EdgeInsets.only(top: 16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Divider(color: theme.colorScheme.onSurface.withValues(alpha: 0.1)),
                                const SizedBox(height: 8),
                                Text('Project Steps', style: GoogleFonts.outfit(fontSize: 15, fontWeight: FontWeight.w600)),
                                const SizedBox(height: 12),
                                ...project.steps.map((step) => Padding(
                                  padding: const EdgeInsets.only(bottom: 12),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        width: 28,
                                        height: 28,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: theme.colorScheme.primary.withValues(alpha: 0.12),
                                        ),
                                        child: Center(
                                          child: Text(
                                            '${step.number}',
                                            style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: theme.colorScheme.primary),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(step.title, style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w600)),
                                            const SizedBox(height: 4),
                                            Text(
                                              step.content,
                                              style: GoogleFonts.inter(fontSize: 12, height: 1.6, color: theme.colorScheme.onSurface.withValues(alpha: 0.7)),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                )),
                              ],
                            ),
                          ),
                          crossFadeState: isExpanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
                          duration: const Duration(milliseconds: 300),
                        ),
                        // Expand/collapse hint
                        Center(
                          child: Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: AnimatedRotation(
                              turns: isExpanded ? 0.5 : 0,
                              duration: const Duration(milliseconds: 200),
                              child: Icon(Icons.expand_more_rounded, color: theme.colorScheme.primary, size: 22),
                            ),
                          ),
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
