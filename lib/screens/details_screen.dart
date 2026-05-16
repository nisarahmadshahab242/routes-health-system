import 'package:flutter/material.dart';
import 'feedback_screen.dart';

class DetailsScreen extends StatelessWidget {
  final int heartRate;

  const DetailsScreen({super.key, required this.heartRate});

  @override
  Widget build(BuildContext context) {
    // Determine heart rate status
    String status;
    Color statusColor;
    String recommendation;

    if (heartRate < 60) {
      status = 'Bradycardia (Low Heart Rate)';
      statusColor = Colors.blue;
      recommendation = 'Consult your doctor if you feel dizzy or fatigued.';
    } else if (heartRate <= 100) {
      status = 'Normal Heart Rate';
      statusColor = Colors.green;
      recommendation = 'Keep up the healthy lifestyle!';
    } else {
      status = 'Tachycardia (High Heart Rate)';
      statusColor = Colors.orange;
      recommendation = 'Consider relaxation techniques and consult a doctor.';
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Heart Rate Details'),
        backgroundColor: Colors.purple.shade400,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Summary Card
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    const Text(
                      'Heart Rate Summary',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            const Text(
                              'Measured Rate',
                              style: TextStyle(color: Colors.grey),
                            ),
                            Text(
                              '$heartRate',
                              style: TextStyle(
                                fontSize: 48,
                                fontWeight: FontWeight.bold,
                                color: statusColor,
                              ),
                            ),
                            const Text('BPM'),
                          ],
                        ),
                        Column(
                          children: [
                            const Text(
                              'Normal Range',
                              style: TextStyle(color: Colors.grey),
                            ),
                            const Text(
                              '60-100',
                              style: TextStyle(
                                fontSize: 48,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Text('BPM'),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Status Card
            Card(
              color: statusColor.withOpacity(0.1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          heartRate >= 60 && heartRate <= 100
                              ? Icons.check_circle
                              : Icons.warning,
                          color: statusColor,
                        ),
                        const SizedBox(width: 10),
                        Text(
                          'Status: $status',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: statusColor,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(recommendation),
                  ],
                ),
              ),
            ),

            const Spacer(),

            // Navigation Button to Feedback Page
            ElevatedButton.icon(
              onPressed: () {
                // Navigate to Feedback Page
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const FeedbackScreen(),
                  ),
                );
              },
              icon: const Icon(Icons.feedback),
              label: const Text(
                'Give Feedback',
                style: TextStyle(fontSize: 16),
              ),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: Colors.purple.shade400,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
