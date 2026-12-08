import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class StudentAddingScreen extends ConsumerStatefulWidget {
  const StudentAddingScreen({super.key});

  @override
  ConsumerState<StudentAddingScreen> createState() =>
      _StudentAddingScreenState();
}

class _StudentAddingScreenState extends ConsumerState<StudentAddingScreen> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Student"),
        foregroundColor: Theme.of(context).colorScheme.onPrimaryContainer,
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(8),
          children: [
            TextFormField(
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Enter full name",
                prefixIcon: Icon(Icons.person),
              ),
              validator: (String? text) {
                if (text == null || text.isEmpty) {
                  return "Full name is required";
                }
                return null; // no error, return null
              },
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: FilledButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    // Validated
                  }
                },
                child: const Text("SAVE"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
