import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'AI-Based De-Fogger',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.2,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.amber[400],
        shadowColor: Colors.amberAccent,
        elevation: 4.0,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 238, 201, 92),
              ),
              child: Column(
                children: [
                  ClipOval(
                    child: Image.asset(
                      "assets/profile_fallback.jpg",
                      width: 100,
                      height: 100,
                    ),
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        'Welcome, ',
                        style: TextStyle(fontSize: 16, color: Colors.black),
                      ),
                      Text(
                        'Mr. Username',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            drawerTile(Icons.home, 'Home', context),
            drawerTile(Icons.settings, 'Settings', context),
            drawerTile(Icons.login, 'Login', context),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const SizedBox(height: 64),
            buildUploadCard(
              imagePath: "assets/sample1.webp",
              description:
                  "Click this button to upload your foggy video. Once it's uploaded, our AI will automatically process it and remove the fog, giving you a clearer, sharper version in just a few moments.",
              buttonText: "Upload Video",
              buttonIcon: Icons.upload_file,
              onPressed: null,
            ),
            const SizedBox(height: 44),
            buildUploadCard(
              imagePath: "assets/sample2.avif",
              description:
                  "Tap this button to use your phone’s camera. Just record a foggy scene, and our AI will instantly de-fog the video, enhancing the clarity in real time or right after you finish recording.",
              buttonText: "Open Camera",
              buttonIcon: Icons.photo_camera,
              onPressed: null,
            ),
          ],
        ),
      ),
      backgroundColor: Colors.grey[300],
    );
  }

  Widget drawerTile(IconData icon, String label, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      child: ListTile(
        leading: Icon(icon, color: Colors.black87),
        title: Text(
          label,
          style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        tileColor: Colors.amber[100],
        contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        onTap: () {
          Navigator.pop(context);
        },
      ),
    );
  }
}

Widget buildUploadCard({
  required String imagePath,
  required String description,
  required String buttonText,
  required IconData buttonIcon,
  required VoidCallback? onPressed,
}) {
  return Card(
    elevation: 6,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
    color: Colors.grey[100],
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: Image.asset(
              imagePath,
              width: double.infinity,
              height: 160,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
                  Icon(Icons.broken_image, size: 80, color: Colors.grey),
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 160,
            child: Scrollbar(
              thumbVisibility: true,
              radius: Radius.circular(8),
              thickness: 4,
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Text(
                  description,
                  softWrap: true,
                  overflow: TextOverflow.visible,
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.5,
                    color: Colors.black87,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: onPressed,
            icon: Icon(buttonIcon),
            label: Text(buttonText),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orangeAccent.shade200,
              foregroundColor: Colors.white,
              disabledBackgroundColor: Colors.orangeAccent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
                side: BorderSide(
                  color: const Color.fromARGB(255, 255, 145, 0),
                  width: 2,
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              textStyle: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.1,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
