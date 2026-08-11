import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../main.dart';
import 'add_activity.dart';
import 'package:fl_chart/fl_chart.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final fitnessData = Provider.of<FitnessData>(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fitness Dashboard'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSummaryCard(fitnessData.totalCaloriesToday),
              const SizedBox(height: 20),
              const Text(
                'Weekly Progress',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 200,
                child: BarChart(
                  BarChartData(
                    barGroups: [
                      BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: 8, color: Colors.blue)]),
                      BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 10, color: Colors.blue)]),
                      BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 14, color: Colors.blue)]),
                      BarChartGroupData(x: 3, barRods: [BarChartRodData(toY: 15, color: Colors.blue)]),
                      BarChartGroupData(x: 4, barRods: [BarChartRodData(toY: 13, color: Colors.blue)]),
                      BarChartGroupData(x: 5, barRods: [BarChartRodData(toY: 10, color: Colors.blue)]),
                      BarChartGroupData(x: 6, barRods: [BarChartRodData(toY: 16, color: Colors.blue)]),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Recent Activities',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: fitnessData.activities.length,
                itemBuilder: (context, index) {
                  final activity = fitnessData.activities[index];
                  return ListTile(
                    leading: const Icon(Icons.fitness_center),
                    title: Text(activity.type),
                    subtitle: Text('${activity.duration} mins - ${activity.calories} kcal'),
                    trailing: Text('${activity.date.day}/${activity.date.month}'),
                  );
                },
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => const AddActivityScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildSummaryCard(int calories) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [Colors.blue.shade700, Colors.blue.shade400]),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          children: [
            const Text('Calories Burned Today', style: TextStyle(color: Colors.white, fontSize: 18)),
            const SizedBox(height: 10),
            Text('$calories', style: const TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold)),
            const Text('kcal', style: TextStyle(color: Colors.white, fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
