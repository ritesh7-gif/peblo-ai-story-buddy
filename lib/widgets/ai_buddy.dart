import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:peblo/providers/story_provider.dart';

class AiBuddy extends StatelessWidget {
  final BuddyState state;

  const AiBuddy({
    super.key,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    // Render the transparent character image directly with no borders, cards, or boxes
    Widget characterImage = SizedBox(
      width: 160,
      height: 160,
      child: Image.asset(
        'assets/character.png',
        fit: BoxFit.contain,
      ),
    );

    // Apply high-quality, professional-level micro-animations
    switch (state) {
      case BuddyState.preparing:
        // Slow pulsing think effect
        return characterImage
            .animate(onPlay: (c) => c.repeat(reverse: true))
            .scale(begin: const Offset(1.0, 1.0), end: const Offset(1.04, 1.04), duration: 850.ms, curve: Curves.easeInOut);
      case BuddyState.speaking:
        // Soft floating/speaking effect
        return characterImage
            .animate(onPlay: (c) => c.repeat(reverse: true))
            .slideY(begin: 0, end: -0.04, duration: 450.ms, curve: Curves.easeInOut)
            .scale(begin: const Offset(1.0, 1.0), end: const Offset(1.02, 1.02), duration: 450.ms, curve: Curves.easeInOut);
      case BuddyState.happy:
        // Gentle, professional happy hop (slower, lower jump)
        return characterImage
            .animate(onPlay: (c) => c.repeat(reverse: true))
            .slideY(begin: 0, end: -0.06, duration: 800.ms, curve: Curves.easeInOut)
            .scale(begin: const Offset(1.0, 1.0), end: const Offset(1.03, 1.03), duration: 800.ms, curve: Curves.easeInOut);
      case BuddyState.retry:
        // Concern slow breathing (no shakiness)
        return characterImage
            .animate(onPlay: (c) => c.repeat(reverse: true))
            .scale(begin: const Offset(1.0, 1.0), end: const Offset(0.97, 0.97), duration: 1200.ms, curve: Curves.easeInOut);
      case BuddyState.idle:
      default:
        // Elegant slow float animation
        return characterImage
            .animate(onPlay: (c) => c.repeat(reverse: true))
            .slideY(begin: 0, end: 0.06, duration: 2400.ms, curve: Curves.easeInOut);
    }
  }
}
