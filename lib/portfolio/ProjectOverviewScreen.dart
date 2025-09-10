import 'package:flutter/material.dart';

class ProjectOverviewScreen extends StatelessWidget {
  final String projectTitle;
  const ProjectOverviewScreen({super.key, required this.projectTitle});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(projectTitle)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Project Overview",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),

            const SizedBox(height: 20),
            const Text(
              "Platform is the state management for Flutter projects. It has four features:\n"
                  " - state management\n"
                  " - context-less routing\n"
                  " - dependency injection\n"
                  " - reaction (side effects)",
              style: TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 30),
            const Text("Tools & Technologies", style: TextStyle(fontWeight: FontWeight.bold)),
            const Text("- FLUTTER\n- DART"),

            const SizedBox(height: 20),
            const Text("Available Platforms", style: TextStyle(fontWeight: FontWeight.bold)),
            const Text("- Android\n- Ios\n- Windows\n- Linux\n- MacOs"),

            const SizedBox(height: 20),
            const Text("Tags", style: TextStyle(fontWeight: FontWeight.bold)),
            const Text("# package\n# flutter\n# dart\n# state management"),

            const SizedBox(height: 20),
            const Text("Project Links", style: TextStyle(fontWeight: FontWeight.bold)),
            const SelectableText(
              "https://pub.dev/packages/pulse_x\n"
                  "https://github.com/YeLwinOo-Steve/pulse_x",
            ),

            const SizedBox(height: 20),
            const Text("Developer", style: TextStyle(fontWeight: FontWeight.bold)),
            const Text("TANYA MITTAL"),
          ],
        ),
      ),
    );
  }
}
