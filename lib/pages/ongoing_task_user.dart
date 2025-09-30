import 'package:flutter/material.dart';

import 'app_theme.dart';

class OngoingUserTasks extends StatelessWidget {
  final List<Map<String, String>> tasks = [
    {
      'id': '001',
      'title': 'Sales Report',
      'due': '21 Mar, 2025',
      'target': '7 Apr, 2025',
      'status': 'In Progress'
    },
    {
      'id': '002',
      'title': 'Marketing Analysis',
      'due': '22 Mar, 2025',
      'target': '8 Apr, 2025',
      'status': 'Completed'
    },
    {
      'id': '003',
      'title': 'Customer Insights',
      'due': '23 Mar, 2025',
      'target': '9 Apr, 2025',
      'status': 'Expired'
    },
    {
      'id': '004',
      'title': 'Financial Audit',
      'due': '24 Mar, 2025',
      'target': '10 Apr, 2025',
      'status': 'In Progress'
    },
  ];

  OngoingUserTasks({super.key});

  Color getStatusColor(String status) {
    switch (status) {
      case 'Completed':
        return Colors.green;
      case 'Expired':
        return Colors.red;
      case 'In Progress':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Ongoing Tasks",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold,
                    fontFamily: AppTheme.fontName),
              ),
              /*TextButton(
                onPressed: () {},
                child: const Text("See all →",
                    style: TextStyle(color: Colors.grey)),
              ),*/
            ],
          ),
        ),
        // Task List with Fixed Height
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                final task = tasks[index];
                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${task['id']}  ${task['title']}',
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold, fontFamily:  AppTheme.fontName),
                        ),
                        const SizedBox(height: 6),
                        Text('Due Date: ${task['due']}'),
                        Text('Target Date: ${task['target']}'),
                        const SizedBox(height: 8),
                        Align(
                          alignment: Alignment.centerRight,
                          child: Chip(
                            label: Text(
                              task['status']!,
                              style: const TextStyle(color: Colors.white, fontFamily:  AppTheme.fontName),
                            ),
                            backgroundColor: getStatusColor(task['status']!),
                          ),
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
