import 'package:flutter/material.dart';

class VideoUploadPage extends StatelessWidget {
  const VideoUploadPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Upload Video"),
        backgroundColor: const Color(0xFF2575FC),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: GestureDetector(
            onTap: () => Navigator.pushNamed(context, '/processing'),
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.blueAccent,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Icon(Icons.video_library, size: 60, color: Colors.white),
                  SizedBox(height: 12),
                  Text(
                    "Tap to Select Video",
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
