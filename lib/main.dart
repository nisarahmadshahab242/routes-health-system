import 'package:flutter/material.dart';
import 'screens/dashboard_screen.dart';
import 'screens/heart_rate_screen.dart';
import 'screens/details_screen.dart';
import 'screens/feedback_screen.dart';

void main() {
  runApp(const SmartHealthApp());
}

class SmartHealthApp extends StatelessWidget {
  const SmartHealthApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Health Monitor',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      // Named routes implementation (Bonus)
      initialRoute: '/',
      routes: {
        '/': (context) => const DashboardScreen(),
        '/heart': (context) => const HeartRateScreen(),
        '/feedback': (context) => const FeedbackScreen(),
      },
      // onGenerateRoute for advanced navigation (Bonus)
      onGenerateRoute: (settings) {
        if (settings.name == '/details') {
          final args = settings.arguments as int;
          return MaterialPageRoute(
            builder: (context) => DetailsScreen(heartRate: args),
          );
        }
        return null;
      },
    );
  }
}
