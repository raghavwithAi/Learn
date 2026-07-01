import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/models/content_models.dart';
import '../../core/theme/app_theme.dart';
import '../../providers/progress_provider.dart';

class QuizScreen extends StatefulWidget {
  final Topic topic;
  const QuizScreen({super.key, required this.topic});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _index = 0;
  int _correct = 0;
  int? _selected;
  bool _answered = false;

  QuizQuestion get _q => widget.topic.quiz[_index];

  void _select(int i) {
    if (_answered) return;
    setState(() {
      _selected = i;
      _answered = true;
      if (i == _q.correctIndex) _correct++;
    });
  }

  void _next() {
    if (_index < widget.topic.quiz.length - 1) {
      setState(() {
        _index++;
        _selected = null;
        _answered = false;
      });
    } else {
      context.read<ProgressProvider>().completeQuiz(widget.topic, _correct);
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => AlertDialog(
          backgroundColor: AppColors.surface,
          title: const Text('Quiz complete! 🎉'),
          content: Text('You got $_correct / ${widget.topic.quiz.length} correct.\n'
              '+${_correct * 5} XP earned.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // close dialog
                Navigator.pop(context); // back to topic
              },
              child: const Text('Done'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${widget.topic.title} Quiz')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LinearProgressIndicator(value: (_index + 1) / widget.topic.quiz.length),
            const SizedBox(height: 8),
            Text('Question ${_index + 1} of ${widget.topic.quiz.length}',
                style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
            const SizedBox(height: 20),
            Text(_q.question, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: _q.options.length,
                itemBuilder: (context, i) {
                  Color? color;
                  if (_answered) {
                    if (i == _q.correctIndex) {
                      color = AppColors.success;
                    } else if (i == _selected) {
                      color = Colors.redAccent;
                    }
                  }
                  return Card(
                    color: color?.withOpacity(0.15) ?? AppColors.surface,
                    margin: const EdgeInsets.only(bottom: 10),
                    child: ListTile(
                      onTap: () => _select(i),
                      title: Text(_q.options[i]),
                      trailing: _answered && (i == _q.correctIndex || i == _selected)
                          ? Icon(i == _q.correctIndex ? Icons.check_circle : Icons.cancel, color: color)
                          : null,
                    ),
                  );
                },
              ),
            ),
            if (_answered) ...[
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.surfaceHigh,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(_q.explanation, style: const TextStyle(color: AppColors.textSecondary)),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _next,
                  child: Text(_index < widget.topic.quiz.length - 1 ? 'Next Question' : 'Finish Quiz'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
