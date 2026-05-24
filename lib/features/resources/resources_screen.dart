import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:nebosh_idip/core/theme/app_colors.dart';
import 'package:nebosh_idip/data/content.dart';
import 'package:nebosh_idip/shared/widgets/glass_card.dart';
import 'package:nebosh_idip/shared/widgets/animated_list_item.dart';

class ResourcesScreen extends StatelessWidget {
  const ResourcesScreen({super.key});

  static const _categories = [
    'Official Documentation',
    'Recommended Tools',
    'Study Materials',
    'Professional Bodies',
  ];

  static const _categoryIcons = <String, IconData>{
    'Official Documentation': Icons.description_rounded,
    'Recommended Tools': Icons.build_rounded,
    'Study Materials': Icons.menu_book_rounded,
    'Professional Bodies': Icons.groups_rounded,
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    int animIdx = 0;

    final categoryColors = <String, Color>{
      'Official Documentation': AppColors.primary,
      'Recommended Tools': AppColors.accent,
      'Study Materials': AppColors.accentGold,
      'Professional Bodies': AppColors.secondary,
    };

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back_rounded), onPressed: () => context.pop()),
        title: Text('Resources & Tools', style: GoogleFonts.outfit(fontWeight: FontWeight.w700)),
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
        children: [
          for (final category in _categories) ...[
            AnimatedListItem(
              index: animIdx++,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Row(
                  children: [
                    Icon(_categoryIcons[category] ?? Icons.link_rounded, size: 20, color: categoryColors[category]),
                    const SizedBox(width: 8),
                    Text(
                      category,
                      style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w700, color: theme.colorScheme.onSurface),
                    ),
                  ],
                ),
              ),
            ),
            for (final r in AppContent.getResourcesByCategory(category))
              AnimatedListItem(
                index: animIdx++,
                child: GlassCard(
                  onTap: () async {
                    final uri = Uri.parse(r.url);
                    if (await canLaunchUrl(uri)) {
                      await launchUrl(uri, mode: LaunchMode.externalApplication);
                    }
                  },
                  child: Row(
                    children: [
                      Text(r.icon, style: const TextStyle(fontSize: 24)),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(r.title, style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w600)),
                            const SizedBox(height: 2),
                            Text(
                              r.description,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.inter(fontSize: 12, color: theme.colorScheme.onSurface.withValues(alpha: 0.6)),
                            ),
                          ],
                        ),
                      ),
                      Icon(Icons.open_in_new_rounded, size: 16, color: theme.colorScheme.primary.withValues(alpha: 0.6)),
                    ],
                  ),
                ),
              ),
          ],
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}
