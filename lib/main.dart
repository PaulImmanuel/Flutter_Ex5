import 'package:flutter/material.dart';
import 'video_add_screen.dart'; // We will create this
import 'video_result_screen.dart'; // We will create this

void main() {
  runApp(MaterialApp(
    title: "Educational Video App", // Changed title
    initialRoute: '/',
    routes: {
      // Screen 1: The input form
      '/': (context) => const VideoAddScreen(), // Changed
      // Screen 2: The result display
      '/result': (context) => const VideoResultScreen(), // Changed
    },
  ));
}