import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:peblo/providers/story_provider.dart';
import 'package:peblo/utils/app_theme.dart';
import 'package:peblo/widgets/ai_buddy.dart';
import 'package:peblo/widgets/story_card.dart';
import 'package:peblo/widgets/quiz_card.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:peblo/utils/sound_manager.dart';

class StoryDetailPage extends StatefulWidget {
  const StoryDetailPage({super.key});

  @override
  State<StoryDetailPage> createState() => _StoryDetailPageState();
}

class _StoryDetailPageState extends State<StoryDetailPage> {
  late final ConfettiController _confettiController;
  bool _wasCorrectLast = false;
  bool _wasQuizCompletedLast = false;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 2));
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<StoryProvider>(context, listen: false).addListener(_onProviderChange);
    });
  }

  void _onProviderChange() {
    if (!mounted) return;
    final provider = Provider.of<StoryProvider>(context, listen: false);

    // Trigger celebration when the current question is answered correctly
    if (provider.isCorrect == true && !_wasCorrectLast) {
      _confettiController.play();
      SoundManager.playSuccess();
      _wasCorrectLast = true;
    } else if (provider.isCorrect != true) {
      _wasCorrectLast = false;
    }

    // Trigger celebration when the entire quiz is completed
    if (provider.isQuizCompleted && !_wasQuizCompletedLast) {
      _confettiController.play();
      SoundManager.playSuccess();
      _wasQuizCompletedLast = true;
    } else if (!provider.isQuizCompleted) {
      _wasQuizCompletedLast = false;
    }
  }

  @override
  void dispose() {
    try {
      final provider = Provider.of<StoryProvider>(context, listen: false);
      provider.removeListener(_onProviderChange);
    } catch (_) {}
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Peblo Story Buddy",
          style: GoogleFonts.outfit(fontWeight: FontWeight.w800, fontSize: 20),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: AppTheme.primaryPurple,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () {
            // Stop TTS and clear states when backing out
            Provider.of<StoryProvider>(context, listen: false).setActiveStory(null);
            Navigator.pop(context);
          },
        ),
      ),
      body: Stack(
        alignment: Alignment.topCenter,
        children: [
          // Background Gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFEEF5FC), Color(0xFFE0F2FE)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          // Confetti overlay on completion
          Align(
            alignment: Alignment.center,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              shouldLoop: false,
              numberOfParticles: 40,
              emissionFrequency: 0.05,
              colors: const [
                Colors.green,
                Colors.blue,
                Colors.pink,
                Colors.orange,
                Colors.purple,
                Colors.yellow
              ],
            ),
          ),

          SafeArea(
            child: Consumer<StoryProvider>(
              builder: (context, provider, child) {
                final story = provider.activeStory;
                if (story == null) {
                  return const Center(
                    child: Text(
                      "No story selected!",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  );
                }

                return SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Dynamic Story Header Banner with Emoji
                        Center(
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: AppTheme.primaryPurple.withOpacity(0.15),
                                width: 1.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: AppTheme.primaryPurple.withOpacity(0.04),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  story.emoji,
                                  style: const TextStyle(fontSize: 18),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  story.title,
                                  style: GoogleFonts.outfit(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    color: AppTheme.primaryPurple,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Transparent AI Buddy character at the top (without background or borders)
                        Center(
                          child: AiBuddy(state: provider.buddyState),
                        ),
                        const SizedBox(height: 16),

                        // Rounded Story Card
                        if (!provider.isQuizVisible && !provider.isQuizCompleted) ...[
                          StoryCard(
                            text: story.storyText,
                            isPlaying: provider.isPlaying,
                          ).animate().fade(duration: 450.ms).slideY(begin: 0.04, end: 0, duration: 450.ms),
                          const SizedBox(height: 20),
                        ],

                        // Action button or error alerts
                        if (provider.errorMessage != null)
                          _buildErrorCard(provider.errorMessage!, provider.readActiveStory)
                        else if (provider.isQuizReadyPromptVisible)
                          _buildQuizReadyActionArea(provider)
                        else if (!provider.isQuizCompleted && !provider.isQuizVisible)
                          _buildActionArea(provider),

                        const SizedBox(height: 24),

                        // Smoothly reveal quiz card after narration finishes
                        if (provider.isQuizCompleted)
                          _buildCompletionCard(context, provider)
                        else if (provider.isQuizVisible)
                          const QuizCard()
                              .animate()
                              .fade(duration: 400.ms)
                              .slideY(begin: 0.08, end: 0, duration: 400.ms, curve: Curves.easeOut),

                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuizReadyActionArea(StoryProvider provider) {
    return AnimatedGradientButton(
      text: "Start the Quiz! 🧠",
      isLoading: false,
      isPlaying: false,
      gradient: AppTheme.secondaryGradient,
      onTap: provider.startQuiz,
    );
  }

  Widget _buildActionArea(StoryProvider provider) {
    final isTappable = !provider.isPlaying && !provider.isLoading;

    return AnimatedGradientButton(
      text: "Read Me a Story",
      isLoading: provider.isLoading,
      isPlaying: provider.isPlaying,
      gradient: AppTheme.primaryGradient,
      onTap: isTappable ? provider.readActiveStory : null,
    );
  }

  Widget _buildErrorCard(String error, VoidCallback onRetry) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFFFEBEE),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.red.withOpacity(0.3), width: 1.5),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline_rounded, color: Colors.redAccent, size: 28),
              const SizedBox(width: 8),
              Text(
                "Oh-oh!",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.red[800],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            error,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: Colors.red[900],
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh_rounded, color: Colors.white),
            label: const Text("Try Again"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
          ),
        ],
      ),
    ).animate().fade().scale(duration: 300.ms);
  }

  Widget _buildCompletionCard(BuildContext context, StoryProvider provider) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.green.withOpacity(0.3), width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.green.withOpacity(0.08),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          const Icon(
            Icons.emoji_events_rounded,
            color: Colors.amber,
            size: 80,
          ).animate().scale(duration: 500.ms, curve: Curves.bounceOut),
          const SizedBox(height: 16),
          const Text(
            "Super Star Reader! 🏆",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w900,
              color: AppTheme.primaryPurple,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            "You completed the quiz! You earned +10 Stars and completed this story!",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15,
              color: AppTheme.textDark,
              fontWeight: FontWeight.w600,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("⭐  +10 Stars Added", style: TextStyle(fontSize: 16, color: Colors.orange, fontWeight: FontWeight.bold)),
            ],
          ).animate().shake(hz: 2, duration: 500.ms),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {
              provider.setActiveStory(null);
              Navigator.pop(context);
            },
            icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
            label: const Text("Back to Library"),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryPurple,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              elevation: 4,
            ),
          ),
        ],
      ),
    ).animate().fade().scale(duration: 350.ms, curve: Curves.easeOut);
  }
}

