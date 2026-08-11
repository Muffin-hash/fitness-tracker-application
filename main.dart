import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'models/activity.dart';
import 'screens/dashboard.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => FitnessData(),
      child: const FitnessTrackerApp(),
    ),
  );
}

class FitnessData extends ChangeNotifier {
  final List<Activity> _activities = [
    Activity(id: '1', type: 'Running', duration: 30, calories: 300, date: DateTime.now()),
    Activity(id: '2', type: 'Cycling', duration: 45, calories: 450, date: DateTime.now().subtract(const Duration(days: 1))),
  ];

  List<Activity> get activities => [..._activities];

  void addActivity(Activity activity) {
    _activities.add(activity);
    notifyListeners();
  }

  int get totalCaloriesToday {
    final today = DateTime.now();
    return _activities
        .where((a) => a.date.year == today.year && a.date.month == today.month && a.date.day == today.day)
        .fold(0, (sum, item) => sum + item.calories);
  }
}

class FitnessTrackerApp extends StatelessWidget {
  const FitnessTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fitness Tracker',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const DashboardScreen(),
    );
  }
}
