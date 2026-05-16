import 'package:flutter/material.dart';
import 'heart_rate_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  String? feedbackResult;
  int? lastHeartRate;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Health Monitor Dashboard'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.blue.shade50, Colors.white],
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Health Icon
                Icon(Icons.favorite, size: 80, color: Colors.red.shade400),
                const SizedBox(height: 20),
                const Text(
                  'Smart Health Monitor',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Track your vital signs easily',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
                const SizedBox(height: 40),

                // Display returned feedback result
                if (feedbackResult != null)
                  Card(
                    color: feedbackResult == 'Good'
                        ? Colors.green.shade50
                        : Colors.orange.shade50,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          Text(
                            'Last Reading: ${lastHeartRate ?? "?"} BPM',
                            style: const TextStyle(fontSize: 16),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Feedback: $feedbackResult',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: feedbackResult == 'Good'
                                  ? Colors.green
                                  : Colors.orange,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                const SizedBox(height: 30),

                // Main Navigation Button
                ElevatedButton.icon(
                  onPressed: () async {
                    // Navigate to Heart Rate Page and wait for result
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HeartRateScreen(),
                      ),
                    );

                    // Capture result from Feedback Page
                    if (result != null && mounted) {
                      setState(() {
                        feedbackResult = result['feedback'];
                        lastHeartRate = result['heartRate'];
                      });

                      // Print to console
                      print('===== Feedback Received =====');
                      print('Heart Rate: ${result['heartRate']} BPM');
                      print('Feedback: ${result['feedback']}');
                      print('=============================');
                    }
                  },
                  icon: const Icon(Icons.monitor_heart),
                  label: const Text(
                    'Start Health Check',
                    style: TextStyle(fontSize: 18),
                  ),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 16,
                    ),
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
