import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/models/content_models.dart';
import '../../data/curriculum.dart';
import '../../providers/progress_provider.dart';
import '../widgets/shared_widgets.dart';
import 'topic_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final progress = context.watch<ProgressProvider>();
    final results = _query.isEmpty
        ? allTopics
        : allTopics
            .where((t) =>
                t.title.toLowerCase().contains(_query.toLowerCase()) ||
                t.summary.toLowerCase().contains(_query.toLowerCase()) ||
                t.category.label.toLowerCase().contains(_query.toLowerCase()))
            .toList();

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          autofocus: false,
          decoration: const InputDecoration(
            hintText: 'Search topics (e.g. "Docker", "RAG", "Flutter")',
            border: InputBorder.none,
          ),
          onChanged: (v) => setState(() => _query = v),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: results.length,
        itemBuilder: (context, i) {
          final topic = results[i];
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
