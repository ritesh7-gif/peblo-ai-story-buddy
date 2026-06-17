import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:vibration/vibration.dart';
import 'package:peblo/models/story_model.dart';
import 'package:peblo/models/quiz_question.dart';
import 'package:peblo/services/tts_service.dart';

enum BuddyState { idle, preparing, speaking, happy, retry }

class StoryProvider extends ChangeNotifier {
  final TtsService _ttsService = TtsService();

  // Navigation state (0: Home, 1: Stories, 2: Profile)
  int _currentTabIndex = 0;
  int get currentTabIndex => _currentTabIndex;

  // Active Story Detail
  StoryModel? _activeStory;
  StoryModel? get activeStory => _activeStory;

  // TTS & Quiz states for the active story
  bool _isLoading = false;
  bool _isPlaying = false;
  bool _isQuizVisible = false;
  bool _isQuizReadyPromptVisible = false;
  String? _errorMessage;
  BuddyState _buddyState = BuddyState.idle;

  // TTS word highlighting range
  int _currentWordStart = 0;
  int _currentWordEnd = 0;
  int get currentWordStart => _currentWordStart;
  int get currentWordEnd => _currentWordEnd;

  bool get isQuizReadyPromptVisible => _isQuizReadyPromptVisible;

  // Active Quiz question state
  int _currentQuestionIndex = 0;
  String? _selectedOption;
  bool? _isCorrect; // null: unanswered, true: correct, false: wrong
  bool _isQuizCompleted = false;

  // Profile Stats
  String _childName = "Leo";
  int _storiesCompletedCount = 0;
  int _starsEarned = 0;
  int _learningStreak = 3;
  final List<String> _badges = ["First Steps 👣"];

  // Getters for states
  bool get isLoading => _isLoading;
  bool get isPlaying => _isPlaying;
  bool get isQuizVisible => _isQuizVisible;
  String? get errorMessage => _errorMessage;
  BuddyState get buddyState => _buddyState;

  int get currentQuestionIndex => _currentQuestionIndex;
  QuizQuestion get currentQuestion => _activeStory!.quizQuestions[_currentQuestionIndex];
  int get totalQuestions => _activeStory?.quizQuestions.length ?? 0;
  String? get selectedOption => _selectedOption;
  bool? get isCorrect => _isCorrect;
  bool get isQuizCompleted => _isQuizCompleted;

  // Getters for Profile
  String get childName => _childName;
  int get storiesCompletedCount => _storiesCompletedCount;
  int get starsEarned => _starsEarned;
  int get learningStreak => _learningStreak;
  List<String> get badges => List.unmodifiable(_badges);

  // List of 5 premium child-friendly stories
  late final List<StoryModel> stories;

  StoryProvider() {
    _initStories();
    _initTts();
  }

