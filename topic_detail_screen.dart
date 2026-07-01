import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/models/content_models.dart';
import '../../core/theme/app_theme.dart';
import '../../providers/progress_provider.dart';
import '../widgets/shared_widgets.dart';
import 'lesson_screen.dart';
import 'quiz_screen.dart';

class TopicDetailScreen extends StatelessWidget {
  final Topic topic;
  const TopicDetailScreen({super.key, required this.topic});

  @override
  Widget build(BuildContext context) {
    final progress = context.watch<ProgressProvider>();

    if (!topic.isFullyBuilt) {
      return Scaffold(
        appBar: AppBar(title: Text(topic.title)),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.construction, size: 48, color: AppColors.textSecondary),
                const SizedBox(height: 16),
                Text('${topic.title} content is coming soon',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                const SizedBox(height: 8),
                Text(topic.summary,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: AppColors.textSecondary)),
                const SizedBox(height: 4),
                const Text(
                  'This topic is fully wired into the curriculum — add lessons '
                  'to lib/data/curriculum.dart using the Git or Python topic as a template.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColors.textSecondary, fontSize: 11),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final lessonsDone = topic.lessons.where((l) => progress.isLessonComplete(l.id)).length;
    final allLessonsDone = lessonsDone == topic.lessons.length;
    final topicComplete = progress.isTopicComplete(topic.id);

    return Scaffold(
      appBar: AppBar(title: Text(topic.title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Wrap(spacing: 8, children: [
            Chip(label: Text(topic.level.name.toUpperCase())),
            Chip(label: Text(topic.category.label)),
            if (topicComplete) const Chip(label: Text('COMPLETE'), backgroundColor: AppColors.success),
          ]),
          const SizedBox(height: 16),

          _infoBlock('What it is', topic.whatItIs),
          _infoBlock('Why it matters', topic.whyItMatters),
          _infoBlock('How it works', topic.howItWorks),
          _bulletBlock('Real-world examples', topic.realWorldExamples),
          _bulletBlock('AI use cases', topic.aiUseCases),
          _bulletBlock('Common mistakes', topic.commonMistakes),

          const SizedBox(height: 8),
          SectionHeader(title: 'Lessons', subtitle: '$lessonsDone / ${topic.lessons.length} complete'),
          ...topic.lessons.map((lesson) {
            final done = progress.isLessonComplete(lesson.id);
            return Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: Icon(done ? Icons.check_circle : Icons.play_circle_outline,
                    color: done ? AppColors.success : AppColors.primary),
                title: Text(lesson.title),
                subtitle: Text('+${lesson.xp} XP'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => LessonScreen(topic: topic, lesson: lesson)),
                ),
              ),
            );
          }),

          if (topic.quiz.isNotEmpty) ...[
            const SizedBox(height: 8),
            SectionHeader(title: 'Quiz', subtitle: 'Test what you learned'),
            Card(
              child: ListTile(
                leading: const Icon(Icons.quiz, color: AppColors.primaryAlt),
                title: const Text('Take the quiz'),
                subtitle: Text('${topic.quiz.length} questions'),
                trailing: const Icon(Icons.chevron_right),
                enabled: allLessonsDone,
                onTap: allLessonsDone
                    ? () => Navigator.push(context,
                        MaterialPageRoute(builder: (_) => QuizScreen(topic: topic)))
                    : null,
              ),
            ),
            if (!allLessonsDone)
              const Padding(
                padding: EdgeInsets.only(top: 6),
                child: Text('Complete all lessons to unlock the quiz',
                    style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
              ),
          ],

          const SizedBox(height: 20),
          SectionHeader(title: 'Mini Project'),
          Text(topic.miniProjectPrompt, style: const TextStyle(color: AppColors.textSecondary)),

          const SizedBox(height: 20),
          SectionHeader(title: 'Final Project (unlocks next topic)'),
          Text(topic.finalProjectPrompt, style: const TextStyle(color: AppColors.textSecondary)),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: topicComplete
                  ? null
                  : () async {
                      await context.read<ProgressProvider>().completeTopic(topic);
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Topic complete! Next topic unlocked. 🎉')),
                        );
                      }
                    },
              child: Text(topicComplete ? 'Completed ✓' : 'Mark Final Project Complete'),
            ),
          ),

          if (topic.resources.isNotEmpty) ...[
            const SizedBox(height: 20),
            SectionHeader(title: 'Resources'),
            ...topic.resources.map((r) => Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Text('• ${r.title}', style: const TextStyle(color: AppColors.primaryAlt)),
                )),
          ],
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _infoBlock(String title, String body) {
    if (body.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
          const SizedBox(height: 4),
          Text(body, style: const TextStyle(color: AppColors.textSecondary, height: 1.4)),
        ],
      ),
    );
  }

  Widget _bulletBlock(String title, List<String> items) {
    if (items.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
          const SizedBox(height: 6),
          ...items.map((e) => Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text('•  $e', style: const TextStyle(color: AppColors.textSecondary, height: 1.4)),
              )),
        ],
      ),
    );
  }
}
