import 'package:flutter/material.dart';

class AddCompetitionScreen extends StatefulWidget {
  const AddCompetitionScreen({super.key});

  @override
  State<AddCompetitionScreen> createState() => _AddCompetitionScreenState();
}

class _AddCompetitionScreenState extends State<AddCompetitionScreen> {
  final _formKey = GlobalKey<FormState>();

  String? _eventLevel = "State";
  String? _achievementOutcome = "Participation";

  DateTime? _fromDate;
  DateTime? _toDate;

  Future<void> _pickDate(BuildContext context, bool isFrom) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );

    if (picked != null) {
      setState(() {
        if (isFrom) {
          _fromDate = picked;
        } else {
          _toDate = picked;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Competition")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Title
              TextFormField(
                decoration: const InputDecoration(
                  labelText: "Title *",
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value == null || value.isEmpty ? "Enter title" : null,
              ),
              const SizedBox(height: 16),

              // Domain
              TextFormField(
                decoration: const InputDecoration(
                  labelText: "Domain",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),

              // Event Level + Institution
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _eventLevel,
                      decoration: const InputDecoration(
                        labelText: "Event Level *",
                        border: OutlineInputBorder(),
                      ),
                      items: const [
                        DropdownMenuItem(
                            value: "College", child: Text("College")),
                        DropdownMenuItem(value: "State", child: Text("State")),
                        DropdownMenuItem(value: "National", child: Text("National")),
                        DropdownMenuItem(value: "International", child: Text("International")),
                      ],
                      onChanged: (val) {
                        setState(() => _eventLevel = val);
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextFormField(
                      decoration: const InputDecoration(
                        labelText: "Institution *",
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Organizer + Location Link
              TextFormField(
                decoration: const InputDecoration(
                  labelText: "Organizer Name",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: "Location Link",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),

              // Dates
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => _pickDate(context, true),
                      child: Text(_fromDate == null
                          ? "From Date *"
                          : "From: ${_fromDate!.day}-${_fromDate!.month}-${_fromDate!.year}"),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => _pickDate(context, false),
                      child: Text(_toDate == null
                          ? "To Date *"
                          : "To: ${_toDate!.day}-${_toDate!.month}-${_toDate!.year}"),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Achievement Outcome
              DropdownButtonFormField<String>(
                value: _achievementOutcome,
                decoration: const InputDecoration(
                  labelText: "Achievement Outcome *",
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(
                      value: "Participation", child: Text("Participation")),
                  DropdownMenuItem(value: "Winner", child: Text("Winner")),
                  DropdownMenuItem(value: "Runner-up", child: Text("Runner-up")),
                ],
                onChanged: (val) {
                  setState(() => _achievementOutcome = val);
                },
              ),
              const SizedBox(height: 16),

              // Certificate Upload (Mock)
              OutlinedButton.icon(
                icon: const Icon(Icons.upload_file),
                label: const Text("Upload Certificate *"),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                    content: Text("File picker not implemented yet"),
                  ));
                },
              ),
              const SizedBox(height: 16),

              // Support Documents
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Attach Support Documents"),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 10,
                    children: [
                      _uploadButton("Event ID Card"),
                      _uploadButton("Participation Photos"),
                      _uploadButton("Event Brochure"),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Consent Checkbox
              Row(
                children: [
                  Checkbox(value: true, onChanged: (_) {}),
                  const Expanded(
                    child: Text(
                      "I certify that the information provided is true and correct.",
                      maxLines: 2,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Submit Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                        content: Text("Competition submitted for attestation"),
                      ));
                      Navigator.pop(context);
                    }
                  },
                  child: const Text("Submit for Attestation"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _uploadButton(String label) {
    return OutlinedButton(
      onPressed: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Upload $label (mocked)")),
        );
      },
      child: Text(label),
    );
  }
}
