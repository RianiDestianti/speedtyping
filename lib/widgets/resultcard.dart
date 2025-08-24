import 'package:flutter/material.dart';

class ResultCardWidget extends StatelessWidget {
  final int duration;
  final double wpm;
  final double accuracy;

  const ResultCardWidget({
    Key? key,
    required this.duration,
    required this.wpm,
    required this.accuracy,
  }) : super(key: key);

  String _getPerformanceText() {
    if (wpm >= 60) return 'Excellent!';
    if (wpm >= 40) return 'Good!';
    if (wpm >= 25) return 'Average';
    return 'Keep practicing!';
  }

  Color _getPerformanceColor() {
    if (wpm >= 60) return Colors.green;
    if (wpm >= 40) return Colors.blue;
    if (wpm >= 25) return Colors.orange;
    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.green[50],
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.green, width: 2),
      ),
      child: Column(
        children: [
          Icon(Icons.check_circle, color: Colors.green, size: 50),
          SizedBox(height: 10),
          Text(
            'Test Selesai!',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Text(
            _getPerformanceText(),
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: _getPerformanceColor(),
            ),
          ),
          SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Column(
                children: [
                  Text(
                    '${(duration / 1000).toStringAsFixed(1)}s',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                  Text('Total Waktu'),
                ],
              ),
              Column(
                children: [
                  Text(
                    '${wpm.toStringAsFixed(0)}',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                  Text('Words Per Minute'),
                ],
              ),
              Column(
                children: [
                  Text(
                    '${accuracy.toStringAsFixed(1)}%',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.orange,
                    ),
                  ),
                  Text('Akurasi'),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}