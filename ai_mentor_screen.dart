import 'package:flutter/material.dart';
import '../../core/services/ai_mentor_service.dart';
import '../../core/theme/app_theme.dart';

class _ChatMessage {
  final String text;
  final bool fromUser;
  _ChatMessage(this.text, this.fromUser);
}

/// The AI Mentor: explains concepts, reviews code, and recommends next
/// lessons. Wired to call a backend (see ai_mentor_service.dart) that
/// proxies to Claude — never call Claude directly from the phone with a
/// hardcoded key.
class AiMentorScreen extends StatefulWidget {
  const AiMentorScreen({super.key});

  @override
  State<AiMentorScreen> createState() => _AiMentorScreenState();
}

class _AiMentorScreenState extends State<AiMentorScreen> {
  final _service = AiMentorService();
  final _controller = TextEditingController();
  final List<_ChatMessage> _messages = [
    _ChatMessage(
        "Hi! I'm your AI Mentor. Ask me to explain a concept, review your "
        "code, or build you a personalized roadmap. What are you working on?",
        false),
  ];
  String _mode = 'explain';
  bool _loading = false;

  Future<void> _send() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _messages.add(_ChatMessage(text, true));
      _loading = true;
      _controller.clear();
    });
    final reply = await _service.ask(userMessage: text, mode: _mode);
    setState(() {
      _messages.add(_ChatMessage(reply, false));
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AI Mentor')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _modeChip('explain', 'Explain'),
                  _modeChip('review_code', 'Review Code'),
                  _modeChip('roadmap', 'Roadmap'),
                  _modeChip('next_lesson', 'Next Lesson'),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length + (_loading ? 1 : 0),
              itemBuilder: (context, i) {
                if (i == _messages.length) {
                  return const Padding(
                    padding: EdgeInsets.only(bottom: 12),
                    child: Text('Mentor is thinking…', style: TextStyle(color: AppColors.textSecondary)),
                  );
                }
                final m = _messages[i];
                return Align(
                  alignment: m.fromUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(12),
                    constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.78),
                    decoration: BoxDecoration(
                      color: m.fromUser ? AppColors.primary : AppColors.surface,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(m.text, style: const TextStyle(height: 1.4)),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: 'Ask your mentor anything…',
                      filled: true,
                      fillColor: AppColors.surface,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                    ),
                    onSubmitted: (_) => _send(),
                  ),
                ),
                const SizedBox(width: 8),
                CircleAvatar(
                  backgroundColor: AppColors.primary,
                  child: IconButton(icon: const Icon(Icons.arrow_upward, color: Colors.white), onPressed: _send),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _modeChip(String value, String label) {
    final selected = _mode == value;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => setState(() => _mode = value),
        selectedColor: AppColors.primary,
        labelStyle: TextStyle(color: selected ? Colors.white : AppColors.textSecondary, fontSize: 12),
      ),
    );
  }
}
