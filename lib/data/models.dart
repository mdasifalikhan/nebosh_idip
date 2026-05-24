// Data models for the NEBOSH iDiP app

class NeboshModule {
  final String id;
  final String title;
  final String description;
  final String icon;
  final int lessonCount;
  final List<Lesson> lessons;

  const NeboshModule({
    required this.id,
    required this.title,
    required this.description,
    this.icon = '📘',
    required this.lessonCount,
    this.lessons = const [],
  });
}

class Lesson {
  final String id;
  final String moduleId;
  final String title;
  final String content;
  final int order;
  final int readTimeMinutes;

  const Lesson({
    required this.id,
    required this.moduleId,
    required this.title,
    required this.content,
    required this.order,
    this.readTimeMinutes = 10,
  });
}

class Quiz {
  final String id;
  final String moduleId;
  final String moduleName;
  final String difficulty;
  final List<QuizQuestion> questions;

  const Quiz({
    required this.id,
    required this.moduleId,
    required this.moduleName,
    required this.difficulty,
    required this.questions,
  });
}

class QuizQuestion {
  final String id;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  const QuizQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });
}

class InterviewQuestion {
  final String id;
  final String question;
  final String answer;
  final String category;
  final String difficulty;
  final List<String> tags;

  const InterviewQuestion({
    required this.id,
    required this.question,
    required this.answer,
    required this.category,
    required this.difficulty,
    this.tags = const [],
  });
}

class Project {
  final String id;
  final String title;
  final String description;
  final String difficulty;
  final List<String> skills;
  final String estimatedTime;
  final List<ProjectStep> steps;

  const Project({
    required this.id,
    required this.title,
    required this.description,
    required this.difficulty,
    required this.skills,
    required this.estimatedTime,
    required this.steps,
  });
}

class ProjectStep {
  final int number;
  final String title;
  final String content;

  const ProjectStep({
    required this.number,
    required this.title,
    required this.content,
  });
}

class ResourceItem {
  final String title;
  final String description;
  final String url;
  final String icon;
  final String category;

  const ResourceItem({
    required this.title,
    required this.description,
    required this.url,
    required this.icon,
    required this.category,
  });
}

class SearchResult {
  final String id;
  final String title;
  final String subtitle;
  final String type; // 'module', 'lesson', 'quiz'
  final String route;

  const SearchResult({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.type,
    required this.route,
  });
}

class Bookmark {
  final String lessonId;
  final String lessonTitle;
  final String moduleName;
  final DateTime dateBookmarked;

  const Bookmark({
    required this.lessonId,
    required this.lessonTitle,
    required this.moduleName,
    required this.dateBookmarked,
  });
}
