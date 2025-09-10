import 'package:flutter/material.dart';

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _subjectController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      // TODO: Integrate your email or backend service here
      final name = _nameController.text;
      final email = _emailController.text;
      final subject = _subjectController.text;
      final message = _messageController.text;

      // For now, show a SnackBar
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Message sent by $name!')),
      );

      // Clear the form
      _formKey.currentState!.reset();
      _nameController.clear();
      _emailController.clear();
      _subjectController.clear();
      _messageController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      color: Theme.of(context).colorScheme.background, // Use the background color from the theme
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           Center(
            child: Text(
              "Contact",
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).brightness == Brightness.light
                    ? Colors.black
                    : Colors.white
              ),
            ),
          ),
          const SizedBox(height: 30),

          // Form container
          Container(
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  _buildTextField(_nameController, 'Full Name'),
                  const SizedBox(height: 12),
                  _buildTextField(_emailController, 'Email', email: true),
                  const SizedBox(height: 12),
                  _buildTextField(_subjectController, 'Subject'),
                  const SizedBox(height: 12),
                  _buildTextField(_messageController, 'Message', maxLines: 5),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.secondary, // Use theme color for the button
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                    ),
                    onPressed: _submitForm,
                    child: const Text(
                      'Submit',
                      style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red, fontSize: 20),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label,
      {bool email = false, int maxLines = 1}) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: Theme.of(context).textTheme.bodyMedium?.color), // Label color from theme
        filled: true,
        fillColor: Theme.of(context).inputDecorationTheme.fillColor, // Fill color from theme
        border: OutlineInputBorder(borderSide: BorderSide(color: Theme.of(context).dividerColor)), // Border color from theme
        enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Theme.of(context).dividerColor)),
        focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Theme.of(context).colorScheme.primary)), // Focus color from theme
      ),
      style: TextStyle(color: Theme.of(context).textTheme.bodyLarge?.color), // Text color from theme
      keyboardType: email ? TextInputType.emailAddress : TextInputType.text,
      maxLines: maxLines,
      validator: (value) {
        if (value == null || value.isEmpty) return 'Please enter $label';
        if (email && !RegExp(r'\S+@\S+\.\S+').hasMatch(value)) return 'Enter a valid email';
        return null;
      },
    );
  }

}

