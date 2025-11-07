// lib/video_add_screen.dart

import 'package:flutter/material.dart';
import 'video_data_model.dart'; // Import our new Video model

// Renamed from ExpenseScreen
class VideoAddScreen extends StatefulWidget {
  const VideoAddScreen({super.key});
  @override
  State<VideoAddScreen> createState() => _VideoAddScreenState();
}

// Renamed from _ExpenseScreenState
class _VideoAddScreenState extends State<VideoAddScreen> {
  final _formkey = GlobalKey<FormState>();
  // Renamed controllers
  final _titleController = TextEditingController();
  final _urlController = TextEditingController();
  final _subjectController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Video Details"), // Changed title
        backgroundColor: Colors.blue, // Changed color
      ),
      body: Container(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formkey,
          child: SingleChildScrollView(
            // Added SingleChildScrollView like the original
            child: Column(
              children: [
                TextFormField(
                  controller: _titleController,
                  keyboardType: TextInputType.text,
                  decoration: const InputDecoration(
                    labelText: "Video Title:",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Enter your Video Title";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: _urlController,
                  keyboardType: TextInputType.url,
                  decoration: const InputDecoration(
                    labelText: "Video URL:",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Enter your Video URL";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: _subjectController,
                  keyboardType: TextInputType.text,
                  decoration: const InputDecoration(
                    labelText: "Subject:",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Enter your Subject";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue, // Changed color
                      foregroundColor: Colors.white),
                  onPressed: () {
                    if (_formkey.currentState!.validate()) {
                      // Create our new Video object
                      final video = Video(
                        title: _titleController.text,
                        url: _urlController.text,
                        subject: _subjectController.text,
                      );
                      // Navigate to the '/result' screen, passing
                      // the 'video' object as an argument.
                      Navigator.pushNamed(
                        context,
                        '/result',
                        arguments: video,
                      );
                    }
                  },
                  child: const Text("Submit Video"), // Changed text
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}