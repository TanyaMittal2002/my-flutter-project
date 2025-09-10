import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HomeSection extends StatelessWidget {
  const HomeSection({super.key});

  void _launch(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      throw 'Could not launch $url'; // Handle error if URL can't be opened
    }
  }

  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      width: double.infinity,
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text("TANYA MITTAL", style: Theme.of(context).textTheme.displaySmall),
          const SizedBox(height: 10),
          const Text("Flutter Developer", style: TextStyle(fontSize: 20)),
          const SizedBox(height: 10),

          // ✅ Email row with icon
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: const [
              Icon(Icons.email, size: 20, color: Colors.red),
              SizedBox(width: 8),
              Text(
                "tm5567986@gmail.com",
                style: TextStyle(fontSize: 16),
              ),
            ],
          ),
          SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: const [
              Icon(Icons.location_on, size: 20, color: Colors.red),
              SizedBox(width: 8),
              Text(
                "Gurgaon, Haryana",
                style: TextStyle(fontSize: 16),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: const Icon(FontAwesomeIcons.linkedin),
                onPressed: () => _launch("https://www.linkedin.com/in/tanya-mittal-18479b302/"),
              ),
              IconButton(
                icon: const Icon(Icons.code),
                onPressed: () => _launch("https://github.com/yourprofile"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
