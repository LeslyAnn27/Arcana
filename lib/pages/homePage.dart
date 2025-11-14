import 'package:arcana/pages/classSched.dart';
import 'package:arcana/pages/notes.dart';
import 'package:arcana/pages/studyMethods.dart';
import 'package:arcana/pages/task.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentindex = 0;
  final pages = [const classSched(), const notes(), const task(), const studyMethods()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          elevation: 3,
          backgroundColor: const Color(0xFFA1887F),
          title: const Text(
            'Arcana',
            style: TextStyle(
              fontSize: 50,
              color: Colors.white,
            ),
          ),
          centerTitle: true,
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: currentindex,
          iconSize: 30,
          selectedFontSize: 15,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
          onTap: (value) {
            currentindex = value;
            setState(() {});
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.event_note),
              label: 'Class Schedule',
              backgroundColor: Color(0xFFA1887F),
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.sticky_note_2_outlined),
              label: 'Notes',
              backgroundColor: Color(0xFFA1887F),
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.queue_outlined),
              label: 'Task',
              backgroundColor: Color(0xFFA1887F),
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.lightbulb_outline_sharp),
              label: 'Study Methods',
              backgroundColor: Color(0xFFA1887F),
            ),
          ],
        ),
        body: pages[currentindex]);
  }
}
