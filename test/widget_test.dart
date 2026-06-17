import 'package:flutter_test/flutter_test.dart';
import 'package:peblo/providers/story_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('StoryProvider Navigation & Stories Catalog Tests', () {
    test('Default states and stories length are correct', () {
      final provider = StoryProvider();
      expect(provider.currentTabIndex, 0); // Home
      expect(provider.stories.length, 5);
      expect(provider.activeStory, isNull);
      expect(provider.childName, "Leo");
      expect(provider.storiesCompletedCount, 0);
      expect(provider.starsEarned, 0);
      expect(provider.learningStreak, 3);
    });

    test('selectTab changes tab index correctly', () {
      final provider = StoryProvider();
      provider.selectTab(2); // Profile
      expect(provider.currentTabIndex, 2);
    });

    test('setActiveStory updates active story and resets quiz states', () {
      final provider = StoryProvider();
      final testStory = provider.stories[1]; // The Magic Forest
      
      provider.setActiveStory(testStory);
      expect(provider.activeStory, testStory);
      expect(provider.currentQuestionIndex, 0);
      expect(provider.isQuizCompleted, isFalse);
    });
  });

  group('StoryProvider Quiz Flow & Profile Metrics progression', () {
    test('Answer correct advances questions and updates profile statistics', () async {
      final provider = StoryProvider();
      final pipStory = provider.stories[0]; // Pip story has 3 questions

      provider.setActiveStory(pipStory);

      // Question 1: Pip lost gear color? (Answer: Blue)
      expect(provider.currentQuestionIndex, 0);
      await provider.selectOption("Blue");
      expect(provider.isCorrect, isTrue);
      
      // Go to Question 2
      provider.nextQuestion();
      expect(provider.currentQuestionIndex, 1);
      expect(provider.selectedOption, isNull);
      expect(provider.isCorrect, isNull);

      // Question 2: Where did Pip lose it? (Answer: In the Whispering Woods)
      await provider.selectOption("In the Whispering Woods");
      expect(provider.isCorrect, isTrue);

      // Go to Question 3
      provider.nextQuestion();
      expect(provider.currentQuestionIndex, 2);

      // Question 3: Who is Pip? (Answer: A clever little robot)
      await provider.selectOption("A clever little robot");
      expect(provider.isCorrect, isTrue);

      // Finish Quiz
      provider.nextQuestion();
      expect(provider.isQuizCompleted, isTrue);

      // Check Profile stats updated
      expect(provider.storiesCompletedCount, 1);
      expect(provider.starsEarned, 10);
      expect(provider.learningStreak, 4);
      expect(provider.badges.contains("First Story 📖"), isTrue);
    });
  });
}
