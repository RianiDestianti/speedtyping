import 'package:flutter/material.dart';

class TextDisplayWidget extends StatelessWidget {
  final String currentText;
  final String userInput;

  const TextDisplayWidget({
    Key? key,
    required this.currentText,
    required this.userInput,
  }) : super(key: key);

  Color _getCharColor(int index) {
    if (index >= userInput.length) {
      return Colors.grey;
    }

    if (userInput[index] == currentText[index]) {
      return Colors.green;
    } else {
      return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(10),
        color: Colors.grey[50],
      ),
      child: RichText(
        text: TextSpan(
          style: TextStyle(fontSize: 18, fontFamily: 'monospace'),
          children: currentText.split('').asMap().entries.map((entry) {
            int index = entry.key;
            String char = entry.value;

            return TextSpan(
              text: char,
              style: TextStyle(
                color: _getCharColor(index),
                backgroundColor: index == userInput.length
                    ? Colors.blue[200]
                    : Colors.transparent,
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}