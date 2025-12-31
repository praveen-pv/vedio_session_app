import 'package:flutter/material.dart';

class AppointmentsScreen extends StatelessWidget {
  const AppointmentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Upcoming Sessions'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          sessionCard(
            title: "Yoga Session",
            time: "10:00 AM",
            status: "upcoming",
          ),
          sessionCard(
            title: "Meditation Session",
            time: "11:30 AM",
            status: "upcoming",
          ),
        ],
      ),
    );
  }

  Widget sessionCard({
    required String title,
    required String time,
    required String status,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style:
                const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text("Time: $time"),
            Text("Status: $status"),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {},
              child: const Text("Join Session"),
            ),
          ],
        ),
      ),
    );
  }
}
