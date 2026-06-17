import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:peblo/providers/story_provider.dart';
import 'package:peblo/utils/app_theme.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<StoryProvider>(context);

    // Dynamic progress value
    double progressPercent = provider.stories.isNotEmpty
        ? provider.storiesCompletedCount / provider.stories.length
        : 0.0;
    if (progressPercent > 1.0) progressPercent = 1.0;

    // Badges inventory with status
    final List<Map<String, dynamic>> badgeCatalog = [
      {
        "name": "First Steps 👣",
        "description": "Welcome to Peblo!",
        "unlocked": provider.badges.contains("First Steps 👣"),
        "color": AppTheme.primaryPurple,
      },
      {
        "name": "First Story 📖",
        "description": "Completed 1 story!",
        "unlocked": provider.badges.contains("First Story 📖"),
        "color": AppTheme.primaryPink,
      },
      {
        "name": "Star Collector ⭐",
        "description": "Earned 20+ Stars!",
        "unlocked": provider.badges.contains("Star Collector ⭐"),
        "color": AppTheme.accentOrange,
      },
      {
        "name": "Streak Master 🔥",
        "description": "Completed 3 stories!",
        "unlocked": provider.badges.contains("Streak Master 🔥"),
        "color": AppTheme.accentCyan,
      },
    ];

    return Scaffold(
      body: Stack(
        children: [
          // Background Gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFFEE2E2), Color(0xFFFDF4FF), Color(0xFFEEF2F6)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Premium Dashboard Header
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
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [AppTheme.accentOrange, AppTheme.primaryPurple],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: AppTheme.accentOrange.withOpacity(0.25),
                                  blurRadius: 8,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.person_rounded,
                              color: Colors.white,
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "My Profile",
                                style: GoogleFonts.outfit(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w900,
                                  color: AppTheme.textDark,
                                ),
                              ),
                              Text(
                                "${provider.childName}'s stats & achievements",
                                style: GoogleFonts.outfit(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.textDark.withOpacity(0.4),
                                ),
                              ),
                            ],
                          ),
                          const Spacer(),
                          // Cute badge icon
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFF8E1),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: const Color(0xFFFFE082), width: 1),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.stars_rounded, color: Colors.amber, size: 16),
                                const SizedBox(width: 4),
                                Text(
                                  "Rank #1",
                                  style: GoogleFonts.outfit(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.amber[800],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Avatar & Name Card
                    Center(
                      child: Column(
                        children: [
                          Container(
                            width: 110,
                            height: 110,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: AppTheme.primaryGradient,
                              border: Border.all(color: Colors.white, width: 4),
                              boxShadow: [
                                BoxShadow(
                                  color: AppTheme.primaryPurple.withOpacity(0.2),
                                  blurRadius: 16,
                                  offset: const Offset(0, 8),
                                ),
                              ],
                            ),
                            child: const Center(
                              child: Text(
                                "🦁",
                                style: TextStyle(fontSize: 56),
                              ),
                            ),
                          ).animate().scale(duration: 400.ms, curve: Curves.bounceOut),
                          const SizedBox(height: 14),
                          Text(
                            provider.childName,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w900,
                              color: AppTheme.textDark,
                            ),
                          ),
                          Text(
                            "Super Star Reader",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.textDark.withOpacity(0.4),
                              letterSpacing: 0.8,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 28),

                    // Stats Cards Row
                    Row(
                      children: [
                        Expanded(
                          child: _buildStatItem(
                            context,
                            value: "${provider.storiesCompletedCount}",
                            label: "Completed",
                            emoji: "📚",
                            color: AppTheme.primaryPurple,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildStatItem(
                            context,
                            value: "${provider.starsEarned}",
                            label: "Stars",
                            emoji: "⭐",
                            color: AppTheme.accentOrange,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildStatItem(
                            context,
                            value: "${provider.learningStreak}",
                            label: "Streak",
                            emoji: "🔥",
                            color: AppTheme.primaryPink,
                          ),
                        ),
                      ],
                    ).animate().fade(duration: 400.ms).slideY(begin: 0.06, end: 0, duration: 400.ms),
                    const SizedBox(height: 24),

                    // Progress Bar Card
                    Container(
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
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                "Library Progress",
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.textDark,
                                ),
                              ),
                              Text(
                                "${provider.storiesCompletedCount}/${provider.stories.length} Stories",
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.accentCyan,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: LinearProgressIndicator(
                              value: progressPercent,
                              minHeight: 14,
                              backgroundColor: AppTheme.accentCyan.withOpacity(0.12),
                              valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.accentCyan),
                            ),
                          ),
                        ],
                      ),
                    ).animate().fade(delay: 100.ms).slideY(begin: 0.06, end: 0, duration: 400.ms),
                    const SizedBox(height: 24),

                    // Achievement Badges Header
                    Text(
                      "Achievement Badges",
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.textDark,
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Badges Wrap list
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: badgeCatalog.map((badge) {
                        return _buildBadgeWidget(badge)
                            .animate()
                            .fade(duration: 350.ms)
                            .scale(duration: 350.ms);
                      }).toList(),
                    ),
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

  Widget _buildStatItem(
    BuildContext context, {
    required String value,
    required String label,
    required String emoji,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: color.withOpacity(0.1), width: 1.5),
      ),
      child: Column(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 26)),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w900,
              color: AppTheme.textDark,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBadgeWidget(Map<String, dynamic> badge) {
    final bool isUnlocked = badge["unlocked"];
    final Color badgeColor = badge["color"];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: isUnlocked ? Colors.white : Colors.grey[200]?.withOpacity(0.4),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isUnlocked ? badgeColor.withOpacity(0.2) : Colors.grey[300]!,
          width: 1.5,
        ),
      ),
      child: Row(
        children: [
          // Icon holder
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: isUnlocked ? badgeColor.withOpacity(0.12) : Colors.grey[300],
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Opacity(
                opacity: isUnlocked ? 1.0 : 0.4,
                child: Text(
                  badge["name"].split(' ').last,
                  style: const TextStyle(fontSize: 22),
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),

          // Name and info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  badge["name"],
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: isUnlocked ? AppTheme.textDark : Colors.grey[500]!,
                  ),
                ),
                Text(
                  badge["description"],
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: isUnlocked ? AppTheme.textDark.withOpacity(0.5) : Colors.grey[400]!,
                  ),
                ),
              ],
            ),
          ),

          // Checkmark status
          if (isUnlocked)
            const Icon(Icons.stars_rounded, color: Colors.amber, size: 24)
          else
            const Icon(Icons.lock_rounded, color: Colors.grey, size: 20),
        ],
      ),
    );
  }
}