// Custom animated gradient button
class AnimatedGradientButton extends StatefulWidget {
  final String text;
  final VoidCallback? onTap;
  final bool isLoading;
  final bool isPlaying;
  final Gradient gradient;

  const AnimatedGradientButton({
    super.key,
    required this.text,
    required this.onTap,
    this.isLoading = false,
    this.isPlaying = false,
    required this.gradient,
  });

  @override
  State<AnimatedGradientButton> createState() => _AnimatedGradientButtonState();
}

class _AnimatedGradientButtonState extends State<AnimatedGradientButton> with SingleTickerProviderStateMixin {
  late double _scale;
  late AnimationController _controller;

  @override
  void initState() {
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
      lowerBound: 0.0,
      upperBound: 0.04,
    )..addListener(() {
        setState(() {});
      });
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _scale = 1 - _controller.value;
    final isButtonEnabled = widget.onTap != null;

    return GestureDetector(
      onTapDown: isButtonEnabled ? (_) => _controller.forward() : null,
      onTapUp: isButtonEnabled ? (_) => _controller.reverse() : null,
      onTapCancel: isButtonEnabled ? () => _controller.reverse() : null,
      onTap: widget.onTap,
      child: Transform.scale(
        scale: _scale,
        child: Container(
          height: 60,
          decoration: BoxDecoration(
            gradient: isButtonEnabled ? widget.gradient : null,
            color: !isButtonEnabled ? Colors.grey[400] : null,
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              if (isButtonEnabled)
                BoxShadow(
                  color: AppTheme.primaryPurple.withOpacity(0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
            ],
          ),
          child: Center(
            child: widget.isLoading
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 3,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        "Preparing Story...",
                        style: AppTheme.lightTheme.textTheme.labelLarge,
                      ),
                    ],
                  )
                : widget.isPlaying
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.music_note_rounded, color: Colors.white),
                          const SizedBox(width: 8),
                          Text(
                            "Reading Story...",
                            style: AppTheme.lightTheme.textTheme.labelLarge,
                          ),
                        ],
                      ).animate(onPlay: (c) => c.repeat(reverse: true))
                       .scale(begin: const Offset(0.96, 0.96), end: const Offset(1.02, 1.02), duration: 500.ms)
                    : Text(
                        widget.text,
                        style: AppTheme.lightTheme.textTheme.labelLarge,
                      ),
          ),
        ),
      ),
    );
  }
}
