import 'package:flutter/material.dart';

class ActivitySubmissionScreen extends StatefulWidget {
  const ActivitySubmissionScreen({super.key});

  @override
  State<ActivitySubmissionScreen> createState() => _ActivitySubmissionScreenState();
}

class _ActivitySubmissionScreenState extends State<ActivitySubmissionScreen> {
  final _formKey = GlobalKey<FormState>();
  String? _activityType = "Competition";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Submit Activity")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Activity Title
              TextFormField(
                decoration: const InputDecoration(
                  labelText: "Activity Title *",
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value == null || value.isEmpty ? "Enter activity title" : null,
              ),
              const SizedBox(height: 16),

              // Activity Type
              DropdownButtonFormField<String>(
                value: _activityType,
                decoration: const InputDecoration(
                  labelText: "Activity Type *",
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(value: "Competition", child: Text("Competition")),
                  DropdownMenuItem(value: "Workshop", child: Text("Workshop")),
                  DropdownMenuItem(value: "Hackathon", child: Text("Hackathon")),
                  DropdownMenuItem(value: "Seminar", child: Text("Seminar")),
                  DropdownMenuItem(value: "Other", child: Text("Other")),
                ],
                onChanged: (val) {
                  setState(() => _activityType = val);
                },
              ),
              const SizedBox(height: 16),

              // Description
              TextFormField(
                decoration: const InputDecoration(
                  labelText: "Description",
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 16),

              // Upload Proof Buttons (Mocked)
              const Text("Upload Proof Documents *"),
              const SizedBox(height: 10),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  _uploadButton("Certificate"),
                  _uploadButton("Photos"),
                  _uploadButton("Event Brochure"),
                  _uploadButton("Other Documents"),
                ],
              ),
              const SizedBox(height: 20),

              // Submit Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.upload),
                  label: const Text("Submit Activity"),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Activity submitted ✅")),
                      );
                      Navigator.pop(context);
                    }
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _uploadButton(String label) {
    return OutlinedButton.icon(
      icon: const Icon(Icons.attach_file),
      label: Text(label),
      onPressed: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Upload $label (mocked)")),
        );
      },
    );
  }
}