  void _initStories() {
    stories = [
      StoryModel(
        id: "pip_gear",
        title: "Pip Lost His Blue Gear",
        emoji: "🤖",
        description: "Help Pip the clever little robot search the Whispering Woods for his lost gear!",
        readingTime: "2 min",
        storyText: "Once upon a time, a clever little robot named Pip lost his shiny blue gear in the Whispering Woods. He searched under the soft green moss and behind the oak trees, hoping to find it before the sun went down.",
        quizQuestions: [
          QuizQuestion(
            question: "What colour was Pip the Robot's lost gear?",
            options: ["Red", "Green", "Blue", "Yellow"],
            answer: "Blue",
          ),
          QuizQuestion(
            question: "Where did Pip lose his shiny blue gear?",
            options: ["In the Whispering Woods", "In the Sparkling River", "On the Sunny Meadow"],
            answer: "In the Whispering Woods",
          ),
          QuizQuestion(
            question: "Who is Pip?",
            options: ["A clever little robot", "A playful puppy", "A wise old owl"],
            answer: "A clever little robot",
          ),
        ],
      ),
      StoryModel(
        id: "magic_forest",
        title: "The Magic Forest",
        emoji: "🌳",
        description: "Join Lily the fairy as she uncovers a secret path hidden by a talking mushroom.",
        readingTime: "1 min",
        storyText: "Deep in the Magic Forest, a tiny fairy named Lily discovered a glowing mushroom that could talk. The mushroom whispered a secret path leading directly to a field of giant, sweet strawberries!",
        quizQuestions: [
          QuizQuestion(
            question: "What did Lily discover in the forest?",
            options: ["A glowing mushroom", "A gold coin", "A magic wand"],
            answer: "A glowing mushroom",
          ),
          QuizQuestion(
            question: "What could the glowing mushroom do?",
            options: ["Talk", "Fly", "Sing"],
            answer: "Talk",
          ),
        ],
      ),
      StoryModel(
        id: "flying_elephant",
        title: "The Flying Elephant",
        emoji: "🐘",
        description: "Barnaby the elephant dreams of flying. See how a magic balloon changes his life!",
        readingTime: "2 min",
        storyText: "Barnaby was a friendly elephant who dreamed of flying high with the birds. One sunny morning, a magic golden balloon floated down and gave him wings to soar above the tree tops.",
        quizQuestions: [
          QuizQuestion(
            question: "What was the elephant's name?",
            options: ["Barnaby", "Babar", "Elmer"],
            answer: "Barnaby",
          ),
          QuizQuestion(
            question: "What gave Barnaby the power of flight?",
            options: ["A magic golden balloon", "A fairy godmother", "A feather"],
            answer: "A magic golden balloon",
          ),
        ],
      ),
      StoryModel(
        id: "luna_moon",
        title: "Luna and the Moon",
        emoji: "🌙",
        description: "Build a cardboard rocket ship and fly to the stars with Luna the bunny!",
        readingTime: "1 min",
        storyText: "Luna the fluffy white bunny loved looking at the night sky. She built a cardboard rocket ship in her bedroom, closed her eyes, and dreamed of hopping across the craters of the moon.",
        quizQuestions: [
          QuizQuestion(
            question: "Who was Luna?",
            options: ["A bunny", "A cat", "A bear"],
            answer: "A bunny",
          ),
          QuizQuestion(
            question: "What did Luna build to visit the moon?",
            options: ["A cardboard rocket ship", "A wooden treehouse", "A paper plane"],
            answer: "A cardboard rocket ship",
          ),
        ],
      ),
      StoryModel(
        id: "little_dragon",
        title: "The Little Dragon",
        emoji: "🐉",
        description: "Drake is a tiny dragon who blows bubbles. Learn how he helps a friend in need!",
        readingTime: "2 min",
        storyText: "Drake was a tiny dragon who could only blow soapy bubbles instead of hot fire. However, his giant bubble saved a baby squirrel who fell from a tall branch, making Drake a forest hero!",
        quizQuestions: [
          QuizQuestion(
            question: "What could Drake the little dragon blow?",
            options: ["Bubbles", "Fire", "Ice"],
            answer: "Bubbles",
          ),
          QuizQuestion(
            question: "Whom did Drake save with his giant bubble?",
            options: ["A baby squirrel", "A little bird", "A puppy"],
            answer: "A baby squirrel",
          ),
        ],
      ),
    ];
  }

  void _initTts() {
    _ttsService.setHandlers(
      onStart: () {
        _isLoading = false;
        _isPlaying = true;
        _buddyState = BuddyState.speaking;
        notifyListeners();
      },
      onComplete: () {
        _isPlaying = false;
        _isQuizReadyPromptVisible = true;
        _buddyState = BuddyState.idle;
        if (_activeStory != null) {
          _currentWordStart = 0;
          _currentWordEnd = _activeStory!.storyText.length;
        }
        notifyListeners();
      },
      onError: (err) {
        _isLoading = false;
        _isPlaying = false;
        _errorMessage = "Peblo had trouble speaking. Let's try again!";
        _buddyState = BuddyState.retry;
        notifyListeners();
      },
      onProgress: (start, end, word) {
        _currentWordStart = start;
        _currentWordEnd = end;
        notifyListeners();
      },
    );
  }

