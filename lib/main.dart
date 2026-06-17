import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:peblo/providers/story_provider.dart';
import 'package:peblo/screens/main_navigation_holder.dart';
import 'package:peblo/utils/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  runApp(
    ChangeNotifierProvider(
      create: (_) => StoryProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Peblo AI Story Buddy',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const MainNavigationHolder(),
    );
  }
}
