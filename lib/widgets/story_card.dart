import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:peblo/providers/story_provider.dart';
import 'package:peblo/utils/app_theme.dart';

class StoryCard extends StatelessWidget {
  final String text;
  final bool isPlaying;

  const StoryCard({
    super.key,
    required this.text,
    required this.isPlaying,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      decoration: BoxDecoration(
        color: AppTheme.cardBg,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: isPlaying ? AppTheme.primaryPurple : AppTheme.primaryPurple.withOpacity(0.15),
          width: isPlaying ? 3 : 2,
        ),
        boxShadow: [
          BoxShadow(
            color: isPlaying
                ? AppTheme.primaryPurple.withOpacity(0.25)
                : AppTheme.primaryPurple.withOpacity(0.08),
            blurRadius: isPlaying ? 24 : 12,
            spreadRadius: isPlaying ? 2 : 0,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(25),
        child: Stack(
          children: [
            // Decorative background circles
            Positioned(
              right: -20,
              top: -20,
              child: CircleAvatar(
                radius: 50,
                backgroundColor: AppTheme.primaryPink.withOpacity(0.04),
              ),
            ),
            Positioned(
              left: -30,
              bottom: -30,
              child: CircleAvatar(
                radius: 60,
                backgroundColor: AppTheme.accentCyan.withOpacity(0.05),
              ),
            ),
            // Card Content
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 26.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.auto_stories_rounded,
                        color: isPlaying ? AppTheme.primaryPink : AppTheme.primaryPurple,
                        size: 28,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        "Story Time",
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontSize: 22,
                          color: AppTheme.primaryPurple,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const Spacer(),
                      if (isPlaying)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppTheme.primaryPink.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.volume_up_rounded,
                                color: AppTheme.primaryPink,
                                size: 16,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                "READING...",
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                  color: AppTheme.primaryPink,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Consumer<StoryProvider>(
                    builder: (context, provider, child) {
                      final highlightIndex = provider.currentWordEnd;
                      final isReading = provider.isPlaying;
                      final isQuizActive = provider.isQuizVisible;

                      TextStyle normalStyle = Theme.of(context).textTheme.bodyLarge!.copyWith(
                        color: AppTheme.textDark.withOpacity(0.9),
                        height: 1.7,
                      );
                      
                      TextStyle unreadStyle = Theme.of(context).textTheme.bodyLarge!.copyWith(
                        color: Colors.grey[400],
                        height: 1.7,
                      );

                      if (!isReading && !isQuizActive && highlightIndex == 0) {
                        return Text(
                          text,
                          style: unreadStyle,
                        );
                      } else if (isReading && highlightIndex > 0 && highlightIndex <= text.length) {
                        final String readText = text.substring(0, highlightIndex);
                        final String remainingText = text.substring(highlightIndex);

                        return RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: readText,
                                style: normalStyle,
                              ),
                              TextSpan(
                                text: remainingText,
                                style: unreadStyle,
                              ),
                            ],
                          ),
                        );
                      } else {
                        return Text(
                          text,
                          style: normalStyle,
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