  void startQuiz() {
    _isQuizReadyPromptVisible = false;
    _isQuizVisible = true;
    notifyListeners();
  }

  void selectTab(int index) {
    _currentTabIndex = index;
    notifyListeners();
  }

  void setActiveStory(StoryModel? story) {
    _activeStory = story;
    _currentQuestionIndex = 0;
    _selectedOption = null;
    _isCorrect = null;
    _isQuizCompleted = false;
    _isQuizVisible = false;
    _isQuizReadyPromptVisible = false;
    _errorMessage = null;
    _buddyState = BuddyState.idle;
    _currentWordStart = 0;
    _currentWordEnd = 0;
    _ttsService.stop();
    notifyListeners();
  }

  Future<void> readActiveStory() async {
    if (_activeStory == null || _isPlaying || _isLoading) return;

    _isLoading = true;
    _errorMessage = null;
    _buddyState = BuddyState.preparing;
    _isQuizVisible = false;
    _isQuizReadyPromptVisible = false;
    _selectedOption = null;
    _isCorrect = null;
    _currentQuestionIndex = 0;
    _isQuizCompleted = false;
    _currentWordStart = 0;
    _currentWordEnd = 0;
    notifyListeners();

    try {
      await _ttsService.speak(_activeStory!.storyText);
    } catch (e) {
      _isLoading = false;
      _isPlaying = false;
      _errorMessage = "Could not start audio narration. Tap Retry!";
      _buddyState = BuddyState.retry;
      notifyListeners();
    }
  }

  Future<void> selectOption(String option) async {
    if (_activeStory == null || _isCorrect == true) return;

    _selectedOption = option;
    final currentQuestion = _activeStory!.quizQuestions[_currentQuestionIndex];

    if (option == currentQuestion.answer) {
      _isCorrect = true;
      _buddyState = BuddyState.happy;
      notifyListeners();
    } else {
      _isCorrect = false;
      _buddyState = BuddyState.retry;

      // Trigger Haptic Feedback
      try {
        bool? hasVibrator = await Vibration.hasVibrator();
        if (hasVibrator == true) {
          Vibration.vibrate(duration: 80);
        } else {
          await HapticFeedback.selectionClick();
        }
      } catch (e) {
        HapticFeedback.vibrate();
      }
      notifyListeners();
    }
  }

  void nextQuestion() {
    if (_activeStory == null) return;
    
    if (_currentQuestionIndex < _activeStory!.quizQuestions.length - 1) {
      _currentQuestionIndex++;
      _selectedOption = null;
      _isCorrect = null;
      _buddyState = BuddyState.idle;
      notifyListeners();
    } else {
      // Complete Quiz
      _isQuizCompleted = true;
      _buddyState = BuddyState.happy;

      // Update Profile Metrics
      _storiesCompletedCount++;
      _starsEarned += 10;
      _learningStreak++;
      
      // Unlock badges based on progress
      if (_storiesCompletedCount == 1) {
        _badges.add("First Story 📖");
      }
      if (_starsEarned >= 20) {
        _badges.add("Star Collector ⭐");
      }
      if (_storiesCompletedCount == 3) {
        _badges.add("Streak Master 🔥");
      }
      
      notifyListeners();
    }
  }

  void resetQuiz() {
    _currentQuestionIndex = 0;
    _isQuizCompleted = false;
    _isQuizVisible = false;
    _isQuizReadyPromptVisible = false;
    _selectedOption = null;
    _isCorrect = null;
    _errorMessage = null;
    _buddyState = BuddyState.idle;
    _currentWordStart = 0;
    _currentWordEnd = 0;
    _ttsService.stop();
    notifyListeners();
  }

  @override
  void dispose() {
    _ttsService.stop();
    super.dispose();
  }
}
