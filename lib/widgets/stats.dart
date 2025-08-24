import 'package:flutter/material.dart';

class StatsWidget extends StatelessWidget {
  final int duration;
  final double wpm;
  final double accuracy;
  final int correctChars;
  final int totalChars;

  const StatsWidget({
    Key? key,
    required this.duration,
    required this.wpm,
    required this.accuracy,
    required this.correctChars,
    required this.totalChars,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Text(
            'Statistik Real-time',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Column(
                children: [
                  Text(
                    '${(duration / 1000).toStringAsFixed(1)}s',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                  Text('Waktu'),
                ],
              ),
              Column(
                children: [
                  Text(
                    '${wpm.toStringAsFixed(0)}',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                  Text('WPM'),
                ],
              ),
              Column(
                children: [
                  Text(
                    '${accuracy.toStringAsFixed(1)}%',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.orange,
                    ),
                  ),
                  Text('Akurasi'),
                ],
              ),
              Column(
                children: [
                  Text(
                    '$correctChars/$totalChars',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.purple,
                    ),
                  ),
                  Text('Karakter'),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}