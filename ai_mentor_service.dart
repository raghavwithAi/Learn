import 'dart:convert';
import 'package:http/http.dart' as http;

/// ============================================================
/// AI MENTOR SERVICE
/// ------------------------------------------------------------
/// This is what makes "Learn" AI-powered. It sends a request to
/// Claude's API (api.anthropic.com) and gets back an explanation,
/// code review, or personalized roadmap suggestion.
///
/// IMPORTANT (beginner note): never hardcode a real API key inside
/// a mobile app's source code — anyone can decompile the app and steal
/// it. In production you'd call YOUR OWN backend server (e.g. a small
/// FastAPI or Node.js server), and that server calls Claude using a
/// secret key stored safely on the server, not on the phone.
/// This class is written so you only need to change [baseUrl] to point
/// at that backend once you build it.
/// ============================================================
class AiMentorService {
  /// Point this at your backend proxy endpoint, e.g.
  /// "https://your-backend.com/api/mentor"
  final String baseUrl;

  AiMentorService({this.baseUrl = 'https://your-backend.example.com/api/mentor'});

  Future<String> ask({
    required String userMessage,
    required String mode, // "explain" | "review_code" | "roadmap" | "next_lesson"
    String? contextTopic,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(baseUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'mode': mode,
          'message': userMessage,
          'topic': contextTopic,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['reply'] as String? ?? 'No response.';
      }
      return 'Mentor is unavailable right now (${response.statusCode}). '
          'Check your backend connection.';
    } catch (e) {
      return 'Could not reach the AI Mentor — you may be offline, or the '
          'backend URL in AiMentorService is not set up yet.';
    }
  }

  String systemPromptFor(String mode) {
    switch (mode) {
      case 'review_code':
        return 'You are a senior engineer reviewing a beginner\'s code. '
            'Point out bugs, explain WHY they happen in simple terms, and '
            'suggest one improvement at a time.';
      case 'roadmap':
        return 'You are a mentor building a personalized learning roadmap '
            'based on the user\'s goals and current level.';
      case 'next_lesson':
        return 'Recommend the single best next lesson given the user\'s '
            'completed topics and stated interests.';
      default:
        return 'You are a patient AI mentor explaining programming and AI '
            'concepts to a beginner using simple words and real examples.';
    }
  }
}
