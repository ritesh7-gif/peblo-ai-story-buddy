import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:peblo/providers/story_provider.dart';
import 'package:peblo/screens/home_screen.dart';
import 'package:peblo/screens/stories_screen.dart';
import 'package:peblo/screens/profile_screen.dart';
import 'package:peblo/utils/app_theme.dart';
import 'package:google_fonts/google_fonts.dart';

class MainNavigationHolder extends StatelessWidget {
  const MainNavigationHolder({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<StoryProvider>(context);

    final List<Widget> screens = [
      const HomeScreen(),
      const StoriesScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: screens[provider.currentTabIndex],
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          height: 80,
          color: Colors.transparent,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                height: 70,
                child: CustomPaint(
                  painter: CurvedNavigationBarPainter(),
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                height: 70,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Expanded(
                      child: Center(
                        child: _buildNavItem(0, Icons.home_rounded, "Home", provider),
                      ),
                    ),
                    const SizedBox(width: 80),
                    Expanded(
                      child: Center(
                        child: _buildNavItem(2, Icons.person_rounded, "Profile", provider),
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: -16,
                left: MediaQuery.of(context).size.width / 2 - 28,
                child: _buildCenterFloatingItem(1, Icons.auto_stories_rounded, "Stories", provider),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label, StoryProvider provider) {
    final isSelected = provider.currentTabIndex == index;
    final color = isSelected ? AppTheme.primaryPurple : AppTheme.textDark.withOpacity(0.4);

    return InkWell(
      onTap: () => provider.selectTab(index),
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.outfit(
              color: color,
              fontSize: 12,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCenterFloatingItem(int index, IconData icon, String label, StoryProvider provider) {
    final isSelected = provider.currentTabIndex == index;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: () => provider.selectTab(index),
          child: Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              gradient: isSelected
                  ? AppTheme.primaryGradient
                  : LinearGradient(
                      colors: [Colors.grey[300]!, Colors.grey[400]!],
                    ),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: (isSelected ? AppTheme.primaryPurple : Colors.grey).withOpacity(0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(
              icon,
              color: Colors.white,
              size: 26,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: GoogleFonts.outfit(
            color: isSelected ? AppTheme.primaryPurple : AppTheme.textDark.withOpacity(0.4),
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class CurvedNavigationBarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(0, 20);
    
    // Top-left curved corner
    path.quadraticBezierTo(0, 0, 20, 0);
    
    // Top line to dip start
    path.lineTo(size.width * 0.35, 0);
    
    // Smooth wave dip
    path.cubicTo(
      size.width * 0.41, 0,
      size.width * 0.44, 28,
      size.width * 0.50, 28,
    );
    path.cubicTo(
      size.width * 0.56, 28,
      size.width * 0.59, 0,
      size.width * 0.65, 0,
    );
    
    // Top line to right corner
    path.lineTo(size.width - 20, 0);
    
    // Top-right curved corner
    path.quadraticBezierTo(size.width, 0, size.width, 20);
    
    // Right and bottom edges
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    // Shadow
    canvas.drawShadow(
      path,
      Colors.black.withOpacity(0.08),
      6.0,
      true,
    );
    
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
