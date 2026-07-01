import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/models/content_models.dart';
import '../../providers/progress_provider.dart';
import '../widgets/shared_widgets.dart';
import 'topic_detail_screen.dart';

class PathDetailScreen extends StatelessWidget {
  final LearningPath path;
  const PathDetailScreen({super.key, required this.path});

  @override
  Widget build(BuildContext context) {
    final progress = context.watch<ProgressProvider>();

    return Scaffold(
      appBar: AppBar(title: Text(path.title)),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: path.topics.length,
        itemBuilder: (context, i) {
          final topic = path.topics[i];
          return TopicCard(
            topic: topic,
            isUnlocked: progress.isTopicUnlocked(topic),
            isComplete: progress.isTopicComplete(topic.id),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => TopicDetailScreen(topic: topic)),
            ),
          );
        },
      ),
    );
  }
}
