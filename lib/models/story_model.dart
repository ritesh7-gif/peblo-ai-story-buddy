import 'package:peblo/models/quiz_question.dart';

class StoryModel {
  final String id;
  final String title;
  final String emoji;
  final String description;
  final String readingTime;
  final String storyText;
  final List<QuizQuestion> quizQuestions;

  StoryModel({
    required this.id,
    required this.title,
    required this.emoji,
    required this.description,
    required this.readingTime,
    required this.storyText,
    required this.quizQuestions,
  });
}
