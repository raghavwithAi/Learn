import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/models/progress_models.dart';
import '../../core/theme/app_theme.dart';
import '../../data/curriculum.dart';
import '../../providers/progress_provider.dart';
import '../widgets/shared_widgets.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final progress = context.watch<ProgressProvider>();
    final completedTopics = allTopics.where((t) => progress.isTopicComplete(t.id)).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          XpProgressBar(level: progress.level, progress: progress.levelProgress, xp: progress.xp),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(child: _statCard('Streak', '${progress.streak} days', Icons.local_fire_department, AppColors.warning)),
              const SizedBox(width: 12),
              Expanded(child: _statCard('Topics done', '${completedTopics.length}', Icons.check_circle, AppColors.success)),
            ],
          ),
          const SizedBox(height: 24),

          const SectionHeader(title: 'Achievements'),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 2.4,
            children: allAchievements.map((a) {
              final unlocked = progress.progress.unlockedAchievementIds.contains(a.id);
              return Card(
                color: unlocked ? AppColors.surfaceHigh : AppColors.surface,
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    children: [
                      Icon(unlocked ? Icons.emoji_events : Icons.lock_outline,
                          color: unlocked ? AppColors.warning : AppColors.textSecondary, size: 22),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(a.title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12.5)),
                            Text(a.description,
                                style: const TextStyle(color: AppColors.textSecondary, fontSize: 10.5),
                                maxLines: 2, overflow: TextOverflow.ellipsis),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 24),
          const SectionHeader(title: 'Certificates'),
          if (completedTopics.isEmpty)
            const Text('Complete a topic\'s final project to earn your first certificate.',
                style: TextStyle(color: AppColors.textSecondary))
          else
            ...completedTopics.map((t) => Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: const Icon(Icons.workspace_premium, color: AppColors.primaryAlt),
                    title: Text('${t.title} — Certificate of Completion'),
                    subtitle: const Text('Tap to view / share'),
                    onTap: () => _showCertificate(context, t.title),
                  ),
                )),

          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _statCard(String label, String value, IconData icon, Color color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color),
            const SizedBox(height: 8),
            Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
            Text(label, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  void _showCertificate(BuildContext context, String topicTitle) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: AppColors.surface,
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.workspace_premium, color: AppColors.warning, size: 48),
              const SizedBox(height: 16),
              const Text('Certificate of Completion', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              const SizedBox(height: 8),
              Text(topicTitle, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('Issued by Learn', style: TextStyle(color: AppColors.textSecondary)),
            ],
          ),
        ),
      ),
    );
  }
}
