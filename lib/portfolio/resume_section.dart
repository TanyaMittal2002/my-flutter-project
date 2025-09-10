import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'package:flutter_pdfview/flutter_pdfview.dart';

class ResumeSection extends StatefulWidget {
  const ResumeSection({super.key});

  @override
  _ResumeSectionState createState() => _ResumeSectionState();
}

class _ResumeSectionState extends State<ResumeSection> {
  String? resumeFilePath;

  @override
  void initState() {
    super.initState();
    _loadResumeFromAssets();
  }

  Future<void> _loadResumeFromAssets() async {
    final byteData = await rootBundle.load('assets/tanya_resume.pdf');
    final tempDir = await getTemporaryDirectory();
    final file = File('${tempDir.path}/resume.pdf');
    await file.writeAsBytes(byteData.buffer.asUint8List());
    setState(() {
      resumeFilePath = file.path;
    });
  }

  void _showDownloadConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Are you sure?"),
          content: const Text("Do you want to download or view your resume?"),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _viewResume();
              },
              child: const Text("Download"),
            ),
          ],
        );
      },
    );
  }

  void _viewResume() {
    if (resumeFilePath != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ResumeViewerPage(filePath: resumeFilePath!),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Resume",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          const Text("Download or view my resume from the link below."),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: resumeFilePath != null
                ? () => _showDownloadConfirmation(context)
                : null,
            child: const Text('Download/View Resume'),
          ),
        ],
      ),
    );
  }
}

class ResumeViewerPage extends StatelessWidget {
  final String filePath;

  const ResumeViewerPage({super.key, required this.filePath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('View Resume')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: PDFView(
          filePath: filePath,
        ),
      ),
    );
  }
}