import 'package:flutter/material.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final dummyVideos = [
      {"title": "Beach Scene.mp4", "date": "2025-08-01"},
      {"title": "Foggy Road.mp4", "date": "2025-08-05"},
      {"title": "City Night.mp4", "date": "2025-08-09"},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("History"),
        backgroundColor: const Color(0xFF2575FC),
      ),
      body: ListView.builder(
        itemCount: dummyVideos.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.video_file, color: Colors.blue),
            title: Text(dummyVideos[index]["title"]!),
            subtitle: Text("Processed on ${dummyVideos[index]["date"]}"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () => Navigator.pushNamed(context, '/result'),
          );
        },
      ),
    );
  }
}
