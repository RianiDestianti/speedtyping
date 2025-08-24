import 'dart:async';
import 'dart:math';

class TypingTestModel {
  final Random _random = Random();

  final List<String> _sampleTexts = [
    "The quick brown fox jumps over the lazy dog. This sentence contains every letter of the alphabet.",
    "Flutter is Google's UI toolkit for building natively compiled applications for mobile, web, and desktop from a single codebase.",
    "Programming is the process of creating a set of instructions that tell a computer how to perform a task.",
    "Artificial intelligence is intelligence demonstrated by machines, in contrast to the natural intelligence displayed by humans.",
    "The internet has revolutionized the way we communicate, work, and access information in the modern world.",
    "Mobile applications have become an integral part of our daily lives, providing convenience and connectivity.",
    "Technology continues to advance at an unprecedented pace, transforming industries and societies worldwide.",
    "Software development requires logical thinking, problem-solving skills, and attention to detail.",
  ];

  String _currentText = "";
  String _userInput = "";
  bool _isTestActive = false;
  bool _isTestCompleted = false;
  DateTime? _startTime;
  DateTime? _endTime;
  int _duration = 0;
  double _wpm = 0.0;
  double _accuracy = 0.0;
  int _correctChars = 0;
  int _totalChars = 0;
  Timer? _timer;

  // Getters
  String get currentText => _currentText;
  String get userInput => _userInput;
  bool get isTestActive => _isTestActive;
  bool get isTestCompleted => _isTestCompleted;
  int get duration => _duration;
  double get wpm => _wpm;
  double get accuracy => _accuracy;
  int get correctChars => _correctChars;
  int get totalChars => _totalChars;

  void generateNewText() {
    _currentText = _sampleTexts[_random.nextInt(_sampleTexts.length)];
    _userInput = "";
    _isTestActive = false;
    _isTestCompleted = false;
    _startTime = null;
    _endTime = null;
    _duration = 0;
    _wpm = 0.0;
    _accuracy = 0.0;
    _correctChars = 0;
    _totalChars = 0;
    _timer?.cancel();
  }

  void updateUserInput(String input) {
    _userInput = input;

    if (!_isTestActive && _userInput.isNotEmpty) {
      _startTest();
    }

    if (_isTestActive) {
      _calculateStats();

      if (_userInput.length >= _currentText.length) {
        _endTest();
      }
    }
  }

  void _startTest() {
    _isTestActive = true;
    _startTime = DateTime.now();

    _timer = Timer.periodic(Duration(milliseconds: 100), (timer) {
      if (_isTestActive) {
        _duration = DateTime.now().difference(_startTime!).inMilliseconds;
      }
    });
  }

  void _endTest() {
    _isTestActive = false;
    _isTestCompleted = true;
    _endTime = DateTime.now();
    _timer?.cancel();
    _calculateFinalStats();
  }

  void _calculateStats() {
    _totalChars = _userInput.length;
    _correctChars = 0;

    for (int i = 0; i < _userInput.length && i < _currentText.length; i++) {
      if (_userInput[i] == _currentText[i]) {
        _correctChars++;
      }
    }

    if (_totalChars > 0) {
      _accuracy = (_correctChars / _totalChars) * 100;
    }

    if (_duration > 0) {
      double minutes = _duration / 60000.0;
      int words = (_correctChars / 5).round();
      _wpm = words / minutes;
    }
  }

  void _calculateFinalStats() {
    _totalChars = _currentText.length;
    _correctChars = 0;

    int minLength = _userInput.length < _currentText.length
        ? _userInput.length
        : _currentText.length;

    for (int i = 0; i < minLength; i++) {
      if (_userInput[i] == _currentText[i]) {
        _correctChars++;
      }
    }

    _accuracy = (_correctChars / _currentText.length) * 100;

    if (_endTime != null && _startTime != null) {
      double minutes = _endTime!.difference(_startTime!).inMilliseconds / 60000.0;
      int words = (_correctChars / 5).round();
      _wpm = words / minutes;
    }
  }

  void dispose() {
    _timer?.cancel();
  }
}