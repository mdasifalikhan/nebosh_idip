import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:nebosh_idip/core/constants/app_constants.dart';
import 'package:nebosh_idip/data/content.dart';
import 'package:nebosh_idip/data/models.dart';

// ---- Content Provider ----

final contentProvider = Provider<AppContent>((ref) => AppContent());

final quizByIdProvider = Provider.family<Quiz?, String>((ref, id) {
  return AppContent.getQuizById(id);
});

// ---- Progress Provider (Hive-backed) ----

class ProgressState {
  final int quizzesTaken;
  final double averageScore;
  final Map<String, double> bestScores;
  final Set<String> completedLessons;

  const ProgressState({
    this.quizzesTaken = 0,
    this.averageScore = 0,
    this.bestScores = const {},
    this.completedLessons = const {},
  });

  ProgressState copyWith({
    int? quizzesTaken,
    double? averageScore,
    Map<String, double>? bestScores,
    Set<String>? completedLessons,
  }) {
    return ProgressState(
      quizzesTaken: quizzesTaken ?? this.quizzesTaken,
      averageScore: averageScore ?? this.averageScore,
      bestScores: bestScores ?? this.bestScores,
      completedLessons: completedLessons ?? this.completedLessons,
    );
  }
}

class ProgressNotifier extends StateNotifier<ProgressState> {
  ProgressNotifier() : super(_loadFromHive());

  static ProgressState _loadFromHive() {
    final box = Hive.box(AppConstants.hiveBoxProgress);
    final quizzesTaken = box.get('quizzesTaken', defaultValue: 0) as int;
    final averageScore = box.get('averageScore', defaultValue: 0.0) as double;
    final bestScoresRaw = box.get('bestScores', defaultValue: <dynamic, dynamic>{});
    final completedRaw = box.get('completedLessons', defaultValue: <dynamic>[]);

    final bestScores = <String, double>{};
    if (bestScoresRaw is Map) {
      for (final entry in bestScoresRaw.entries) {
        bestScores[entry.key.toString()] = (entry.value as num).toDouble();
      }
    }

    final completedLessons = <String>{};
    if (completedRaw is List) {
      for (final item in completedRaw) {
        completedLessons.add(item.toString());
      }
    }

    return ProgressState(
      quizzesTaken: quizzesTaken,
      averageScore: averageScore,
      bestScores: bestScores,
      completedLessons: completedLessons,
    );
  }

  void _saveToHive() {
    final box = Hive.box(AppConstants.hiveBoxProgress);
    box.put('quizzesTaken', state.quizzesTaken);
    box.put('averageScore', state.averageScore);
    box.put('bestScores', state.bestScores);
    box.put('completedLessons', state.completedLessons.toList());
  }

  void recordQuizScore(String quizId, double scorePercentage) {
    final currentBest = state.bestScores[quizId];
    final newBestScores = Map<String, double>.from(state.bestScores);

    if (currentBest == null || scorePercentage > currentBest) {
      newBestScores[quizId] = scorePercentage;
    }

    final newQuizzesTaken = state.quizzesTaken + 1;
    final totalScore =
        state.averageScore * state.quizzesTaken + scorePercentage;
    final newAverage = totalScore / newQuizzesTaken;

    state = state.copyWith(
      quizzesTaken: newQuizzesTaken,
      averageScore: newAverage,
      bestScores: newBestScores,
    );
    _saveToHive();
  }

  void completeLesson(String lessonId) {
    final newSet = Set<String>.from(state.completedLessons)..add(lessonId);
    state = state.copyWith(completedLessons: newSet);
    _saveToHive();
  }

  void resetProgress() {
    state = const ProgressState();
    final box = Hive.box(AppConstants.hiveBoxProgress);
    box.clear();
  }
}

final progressProvider =
    StateNotifierProvider<ProgressNotifier, ProgressState>((ref) {
  return ProgressNotifier();
});

// ---- Bookmark Provider (Hive-backed) ----

class BookmarkNotifier extends StateNotifier<List<Bookmark>> {
  BookmarkNotifier() : super(_loadFromHive());

  static List<Bookmark> _loadFromHive() {
    final box = Hive.box(AppConstants.hiveBoxBookmarks);
    final raw = box.get('bookmarks', defaultValue: <dynamic>[]);
    if (raw is! List) return [];

    return raw.map<Bookmark?>((item) {
      if (item is! Map) return null;
      try {
        return Bookmark(
          lessonId: item['lessonId']?.toString() ?? '',
          lessonTitle: item['lessonTitle']?.toString() ?? '',
          moduleName: item['moduleName']?.toString() ?? '',
          dateBookmarked: DateTime.tryParse(
                item['dateBookmarked']?.toString() ?? '',
              ) ??
              DateTime.now(),
        );
      } catch (_) {
        return null;
      }
    }).whereType<Bookmark>().toList();
  }

  void _saveToHive() {
    final box = Hive.box(AppConstants.hiveBoxBookmarks);
    box.put(
      'bookmarks',
      state
          .map((b) => {
                'lessonId': b.lessonId,
                'lessonTitle': b.lessonTitle,
                'moduleName': b.moduleName,
                'dateBookmarked': b.dateBookmarked.toIso8601String(),
              })
          .toList(),
    );
  }

  void addBookmark(Bookmark bookmark) {
    if (!state.any((b) => b.lessonId == bookmark.lessonId)) {
      state = [...state, bookmark];
      _saveToHive();
    }
  }

  void removeBookmark(String lessonId) {
    state = state.where((b) => b.lessonId != lessonId).toList();
    _saveToHive();
  }

  void clearAll() {
    state = [];
    Hive.box(AppConstants.hiveBoxBookmarks).clear();
  }

  bool isBookmarked(String lessonId) {
    return state.any((b) => b.lessonId == lessonId);
  }
}

final bookmarkProvider =
    StateNotifierProvider<BookmarkNotifier, List<Bookmark>>((ref) {
  return BookmarkNotifier();
});

// ---- Search Provider ----

final searchQueryProvider = StateProvider<String>((ref) => '');

final searchResultsProvider = Provider<List<SearchResult>>((ref) {
  final query = ref.watch(searchQueryProvider);
  return AppContent.search(query);
});

// ---- Recent Searches Provider (Hive-backed) ----

class RecentSearchesNotifier extends StateNotifier<List<String>> {
  RecentSearchesNotifier() : super(_loadFromHive());

  static List<String> _loadFromHive() {
    final box = Hive.box(AppConstants.hiveBoxSettings);
    final raw = box.get('recentSearches', defaultValue: <dynamic>[]);
    if (raw is! List) return [];
    return raw.map((e) => e.toString()).toList();
  }

  void _saveToHive() {
    final box = Hive.box(AppConstants.hiveBoxSettings);
    box.put('recentSearches', state);
  }

  void addSearch(String query) {
    if (query.trim().isEmpty) return;
    final updated = [query, ...state.where((s) => s != query)];
    state = updated.take(10).toList();
    _saveToHive();
  }

  void clearAll() {
    state = [];
    _saveToHive();
  }

  void remove(String query) {
    state = state.where((s) => s != query).toList();
    _saveToHive();
  }
}

final recentSearchesProvider =
    StateNotifierProvider<RecentSearchesNotifier, List<String>>((ref) {
  return RecentSearchesNotifier();
});
