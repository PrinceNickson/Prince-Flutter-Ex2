import 'package:flutter/material.dart';

void main() {
  runApp(StepCounterApp());
}

class StepData {
  String title;
  String description;
  double progress; // progress between 0.0 to 1.0
  int steps;

  StepData({
    required this.title,
    required this.description,
    required this.progress,
    required this.steps,
  });
}

class StepCounterApp extends StatelessWidget {
  StepCounterApp({super.key});

  final List<StepData> stepList = [
    StepData(
        title: "Morning Walk",
        description: "Walk around your neighborhood",
        progress: 0.4,
        steps: 4200),
    StepData(
        title: "Afternoon Stroll",
        description: "Light walk after lunch",
        progress: 0.2,
        steps: 2100),
    StepData(
        title: "Evening Jog",
        description: "Jogging in the park",
        progress: 0.6,
        steps: 6100),
    StepData(
        title: "Home Steps",
        description: "Casual steps at home",
        progress: 0.8,
        steps: 8200),
    StepData(
        title: "Goal Progress",
        description: "Daily target completion",
        progress: 0.5,
        steps: 5000),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Step Counter (ListView)",
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Step Counter App"),
          backgroundColor: Colors.teal,
          centerTitle: true,
        ),
        body: ListView.builder(
          itemCount: stepList.length,
          itemBuilder: (context, index) {
            final stepData = stepList[index];
            return Column(
              children: [
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.teal,
                    child: const Icon(Icons.directions_walk, color: Colors.white),
                  ),
                  title: Text(
                    stepData.title,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(stepData.description),
                      const SizedBox(height: 6),
                      LinearProgressIndicator(
                        value: stepData.progress,
                        backgroundColor: Colors.grey[300],
                        color: Colors.teal,
                        minHeight: 6,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "${stepData.steps} steps",
                        style: const TextStyle(
                            fontSize: 14, color: Colors.black54),
                      ),
                    ],
                  ),
                  trailing: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.teal,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text("Step Update"),
                          content: Text(
                              "Nice work! You added more steps to: ${stepData.title} 🚶‍♂️"),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text("OK"),
                            )
                          ],
                        ),
                      );
                    },
                    child: const Text("Update"),
                  ),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content:
                            Text("Selected activity: ${stepData.title}"),
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  },
                ),
                const Divider(),
              ],
            );
          },
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: const Text("Add Steps"),
                content: const Text(
                    "Feature coming soon! You’ll be able to track new walks here 🏃‍♀️"),
                actions: [
                  TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text("OK")),
                ],
              ),
            );
          },
          backgroundColor: Colors.teal,
          icon: const Icon(Icons.add),
          label: const Text("Add Steps"),
        ),
      ),
    );
  }
}
