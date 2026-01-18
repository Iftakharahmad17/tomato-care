import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(title: const Text('Admin Dashboard',style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.blue,
      ),
      body: DefaultTabController(
        length: 2,
        child: Column(
          children: [
            Expanded(
              child: TabBarView(
                children: [
                  _buildSignupsList(),
                  _buildProfilesList(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSignupsList() {
    return StreamBuilder<QuerySnapshot>(
      stream: _firestore
          .collection('admin_notifications')
          .where('type', isEqualTo: 'new_signup')
          .orderBy('timestamp', descending: true)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        return ListView.builder(
          itemCount: snapshot.data!.docs.length,
          itemBuilder: (context, index) {
            final doc = snapshot.data!.docs[index];
            return Card(
              child: ListTile(
                title: Text(doc['name']),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Email: ${doc['email']}'),
                    Text('Phone: ${doc['phone']}'),
                    Text('Status: ${doc['status']}'),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildProfilesList() {
    return StreamBuilder<QuerySnapshot>(
      stream: _firestore
          .collection('admin_notifications')
          .where('type', isEqualTo: 'profile_completed')
          .orderBy('timestamp', descending: true)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        return ListView.builder(
          itemCount: snapshot.data!.docs.length,
          itemBuilder: (context, index) {
            final doc = snapshot.data!.docs[index];
            final profile = doc['profileData'];
            return Card(
              child: ListTile(
                title: Text(profile['fullName']),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(profile['email']),
                    Text(profile['phone']),
                    Text('Status: ${doc['status']}'),
                  ],
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.check, color: Colors.green),
                      onPressed: () => _approveProfile(doc.id, doc['userId']),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.red),
                      onPressed: () => _rejectProfile(doc.id),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _approveSignup(String docId) async {
    await _firestore.collection('admin_notifications').doc(docId).update({
      'status': 'approved',
      'approvedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> _rejectSignup(String docId) async {
    await _firestore.collection('admin_notifications').doc(docId).update({
      'status': 'rejected',
      'rejectedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> _approveProfile(String docId, String userId) async {
    await _firestore.collection('admin_notifications').doc(docId).update({
      'status': 'approved',
      'approvedAt': FieldValue.serverTimestamp(),
    });
    await _firestore.collection('users').doc(userId).update({
      'status': 'approved',
    });
  }

  Future<void> _rejectProfile(String docId) async {
    await _firestore.collection('admin_notifications').doc(docId).update({
      'status': 'rejected',
      'rejectedAt': FieldValue.serverTimestamp(),
    });
  }
}
