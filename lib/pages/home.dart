import 'package:flutter/material.dart';
import 'package:tomatodisease/pages/alert_page.dart';
import 'package:tomatodisease/pages/upload.dart';

import 'list_disease.dart';
import 'login and singup/profileHome.dart';



class Home extends StatefulWidget {
  const Home({Key? key}) : super(key: key);

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _selectedIndex = 0;

  static List<Widget> _widgetOptions = <Widget>[
    const UploadImage(),
    const ListDisease(),
    AlertPage(),
    const Profilehome(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: _widgetOptions.elementAt(_selectedIndex),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: const Icon(Icons.home),
            label: 'Home',
            backgroundColor: Colors.grey[100],
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.list),
            label: 'Diseases',
            backgroundColor: Colors.grey[100],
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.notification_important),
            label: 'Alerts',
            backgroundColor: Colors.grey[100],
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.person),
            label: 'Profile',
            backgroundColor: Colors.grey[100],
          ),
        ],

        currentIndex: _selectedIndex,
        elevation: 10,
        unselectedItemColor: Colors.grey[500],
        selectedItemColor: Colors.blue[800],
        iconSize: 30,
        onTap: _onItemTapped,
      ),
    );
  }
}
