import 'package:flutter/material.dart';
import 'screens/typingspeedtest.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Typing Speed Test',
      theme: ThemeData(primarySwatch: Colors.blue, fontFamily: 'monospace'),
      home: TypingSpeedTestScreen(),
    );
  }
}