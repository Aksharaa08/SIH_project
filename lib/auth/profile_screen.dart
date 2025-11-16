import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  // Mock form controllers
  final _nameController = TextEditingController(text: "Magudesh K");
  final _emailController = TextEditingController(text: "magudesh2006@gmail.com");
  final _departmentController = TextEditingController(text: "Computer Science");
  final _contactController = TextEditingController(text: "8838492241");
  String _year = "Third Year";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Profile photo
              const CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage('assets/profile_placeholder.png'),
              ),
              TextButton.icon(
                icon: const Icon(Icons.upload_file),
                label: const Text("Change Photo"),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("File upload not implemented")),
                  );
                },
              ),
              const SizedBox(height: 20),

              // Full name
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: "Full Name *",
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value == null || value.isEmpty ? "Enter your name" : null,
              ),
              const SizedBox(height: 16),

              // Email
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: "Email Address *",
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value == null || value.isEmpty ? "Enter email" : null,
              ),
              const SizedBox(height: 16),

              // Department
              TextFormField(
                controller: _departmentController,
                decoration: const InputDecoration(
                  labelText: "Department *",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),

              // Year Dropdown
              DropdownButtonFormField<String>(
                value: _year,
                decoration: const InputDecoration(
                  labelText: "Year *",
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(value: "First Year", child: Text("First Year")),
                  DropdownMenuItem(value: "Second Year", child: Text("Second Year")),
                  DropdownMenuItem(value: "Third Year", child: Text("Third Year")),
                  DropdownMenuItem(value: "Final Year", child: Text("Final Year")),
                ],
                onChanged: (val) {
                  setState(() => _year = val!);
                },
              ),
              const SizedBox(height: 16),

              // Contact
              TextFormField(
                controller: _contactController,
                decoration: const InputDecoration(
                  labelText: "Contact Number *",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 20),

              // Buttons
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text("Profile updated successfully")),
                          );
                        }
                      },
                      child: const Text("Update Profile"),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text("Change password clicked")),
                        );
                      },
                      child: const Text("Change Password"),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
