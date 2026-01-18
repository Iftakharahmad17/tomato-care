import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:tomatodisease/pages/admin%20catagoury.dart';
import 'package:tomatodisease/pages/info.dart';
import 'package:tomatodisease/pages/home.dart';
import 'package:tomatodisease/pages/loading.dart';
import 'package:tomatodisease/pages/login%20and%20singup/Splash.dart';
import 'package:tomatodisease/pages/login%20and%20singup/singup.dart';
import 'package:tomatodisease/pages/login%20and%20singup/login.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
//    name:"Testing",
    options: const FirebaseOptions(
      apiKey: "AIzaSyBL_OQ4Y5MYetbUYy6oLJKmxXJuhlJtcBI",
      authDomain: "testing-e15d5.firebaseapp.com",
      databaseURL: "https://testing-e15d5-default-rtdb.firebaseio.com",
      projectId: "testing-e15d5",
      storageBucket: "testing-e15d5.appspot.com",
      messagingSenderId: "411537978435",
      appId: "1:411537978435:web:111fe49657cdca57d590f6",
      measurementId: "G-TRE9787PHT",
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const Home(),
        '/loading': (context) => const Loading(),
        '/login': (context) => const Login(),
        '/singup': (context) => const Signup(),
        '/home': (context) => const Home(),
        '/info': (context) => Info(),
        '/admin': (context) => AdminCatagury(),
        '/splash': (context) => Splash(),
      },
    );
  }
}
