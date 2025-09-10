import 'package:flutter/material.dart';
import 'package:portfolio/portfolio/about_section.dart';
import 'package:portfolio/portfolio/contact_section.dart';
import 'package:portfolio/portfolio/home_screen.dart';
import 'package:portfolio/portfolio/project_card.dart';
import 'package:portfolio/portfolio/resume_section.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();


  await Supabase.initialize(
    url: 'https://mnzitpexfkgonzfvilcz.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im1ueml0cGV4Zmtnb256ZnZpbGN6Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTc1MTc5MDYsImV4cCI6MjA3MzA5MzkwNn0.OYV9XSahcJ2Bt1PNjkwrndAVj8i9D7I_s3XXCI3UzLk', // API Keys tab se "anon public"
  );

  runApp(const PortfolioApp());
}

class PortfolioApp extends StatefulWidget {
  const PortfolioApp({super.key});

  @override
  State<PortfolioApp> createState() => _PortfolioAppState();
}

class _PortfolioAppState extends State<PortfolioApp> {
  bool isDarkTheme = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Portfolio',
      theme: isDarkTheme ? ThemeData.dark() : ThemeData.light(),
      home: PortfolioHomePage(
        isDarkTheme: isDarkTheme,
        onThemeChanged: (value) => setState(() => isDarkTheme = value),
      ),
    );
  }
}

class PortfolioHomePage extends StatefulWidget {
  final bool isDarkTheme;
  final ValueChanged<bool> onThemeChanged;
  const PortfolioHomePage({super.key, required this.isDarkTheme, required this.onThemeChanged});

  @override
  State<PortfolioHomePage> createState() => _PortfolioHomePageState();
}

class _PortfolioHomePageState extends State<PortfolioHomePage> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey homeKey = GlobalKey();
  final GlobalKey aboutKey = GlobalKey();
  final GlobalKey projectsKey = GlobalKey();
  final GlobalKey resumeKey = GlobalKey();
  final GlobalKey contactKey = GlobalKey();

  void scrollToSection(GlobalKey key) {
    Scrollable.ensureVisible(
      key.currentContext!,
      duration: const Duration(milliseconds: 500),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // ✅ Welcome text
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
              child: const Text(
                "Welcome to my Portfolio !",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),

            // ✅ Navigation Bar (also fix overflow here as mentioned before)
            Material(
              elevation: 4,
              color: Theme.of(context).appBarTheme.backgroundColor ??
                  Theme.of(context).scaffoldBackgroundColor,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      TextButton(onPressed: () => scrollToSection(homeKey), child: const Text("Home")),
                      TextButton(onPressed: () => scrollToSection(aboutKey), child: const Text("About")),
                      TextButton(onPressed: () => scrollToSection(projectsKey), child: const Text("Projects")),
                      TextButton(onPressed: () => scrollToSection(resumeKey), child: const Text("Resume")),
                      TextButton(onPressed: () => scrollToSection(contactKey), child: const Text("Contact")),

                      const SizedBox(width: 20),

                      Row(
                        children: [
                          Icon(widget.isDarkTheme ? Icons.dark_mode : Icons.light_mode),
                          Switch(
                            value: widget.isDarkTheme,
                            onChanged: widget.onThemeChanged,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // ✅ Main content
            Expanded(
              child: SingleChildScrollView(
                controller: _scrollController,
                child: Column(
                  children: [
                    HomeSection(key: homeKey),
                    AboutSection(key: aboutKey),
                    ProjectsSection(key: projectsKey),
                    ResumeSection(key: resumeKey),
                    ContactSection(key: contactKey),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }


}

