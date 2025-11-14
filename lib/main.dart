import 'package:arcana/pages/intro_Page.dart';
import 'package:arcana/pages/homePage.dart';
import 'package:arcana/pages/notes.dart';
import 'package:arcana/pages/studyMethods.dart';
import 'package:arcana/pages/task.dart';
import 'package:flutter/material.dart';
import 'package:arcana/pages/classSched.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const IntroPage(),
      debugShowCheckedModeBanner: false,
      routes: {
        '/homePage': (context) => const HomePage(),
        '/studyMethods': (context) => const studyMethods(),
        '/task': (context) => const task(),
        '/classSched': (context) => const classSched(),
        '/notes': (context) => const notes(),
      },
    );
  }
}
