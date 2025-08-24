import 'package:flutter/material.dart';

class TipsCardWidget extends StatelessWidget {
  const TipsCardWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Tips:',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 5),
            Text('• Fokus pada akurasi, bukan hanya kecepatan'),
            Text('• Gunakan semua jari untuk mengetik'),
            Text('• Jaga postur tubuh yang baik'),
            Text('• Latihan rutin akan meningkatkan kemampuan'),
            SizedBox(height: 10),
            Text(
              'Standar WPM:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text('• Pemula: 15-25 WPM'),
            Text('• Rata-rata: 25-40 WPM'),
            Text('• Baik: 40-60 WPM'),
            Text('• Excellent: 60+ WPM'),
          ],
        ),
      ),
    );
  }
}