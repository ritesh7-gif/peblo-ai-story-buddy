import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:peblo/providers/story_provider.dart';
import 'package:peblo/utils/app_theme.dart';

class QuizCard extends StatelessWidget {
  const QuizCard({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<StoryProvider>(context);
    final question = provider.currentQuestion;

    // Resolve color indicator based on option name or index
    Color resolveOptionColor(String option, int index) {
      final lowercase = option.toLowerCase().trim();
      if (lowercase == 'red') return const Color(0xFFEF5350);       // Soft Red
      if (lowercase == 'green') return const Color(0xFF66BB6A);     // Soft Green
      if (lowercase == 'blue') return const Color(0xFF42A5F5);      // Soft Blue
      if (lowercase == 'yellow') return const Color(0xFFFFCA28);    // Soft Amber/Yellow
      
      // Fallback kid-friendly palette for text questions
      final List<Color> fallbackPalette = [
        AppTheme.primaryPurple,
        AppTheme.primaryPink,
        AppTheme.accentOrange,
        AppTheme.accentCyan,
        Colors.lightGreen,
      ];
      return fallbackPalette[index % fallbackPalette.length];
    }

    Widget buildOptionButton(String option, int index) {
      final isSelected = provider.selectedOption == option;
      final isAnswerCorrect = provider.isCorrect;
      final optionAccentColor = resolveOptionColor(option, index);
      
      Color buttonBgColor = Colors.white;
      Color borderOutlineColor = optionAccentColor.withOpacity(0.25);
      Color textColor = AppTheme.textDark;
      Widget? trailingIcon;

      if (isSelected) {
        if (isAnswerCorrect == true) {
          buttonBgColor = const Color(0xFFE8F5E9); // Soft green tinted bg
          borderOutlineColor = Colors.green;
          textColor = Colors.green[800]!;
          trailingIcon = const Icon(Icons.check_circle_rounded, color: Colors.green);
        } else if (isAnswerCorrect == false) {
          buttonBgColor = const Color(0xFFFFEBEE); // Soft red tinted bg
          borderOutlineColor = Colors.red;
          textColor = Colors.red[800]!;
          trailingIcon = const Icon(Icons.cancel_rounded, color: Colors.red);
        }
      } else {
        // Dim other options if user already answered correctly
        if (isAnswerCorrect == true) {
          textColor = AppTheme.textDark.withOpacity(0.4);
        }
      }

      return Padding(
        padding: const EdgeInsets.only(bottom: 12.0),
        child: InkWell(
          onTap: (isAnswerCorrect == true) ? null : () => provider.selectOption(option),
          borderRadius: BorderRadius.circular(16),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: buttonBgColor,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isSelected ? borderOutlineColor : optionAccentColor.withOpacity(0.25),
                width: isSelected ? 2.5 : 1.5,
              ),
              boxShadow: [
                if (isSelected)
                  BoxShadow(
                    color: (isAnswerCorrect == true ? Colors.green : Colors.red).withOpacity(0.15),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  )
                else
                  BoxShadow(
                    color: Colors.black.withOpacity(0.012),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
              ],
            ),
            child: Row(
              children: [
                // Tag indicator matching literal color (or fallback)
                Container(
                  width: 8,
                  height: 24,
                  decoration: BoxDecoration(
                    color: optionAccentColor,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    option,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                      color: textColor,
                    ),
                  ),
                ),
                if (trailingIcon != null) trailingIcon,
              ],
            ),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.cardBg,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: provider.isCorrect == true ? Colors.green.withOpacity(0.3) : Colors.transparent,
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: provider.isCorrect == true
                ? Colors.green.withOpacity(0.08)
                : AppTheme.primaryPurple.withOpacity(0.08),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header showing current question number
          Row(
            children: [
              const Icon(
                Icons.extension_rounded,
                color: AppTheme.accentOrange,
                size: 28,
              ),
              const SizedBox(width: 8),
              Text(
                "Question ${provider.currentQuestionIndex + 1} of ${provider.totalQuestions}",
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppTheme.accentOrange,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            question.question,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppTheme.textDark,
            ),
          ),
          const SizedBox(height: 20),
          
          // Dynamically build the list of options
          ...List.generate(
            question.options.length,
            (index) => buildOptionButton(question.options[index], index),
          ),
          
          // Feedback message
          if (provider.isCorrect != null)
            AnimatedSize(
              duration: const Duration(milliseconds: 200),
              child: Padding(
                padding: const EdgeInsets.only(top: 12.0),
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        provider.isCorrect == true
                            ? Icons.celebration_rounded
                            : Icons.sentiment_very_dissatisfied_rounded,
                        color: provider.isCorrect == true ? Colors.green : Colors.red,
                        size: 24,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          provider.isCorrect == true
                              ? "Yay! You got it correct! 🎉"
                              : "Try Again! 🤔",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: provider.isCorrect == true ? Colors.green[800] : Colors.red[800],
                          ),
                        ),
                      ),
                    ],
                  ).animate().fade().slideY(begin: 0.1, end: 0, duration: 250.ms, curve: Curves.easeOut),
                ),
              ),
            ),

          // Next / Finish action button
          if (provider.isCorrect == true) ...[
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ElevatedButton(
                  onPressed: provider.nextQuestion,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryPurple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 3,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        provider.currentQuestionIndex == provider.totalQuestions - 1
                            ? "Finish Quiz 🏁"
                            : "Next Question ➡️",
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ).animate().scale(duration: 200.ms, curve: Curves.easeOut),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
