import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

class Adminfeedbackrecieve extends StatefulWidget {
  const Adminfeedbackrecieve({super.key});

  @override
  State<Adminfeedbackrecieve> createState() => _AdminfeedbackrecieveState();
}

class _AdminfeedbackrecieveState extends State<Adminfeedbackrecieve> {
  final DatabaseReference _dbRef = FirebaseDatabase.instance.ref().child('feedbacks');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("User Feedback",style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.blue,
      ),
      body: StreamBuilder(
        stream: _dbRef.onValue,
        builder: (context, AsyncSnapshot<DatabaseEvent> snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasData && snapshot.data!.snapshot.value != null) {
            final feedbackMap = Map<String, dynamic>.from(
              snapshot.data!.snapshot.value as Map,
            );

            final feedbackList = feedbackMap.entries.map((entry) {
              final data = Map<String, dynamic>.from(entry.value);
              return {
                'feedback': data['feedback'] ?? '',
                'username': data['username'] ?? 'Unknown User',
                'timestamp': data['timestamp'] ?? '',
              };
            }).toList();

            feedbackList.sort((a, b) => b['timestamp'].compareTo(a['timestamp']));

            return ListView.builder(
              itemCount: feedbackList.length,
              itemBuilder: (context, index) {
                final feedback = feedbackList[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    title: Text(feedback['feedback']),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("By: ${feedback['username']}"),
                        Text("On: ${feedback['timestamp']}"),
                      ],
                    ),
                    leading: const Icon(Icons.feedback, color: Colors.blue),
                  ),
                );
              },
            );
          } else {
            return const Center(child: Text("No feedback received yet."));
          }
        },
      ),
    );
  }
}
