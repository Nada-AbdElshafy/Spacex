import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/launch_data.dart';

class LaunchDetailsScreen extends StatelessWidget {
  final Launch launch;

  const LaunchDetailsScreen({Key? key, required this.launch}) : super(key: key);

  String formatDate(String dateUtc) {
    try {
      final date = DateTime.parse(dateUtc);
      return DateFormat.yMMMMd().format(date);
    } catch (e) {
      return 'Unknown Date';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.deepPurple[900],
        centerTitle: true,
        title: Text(
          launch.name,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // ✅ الصورة بشكل مظبوط (تظهر كاملة)
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: launch.image != null && launch.image!.isNotEmpty
                  ? Image.network(
                launch.image!,
                height: 180,
                width: double.infinity,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Image.network(
                    'https://via.placeholder.com/300x180.png?text=No+Image',
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.contain,
                  );
                },
              )
                  : Image.network(
                'https://via.placeholder.com/300x180.png?text=No+Image',
                height: 180,
                width: double.infinity,
                fit: BoxFit.contain,
              ),
            ),

            const SizedBox(height: 20),

            // ✅ اسم المهمة
            Text(
              launch.name,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 8),

            // ✅ التاريخ
            Text(
              formatDate(launch.dateUtc),
              style: TextStyle(fontSize: 16, color: Colors.grey[400]),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 20),

            // ✅ التفاصيل في Card أنيق
            Card(
              color: Colors.grey[900],
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  launch.details ?? 'No details available for this mission.',
                  style: TextStyle(fontSize: 16, color: Colors.white70),
                  textAlign: TextAlign.justify,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
