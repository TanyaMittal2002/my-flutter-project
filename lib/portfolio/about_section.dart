import 'package:flutter/material.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      color: Theme.of(context).scaffoldBackgroundColor,
      width: double.infinity,
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("About Me", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.red)),
          SizedBox(height: 10),
          Text(
            "I am Tanya Mittal, a Mobile Application Developer (Flutter Developer).",
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          Text(
            "Flutter developer with 2+ years of experience in building cross-platform mobile apps for Android and iOS.\n"
                "Skilled in UI design, state management, API integration, and offline data handling.\n"
                "Focused on clean code, performance, and delivering smooth user experiences.",
          ),
          SizedBox(height: 20),
          Text(
            "Technologies I have worked with",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.red),
          ),
          SizedBox(height: 8),
          Text(
            "• Flutter\n"
                "• Dart\n"
                "• Firebase (Auth, Firestore, Cloud Functions)\n"
                "• RESTful APIs\n"
                "• Hive\n"
                "• Git & GitHub\n"
                "• Android Studio, VS Code\n"
                "• State Management: Provider, GetX, Bloc\n"
                "• SQL\n"
                "• Java\n"
                "• Supabase",
          ),
        ],
      ),
    );
  }
}

