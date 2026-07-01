import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../data/curriculum.dart';
import '../../providers/progress_provider.dart';
import '../widgets/shared_widgets.dart';
import 'path_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final progress = context.watch<ProgressProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Learn', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(child: StreakBadge(streak: progress.streak)),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          XpProgressBar(level: progress.level, progress: progress.levelProgress, xp: progress.xp),
          const SizedBox(height: 24),
          const SectionHeader(
            title: 'Your Learning Paths',
            subtitle: 'From Computer Basics to AI Startup Founder',
          ),
          ...learningPaths.map((path) {
            final done = path.topics.where((t) => progress.isTopicComplete(t.id)).length;
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                contentPadding: const EdgeInsets.all(14),
                title: Text(path.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text('$done / ${path.topics.length} topics · ${path.description}',
                      style: const TextStyle(color: AppColors.textSecondary, fontSize: 12.5)),
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => PathDetailScreen(path: path)),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
