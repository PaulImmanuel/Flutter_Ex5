// lib/video_result_screen.dart

import 'package:flutter/material.dart';
import 'video_data_model.dart'; // Import our Video model

// Renamed from ExpenseResultScreen
class VideoResultScreen extends StatelessWidget {
  const VideoResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // This line is the key: it receives the 'arguments'
    // passed from the previous screen and casts it as a 'Video' object.
    final video = ModalRoute.of(context)!.settings.arguments as Video;

    // --- This is our new "Error Condition" logic ---
    // We'll check if the subject is "Games" (case-insensitive)
    bool isNotEducational = video.subject.trim().toLowerCase() == 'games';
    // --- End of new logic ---

    return Scaffold(
      appBar: AppBar(
        title: const Text("Video Submission Result"), // Changed title
        backgroundColor: Colors.blue, // Changed color
      ),
      body: Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            
            // --- This is the new conditional Card ---
            // It mimics the "Remaining Balance" card from the original
            Card(
              elevation: 4,
              margin: const EdgeInsets.all(10),
              // Change color based on the logic
              color: isNotEducational ? Colors.red[50] : Colors.green[50],
              child: ListTile(
                // Change icon and color based on the logic
                leading: Icon(
                  isNotEducational ? Icons.warning_amber_rounded : Icons.check_circle,
                  color: isNotEducational ? Colors.red : Colors.green,
                ),
                // Show a different message based on the logic
                title: Text(
                  isNotEducational
                      ? "Warning: Subject might not be educational"
                      : "Video Added Successfully!",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: isNotEducational ? Colors.red[700] : Colors.green[700],
                  ),
                ),
                subtitle: Text(
                  isNotEducational
                      ? "Please review the video category."
                      : "Data passed from the previous screen.",
                ),
              ),
            ),
            // --- End of new conditional card ---

            Card(
              elevation: 4,
              margin: const EdgeInsets.all(10),
              child: ListTile(
                leading: const Icon(Icons.title), // Changed icon
                title: const Text("Video Title"),
                subtitle: Text(video.title), // Use data from 'video' object
              ),
            ),
            Card(
              elevation: 4,
              margin: const EdgeInsets.all(10),
              child: ListTile(
                leading: const Icon(Icons.link), // Changed icon
                title: const Text("Video URL"),
                subtitle: Text(video.url), // Use data from 'video' object
              ),
            ),
            Card(
              elevation: 4,
              margin: const EdgeInsets.all(10),
              child: ListTile(
                leading: const Icon(Icons.subject), // Changed icon
                title: const Text("Subject"),
                subtitle: Text(video.subject), // Use data from 'video' object
              ),
            ),
          ],
        ),
      ),
    );
  }
}