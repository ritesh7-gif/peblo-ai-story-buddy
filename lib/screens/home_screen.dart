import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:peblo/providers/story_provider.dart';
import 'package:peblo/models/story_model.dart';
import 'package:peblo/screens/story_detail_page.dart';
import 'package:peblo/utils/app_theme.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<StoryProvider>(context);

    // Let's feature "Pip Lost His Blue Gear" as Today's Story
    final todayStory = provider.stories.first;

    return Scaffold(
      body: Stack(
        children: [
          // Background Gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFE0F2FE), Color(0xFFF0F9FF), Color(0xFFEEF2F6)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          // Animated Cloud and Star Background Decor
          _buildBackgroundDecorations(),

          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Premium Header Card
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: AppTheme.primaryPurple.withOpacity(0.08),
                          width: 1.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.primaryPurple.withOpacity(0.03),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            height: 44,
                            width: 44,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppTheme.primaryPurple.withOpacity(0.2),
                                width: 2,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.04),
                                  blurRadius: 6,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: ClipOval(
                              child: Image.asset(
                                'assets/logo.jpg',
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ShaderMask(
                                shaderCallback: (bounds) => AppTheme.primaryGradient.createShader(bounds),
                                child: Text(
                                  "Peblo",
                                  style: GoogleFonts.outfit(
                                    fontSize: 24,
                                    fontWeight: FontWeight.w900,
                                    color: Colors.white,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ),
                              Text(
                                "AI Story Buddy",
                                style: GoogleFonts.outfit(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.primaryPurple.withOpacity(0.5),
                                  letterSpacing: 0.8,
                                ),
                              ),
                            ],
                          ),
                          const Spacer(),
                          // Cute online buddy indicator
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE8F5E9),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: const Color(0xFFC8E6C9), width: 1),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 8,
                                  height: 8,
                                  decoration: const BoxDecoration(
                                    color: Colors.green,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  "Buddy Active",
                                  style: GoogleFonts.outfit(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.green[700],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Welcome Banner
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        gradient: AppTheme.primaryGradient,
                        borderRadius: BorderRadius.circular(28),
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.primaryPurple.withOpacity(0.3),
                            blurRadius: 16,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Welcome to Peblo!",
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    color: Colors.white,
                                    fontSize: 22,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  "Ready for a new adventure today, ${provider.childName}?",
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500,
                                    height: 1.3,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Text(
                            "👋",
                            style: TextStyle(fontSize: 40),
                          ).animate().shake(hz: 3, duration: 1.seconds),
                        ],
                      ),
                    ).animate().fade(duration: 400.ms).slideY(begin: 0.08, end: 0, duration: 400.ms),
                    const SizedBox(height: 20),

                    // Daily Progress Section
                    Row(
                      children: [
                        Expanded(
                          child: _buildProgressCard(
                            context,
                            title: "Streak",
                            value: "${provider.learningStreak} Days",
                            emoji: "🔥",
                            color: AppTheme.primaryPink,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: _buildProgressCard(
                            context,
                            title: "Stars",
                            value: "${provider.starsEarned} Stars",
                            emoji: "⭐",
                            color: AppTheme.accentOrange,
                          ),
                        ),
                      ],
                    ).animate().fade(delay: 100.ms, duration: 450.ms).slideY(begin: 0.08, end: 0, duration: 450.ms),
                    const SizedBox(height: 24),

                    // Today's Story Card
                    Text(
                      "Today's Story",
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.textDark,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildTodayStoryCard(context, todayStory, provider),
                    const SizedBox(height: 24),

                    // Continue Learning Card
                    Text(
                      "Learning Summary",
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.textDark,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildContinueLearningCard(context, provider),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBackgroundDecorations() {
    return Stack(
      children: [
        // Cloud 1
        Positioned(
          left: -20,
          top: 90,
          child: Icon(Icons.cloud_rounded, color: Colors.white.withOpacity(0.55), size: 100)
              .animate(onPlay: (c) => c.repeat(reverse: true))
              .slideX(begin: 0, end: 0.15, duration: 8.seconds, curve: Curves.easeInOut),
        ),
        // Cloud 2
        Positioned(
          right: -30,
          top: 260,
          child: Icon(Icons.cloud_rounded, color: Colors.white.withOpacity(0.5), size: 120)
              .animate(onPlay: (c) => c.repeat(reverse: true))
              .slideX(begin: 0, end: -0.12, duration: 10.seconds, curve: Curves.easeInOut),
        ),
        // Star 1
        Positioned(
          left: 60,
          top: 210,
          child: const Icon(Icons.star_rounded, color: Colors.amberAccent, size: 24)
              .animate(onPlay: (c) => c.repeat(reverse: true))
              .scale(begin: const Offset(0.7, 0.7), end: const Offset(1.3, 1.3), duration: 2.seconds)
              .fade(begin: 0.25, end: 0.65),
        ),
        // Star 2
        Positioned(
          right: 70,
          top: 110,
          child: const Icon(Icons.star_rounded, color: Colors.amberAccent, size: 30)
              .animate(onPlay: (c) => c.repeat(reverse: true))
              .scale(begin: const Offset(1.2, 1.2), end: const Offset(0.8, 0.8), duration: 2.5.seconds)
              .fade(begin: 0.3, end: 0.7),
        ),
      ],
    );
  }

  Widget _buildProgressCard(
    BuildContext context, {
    required String title,
    required String value,
    required String emoji,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: color.withOpacity(0.12), width: 2),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Text(
            emoji,
            style: const TextStyle(fontSize: 28),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textDark,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTodayStoryCard(BuildContext context, StoryModel story, StoryProvider provider) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: AppTheme.primaryPurple.withOpacity(0.15), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryPurple.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(26),
        child: Stack(
          children: [
            Positioned(
              right: -10,
              bottom: -10,
              child: Text(
                story.emoji,
                style: TextStyle(fontSize: 90, color: Colors.white.withOpacity(0.06)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(22.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryPurple.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          story.emoji,
                          style: const TextStyle(fontSize: 22),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              story.title,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.textDark,
                              ),
                            ),
                            Text(
                              "Time: ${story.readingTime}",
                              style: TextStyle(
                                fontSize: 13,
                                color: AppTheme.textDark.withOpacity(0.5),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(
                    story.description,
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.textDark.withOpacity(0.7),
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      provider.setActiveStory(story);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const StoryDetailPage(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryPurple,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      elevation: 3,
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.play_arrow_rounded, size: 20),
                        SizedBox(width: 6),
                        Text(
                          "Read Now",
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                      ],
                    ),
                  ).animate().scale(delay: 500.ms),
                ],
              ),
            ),
          ],
        ),
      ),
    ).animate().fade(delay: 200.ms).slideY(begin: 0.08, end: 0, duration: 500.ms);
  }

  Widget _buildContinueLearningCard(BuildContext context, StoryProvider provider) {
    double progressPercent = provider.totalQuestions > 0 
        ? provider.storiesCompletedCount / provider.stories.length 
        : 0.0;
    if (progressPercent > 1.0) progressPercent = 1.0;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.accentCyan.withOpacity(0.15), width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.school_rounded, color: AppTheme.accentCyan, size: 24),
              const SizedBox(width: 8),
              Text(
                "Learning Progress",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textDark.withOpacity(0.8),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Stories Completed",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textDark,
                ),
              ),
              Text(
                "${provider.storiesCompletedCount} / ${provider.stories.length}",
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.accentCyan,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progressPercent,
              minHeight: 12,
              backgroundColor: AppTheme.accentCyan.withOpacity(0.12),
              valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.accentCyan),
            ),
          ),
        ],
      ),
    ).animate().fade(delay: 300.ms).slideY(begin: 0.08, end: 0, duration: 500.ms);
  }
}


