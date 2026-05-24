import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebosh_idip/core/theme/app_colors.dart';
import 'package:nebosh_idip/providers/providers.dart';
import 'package:nebosh_idip/shared/widgets/glass_card.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final query = ref.watch(searchQueryProvider);
    final results = ref.watch(searchResultsProvider);
    final recentSearches = ref.watch(recentSearchesProvider);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back_rounded), onPressed: () => context.pop()),
        title: TextField(
          controller: _controller,
          autofocus: true,
          style: GoogleFonts.inter(fontSize: 15),
          decoration: InputDecoration(
            hintText: 'Search modules, lessons, quizzes...',
            hintStyle: GoogleFonts.inter(fontSize: 15, color: theme.colorScheme.onSurface.withValues(alpha: 0.4)),
            border: InputBorder.none,
          ),
          onChanged: (value) => ref.read(searchQueryProvider.notifier).state = value,
          onSubmitted: (value) {
            if (value.trim().isNotEmpty) {
              ref.read(recentSearchesProvider.notifier).addSearch(value.trim());
            }
          },
        ),
        actions: [
          if (query.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.clear_rounded),
              onPressed: () {
                _controller.clear();
                ref.read(searchQueryProvider.notifier).state = '';
              },
            ),
        ],
      ),
      body: query.isEmpty
          ? _buildRecentSearches(theme, recentSearches, ref)
          : results.isEmpty
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.search_off_rounded, size: 56, color: theme.colorScheme.onSurface.withValues(alpha: 0.2)),
                      const SizedBox(height: 16),
                      Text('No results found', style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 4),
                      Text('Try a different search term', style: GoogleFonts.inter(fontSize: 13, color: theme.colorScheme.onSurface.withValues(alpha: 0.5))),
                    ],
                  ),
                )
              : ListView.builder(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                  itemCount: results.length,
                  itemBuilder: (context, index) {
                    final r = results[index];
                    final typeColor = switch (r.type) {
                      'Module' => AppColors.primary,
                      'Quiz' => AppColors.accent,
                      'Lesson' => AppColors.accentGold,
                      _ => AppColors.secondary,
                    };

                    return GlassCard(
                      onTap: () {
                        ref.read(recentSearchesProvider.notifier).addSearch(query);
                        context.push(r.route);
                      },
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: typeColor.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(r.type, style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w600, color: typeColor)),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(r.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w600)),
                                Text(r.subtitle, maxLines: 1, overflow: TextOverflow.ellipsis, style: GoogleFonts.inter(fontSize: 11, color: theme.colorScheme.onSurface.withValues(alpha: 0.5))),
                              ],
                            ),
                          ),
                          Icon(Icons.arrow_forward_ios_rounded, size: 14, color: theme.colorScheme.onSurface.withValues(alpha: 0.3)),
                        ],
                      ),
                    );
                  },
                ),
    );
  }

  Widget _buildRecentSearches(ThemeData theme, List<String> searches, WidgetRef ref) {
    if (searches.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.search_rounded, size: 56, color: theme.colorScheme.onSurface.withValues(alpha: 0.15)),
            const SizedBox(height: 16),
            Text('Search for anything', style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 4),
            Text('Modules, lessons, quizzes, and more', style: GoogleFonts.inter(fontSize: 13, color: theme.colorScheme.onSurface.withValues(alpha: 0.5))),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Recent Searches', style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w600)),
              TextButton(
                onPressed: () => ref.read(recentSearchesProvider.notifier).clearAll(),
                child: Text('Clear All', style: GoogleFonts.inter(fontSize: 12)),
              ),
            ],
          ),
          ...searches.map((s) => ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.history_rounded, size: 20, color: theme.colorScheme.onSurface.withValues(alpha: 0.4)),
            title: Text(s, style: GoogleFonts.inter(fontSize: 14)),
            trailing: IconButton(
              icon: Icon(Icons.close_rounded, size: 18, color: theme.colorScheme.onSurface.withValues(alpha: 0.3)),
              onPressed: () => ref.read(recentSearchesProvider.notifier).remove(s),
            ),
            onTap: () {
              _controller.text = s;
              ref.read(searchQueryProvider.notifier).state = s;
            },
          )),
        ],
      ),
    );
  }
}
