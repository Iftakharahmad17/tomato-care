import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:tomatodisease/pages/adminFeedbackrecieve.dart';
import 'package:tomatodisease/pages/admintretment.dart';

import 'adminClass.dart';

class AdminCatagury extends StatefulWidget {
  const AdminCatagury({super.key});

  @override
  State<AdminCatagury> createState() => _AdminCataguryState();
}

class _AdminCataguryState extends State<AdminCatagury> {
  Future<void> _logout() async {
    await FirebaseAuth.instance.signOut();
    // Navigate to login screen after logout, adjust the route name if needed
    Navigator.pushReplacementNamed(context, '/login');
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Admin Category', style: TextStyle(color: Colors.white)),
          centerTitle: true,
          backgroundColor: Colors.blue,
          actions: [
            IconButton(
              icon: const Icon(Icons.logout,color: Colors.white,),
              tooltip: 'Logout',
              onPressed: _logout,
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildCategoryCard(
                title: 'User Data',
                icon: Icons.person,
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => AdminDashboard()));
                },
              ),
              const SizedBox(height: 16),
              _buildCategoryCard(
                title: 'User Feedback',
                icon: Icons.feedback,
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => Adminfeedbackrecieve()));
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryCard({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(title, style: const TextStyle(fontSize: 18)),
        trailing: const Icon(Icons.arrow_forward_ios,color: Colors.blue,),
        onTap: onTap,
      ),
    );
  }
}
