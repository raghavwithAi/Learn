/// ============================================================
/// CORE CONTENT MODELS
/// ------------------------------------------------------------
/// "Model" = a Dart class that describes the *shape* of your data
/// (like a blueprint). These mirror what you'd store in a database.
/// ============================================================

enum SkillLevel { beginner, intermediate, advanced }

enum PathCategory {
  foundations, // Computer Basics, Internet, Terminal, Git, GitHub, VS Code
  aiTools, // ChatGPT, Claude, Gemini, Google AI Studio, Prompt Engineering
  languages, // Python, JS, TS, HTML, CSS, SQL, Kotlin, Dart
  backend, // Node.js, Express, FastAPI, APIs, JSON, PostgreSQL, Redis
  mobile, // Flutter, Dart, Android Studio, Firebase
  aiAgents, // RAG, Vector DBs, MCP, LangGraph, CrewAI, AI Agents, Automation
  devOps, // Docker, Linux, Cloud Deployment, System Design, Testing
  vibeCoding, // Cursor, Windsurf, Lovable, Bolt, Replit, Claude Code, Genspark, Antigravity, n8n
  design, // UI/UX, Figma, Notion
  startup, // SaaS, Startup Fundamentals
}

extension PathCategoryLabel on PathCategory {
  String get label {
    switch (this) {
      case PathCategory.foundations:
        return 'Foundations';
      case PathCategory.aiTools:
        return 'AI Tools & Prompting';
      case PathCategory.languages:
        return 'Programming Languages';
      case PathCategory.backend:
        return 'Backend & APIs';
      case PathCategory.mobile:
        return 'Mobile Development';
      case PathCategory.aiAgents:
        return 'AI Agents & RAG';
      case PathCategory.devOps:
        return 'DevOps & System Design';
      case PathCategory.vibeCoding:
        return 'Vibe Coding & AI IDEs';
      case PathCategory.design:
        return 'Design & Product';
      case PathCategory.startup:
        return 'Startup & SaaS';
    }
  }
}

/// A single quiz question. `correctIndex` points into `options`.
class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation; // shown after answering — reinforces the "why"

  const QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });
}

/// One bite-sized lesson inside a Topic. Content is Markdown so it can
/// contain headings, bold text, and ```code blocks``` that render nicely.
class Lesson {
  final String id;
  final String title;
  final String markdownContent;
  final String? codeExample;
  final String? codeLanguage; // e.g. "python", "dart" — for syntax display
  final int xp;

  const Lesson({
    required this.id,
    required this.title,
    required this.markdownContent,
    this.codeExample,
    this.codeLanguage,
    this.xp = 10,
  });
}

/// A Topic = one item in the curriculum (e.g. "Git", "Prompt Engineering").
/// This is the big structured unit: What/Why/How + lessons + quiz + project.
class Topic {
  final String id;
  final String title;
  final PathCategory category;
  final SkillLevel level;
  final String iconName; // maps to a Lucide/Material icon in the UI layer
  final String summary; // one-liner shown on cards

  final String whatItIs;
  final String whyItMatters;
  final String howItWorks;
  final List<String> realWorldExamples;
  final List<String> aiUseCases;
  final List<String> commonMistakes;
  final List<ResourceLink> resources;

  final List<Lesson> lessons;
  final List<QuizQuestion> quiz;

  final String miniProjectPrompt;
  final String finalProjectPrompt; // must be completed to unlock next topic

  final List<String> prerequisiteTopicIds;

  const Topic({
    required this.id,
    required this.title,
    required this.category,
    required this.level,
    required this.iconName,
    required this.summary,
    this.whatItIs = '',
    this.whyItMatters = '',
    this.howItWorks = '',
    this.realWorldExamples = const [],
    this.aiUseCases = const [],
    this.commonMistakes = const [],
    this.resources = const [],
    this.lessons = const [],
    this.quiz = const [],
    this.miniProjectPrompt = '',
    this.finalProjectPrompt = '',
    this.prerequisiteTopicIds = const [],
  });

  int get totalXp =>
      lessons.fold(0, (sum, l) => sum + l.xp) + (quiz.isNotEmpty ? 20 : 0) + 30;

  /// Whether this topic has full lesson content yet, or is still a
  /// placeholder in the curriculum map (see data/curriculum.dart).
  bool get isFullyBuilt => lessons.isNotEmpty;
}

class ResourceLink {
  final String title;
  final String url;
  const ResourceLink(this.title, this.url);
}

/// A LearningPath groups Topics into an ordered curriculum
/// (e.g. "Path 1: Foundations" before "Path 6: AI Agents").
class LearningPath {
  final String id;
  final String title;
  final String description;
  final PathCategory category;
  final List<Topic> topics;

  const LearningPath({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.topics,
  });
}
