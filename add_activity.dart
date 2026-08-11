import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../main.dart';
import '../models/activity.dart';

class AddActivityScreen extends StatefulWidget {
  const AddActivityScreen({super.key});

  @override
  State<AddActivityScreen> createState() => _AddActivityScreenState();
}

class _AddActivityScreenState extends State<AddActivityScreen> {
  final _formKey = GlobalKey<FormState>();
  String _type = 'Running';
  double _duration = 0;
  int _calories = 0;

  void _saveForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      Provider.of<FitnessData>(context, listen: false).addActivity(
        Activity(
          id: DateTime.now().toString(),
          type: _type,
          duration: _duration,
          calories: _calories,
          date: DateTime.now(),
        ),
      );
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Activity')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: const InputDecoration(labelText: 'Activity Type (e.g., Running, Gym)'),
                validator: (value) => value!.isEmpty ? 'Please enter a type' : null,
                onSaved: (value) => _type = value!,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Duration (minutes)'),
                keyboardType: TextInputType.number,
                validator: (value) => value!.isEmpty ? 'Please enter duration' : null,
                onSaved: (value) => _duration = double.parse(value!),
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Calories Burned'),
                keyboardType: TextInputType.number,
                validator: (value) => value!.isEmpty ? 'Please enter calories' : null,
                onSaved: (value) => _calories = int.parse(value!),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saveForm,
                child: const Text('Save Activity'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
