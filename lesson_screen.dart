import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:provider/provider.dart';
import '../../core/models/content_models.dart';
import '../../core/theme/app_theme.dart';
import '../../providers/progress_provider.dart';

class LessonScreen extends StatelessWidget {
  final Topic topic;
  final Lesson lesson;
  const LessonScreen({super.key, required this.topic, required this.lesson});

  @override
  Widget build(BuildContext context) {
    final progress = context.watch<ProgressProvider>();
    final done = progress.isLessonComplete(lesson.id);

    return Scaffold(
      appBar: AppBar(title: Text(lesson.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  MarkdownBody(data: lesson.markdownContent),
                  if (lesson.codeExample != null) ...[
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceHigh,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        lesson.codeExample!.trim(),
                        style: const TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 13,
                          color: AppColors.primaryAlt,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 24),
                ],
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: done
                    ? null
                    : () async {
                        await context.read<ProgressProvider>().completeLesson(lesson);
                        if (context.mounted) Navigator.pop(context);
                      },
                child: Text(done ? 'Completed ✓' : 'Mark Complete (+${lesson.xp} XP)'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
