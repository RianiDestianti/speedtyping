import 'package:flutter/material.dart';
import '../models/typingtest.dart';
import '../widgets/textdisplay.dart';
import '../widgets/stats.dart';
import '../widgets/resultcard.dart';
import '../widgets/tipscard.dart';

class TypingSpeedTestScreen extends StatefulWidget {
  @override
  _TypingSpeedTestScreenState createState() => _TypingSpeedTestScreenState();
}

class _TypingSpeedTestScreenState extends State<TypingSpeedTestScreen> {
  final TextEditingController _controller = TextEditingController();
  late TypingTestModel _testModel;

  @override
  void initState() {
    super.initState();
    _testModel = TypingTestModel();
    _testModel.generateNewText();
    _controller.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    _controller.dispose();
    _testModel.dispose();
    super.dispose();
  }

  void _onTextChanged() {
    setState(() {
      _testModel.updateUserInput(_controller.text);
    });
  }

  void _generateNewText() {
    setState(() {
      _testModel.generateNewText();
      _controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Typing Speed Test'),
        backgroundColor: Colors.blue,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Ketik teks berikut secepat dan seakurat mungkin:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 20),

            TextDisplayWidget(
              currentText: _testModel.currentText,
              userInput: _testModel.userInput,
            ),

            SizedBox(height: 20),

            TextField(
              controller: _controller,
              enabled: !_testModel.isTestCompleted,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'Mulai ketik di sini...',
                border: OutlineInputBorder(),
                filled: true,
                fillColor: _testModel.isTestCompleted ? Colors.grey[100] : Colors.white,
              ),
              style: TextStyle(fontSize: 16, fontFamily: 'monospace'),
            ),

            SizedBox(height: 20),

            if (_testModel.isTestActive || _testModel.isTestCompleted)
              StatsWidget(
                duration: _testModel.duration,
                wpm: _testModel.wpm,
                accuracy: _testModel.accuracy,
                correctChars: _testModel.correctChars,
                totalChars: _testModel.totalChars,
              ),

            SizedBox(height: 20),

            if (_testModel.isTestCompleted)
              ResultCardWidget(
                duration: _testModel.duration,
                wpm: _testModel.wpm,
                accuracy: _testModel.accuracy,
              ),

            SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: _generateNewText,
              icon: Icon(Icons.refresh),
              label: Text('Teks Baru'),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.all(15),
                textStyle: TextStyle(fontSize: 16),
              ),
            ),

            SizedBox(height: 10),

            TipsCardWidget(),
          ],
        ),
      ),
    );
  }
}