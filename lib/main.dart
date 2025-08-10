import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/home_page.dart';
import 'screens/video_upload_page.dart';
import 'screens/camera_capture_page.dart';
import 'screens/processing_page.dart';
import 'screens/result_page.dart';
import 'screens/history_page.dart';
import 'screens/profile_settings_page.dart';

void main() {
  runApp(const VideoDefoggerApp());
}

class VideoDefoggerApp extends StatelessWidget {
  const VideoDefoggerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AI Video De-fogger',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/onboarding': (context) => const OnboardingScreens(),
        '/home': (context) => const HomePage(),
        '/upload': (context) => const VideoUploadPage(),
        '/camera': (context) => const CameraCapturePage(),
        '/processing': (context) => const ProcessingPage(),
        '/result': (context) => const ResultPage(),
        '/history': (context) => const HistoryPage(),
        '/profile': (context) => const ProfileSettingsPage(),
      },
    );
  }
}
