import 'package:flutter/material.dart';

class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({super.key});

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  String? selectedFeedback;
  String customFeedback = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Feedback'),
        backgroundColor: Colors.green.shade400,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.health_and_safety, size: 60, color: Colors.green),
            const SizedBox(height: 10),
            const Text(
              'How was your experience?',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'Your feedback helps us improve!',
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 30),

            // Bonus: Input field for custom feedback
            TextField(
              decoration: InputDecoration(
                labelText: 'Additional Comments (Optional)',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                prefixIcon: const Icon(Icons.comment),
              ),
              maxLines: 3,
              onChanged: (value) {
                customFeedback = value;
              },
            ),

            const SizedBox(height: 30),

            const Text(
              'Rate your experience:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            // Two Buttons for Good/Bad feedback
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Good Button
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ElevatedButton.icon(
                      onPressed: () {
                        setState(() {
                          selectedFeedback = 'Good';
                        });
                        // Return result to Dashboard
                        Navigator.pop(context, {
                          'feedback': 'Good',
                          'comments': customFeedback,
                        });
                      },
                      icon: const Icon(Icons.thumb_up),
                      label: const Text('Good', style: TextStyle(fontSize: 18)),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                    ),
                  ),
                ),

                // Bad Button
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ElevatedButton.icon(
                      onPressed: () {
                        setState(() {
                          selectedFeedback = 'Bad';
                        });
                        // Return result to Dashboard
                        Navigator.pop(context, {
                          'feedback': 'Bad',
                          'comments': customFeedback,
                        });
                      },
                      icon: const Icon(Icons.thumb_down),
                      label: const Text('Bad', style: TextStyle(fontSize: 18)),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Show selected feedback preview
            if (selectedFeedback != null)
              Card(
                color: selectedFeedback == 'Good'
                    ? Colors.green.shade50
                    : Colors.red.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    children: [
                      Icon(
                        selectedFeedback == 'Good'
                            ? Icons.check_circle
                            : Icons.error,
                        color: selectedFeedback == 'Good'
                            ? Colors.green
                            : Colors.red,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        'Selected: $selectedFeedback',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
