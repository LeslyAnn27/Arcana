import 'package:flutter/material.dart';

class studyMethods extends StatelessWidget {
  const studyMethods({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            const SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: const Color(0xFFEEE3CB),
              ),
              width: 400,
              height: 200,
              child: const Column(
                children: [
                  SizedBox(height: 10),
                  Text(
                    'Blurting Method',
                    style: TextStyle(
                        color: Color(0xFF371D10),
                        fontSize: 30,
                        fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: 20),
                  Text(
                    '         A study technique that involves reading your notes, writing down everything you can remember without looking at your notes, and then using another pen to write down key points you missed. ',
                    style: TextStyle(
                        color: Color(0xFF795c34),
                        fontSize: 18,
                        fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: const Color(0xFFD3D0C9),
              ),
              width: 400,
              height: 250,
              child: const Column(
                children: [
                  SizedBox(height: 10),
                  Text(
                    'Feynman Technique',
                    style: TextStyle(
                        color: Color(0xFFFFFFFF),
                        fontSize: 30,
                        fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: 20),
                  Text(
                    '         A study method that involves writing down a subject or concept you are studying, describing it in your own words as if you were teaching it to someone else, reviewing your notes for errors, and revising any complicated language or technical jargon to make it easier to understand',
                    style: TextStyle(
                        color: Color(0xFF795c34),
                        fontSize: 18,
                        fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: const Color(0xFFDAC09B),
              ),
              width: 400,
              height: 250,
              child: const Column(
                children: [
                  SizedBox(height: 10),
                  Text(
                    'Pomodoro Technique',
                    style: TextStyle(
                        color: Color(0xFF6D4C41),
                        fontSize: 30,
                        fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: 20),
                  Text(
                    '         A time management method that involves breaking down work into intervals of 25 minutes, called pomodoros, followed by a short break of 5 minutes. After completing four pomodoros, a longer break of 15-30 minutes is taken. This technique is designed to improve focus and productivity by providing structured breaks and reducing distractions.',
                    style: TextStyle(
                        color: Color(0xFFfff6ed),
                        fontSize: 18,
                        fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: const Color(0xFFc0a290),
              ),
              width: 400,
              height: 360,
              child: const Column(
                children: [
                  SizedBox(height: 10),
                  Text(
                    'Iversion study method',
                    style: TextStyle(
                        color: Color(0xFF371D10),
                        fontSize: 30,
                        fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: 20),
                  Text(
                    '         A learning approach that Involves studying a topic by focusing on its opposite or Inverse. This technique can help identify blind spots, biases, or assumptions, and encourage critical thinking and problem-solving by considering alternative perspectives. Inversion learning can also be used to break down difficult tasks into small, manageable steps, making them easier to understand and complete. By starting with the most challenging aspect of a subject, the brain is engaged deeply from the start, encouraging critical and active problem-solving.',
                    style: TextStyle(
                        color: Color(0xFFFAF0DC),
                        fontSize: 18,
                        fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: const Color(0xFFe1d3b6),
              ),
              width: 400,
              height: 320,
              child: const Column(
                children: [
                  SizedBox(height: 10),
                  Text(
                    'Active Recall',
                    style: TextStyle(
                        color: Color(0xFF744C22),
                        fontSize: 30,
                        fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: 20),
                  Text(
                    '         A study method that focuses on recalling information from memory rather than just reviewing it. It involves skimming through a textbook or study material, trying to remember as much as possible, putting it away. and then writing down everything you can remember in your notes. After that, you take out the textbook again and compare what you wrote to the text to see what you remembered and what you forgot. This process is repeated until you remember everything. ',
                    style: TextStyle(
                        color: Color(0xFF7F5539),
                        fontSize: 18,
                        fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: const Color(0xFFB99976),
              ),
              width: 400,
              height: 260,
              child: const Column(
                children: [
                  SizedBox(height: 10),
                  Text(
                    'Brain Dumping',
                    style: TextStyle(
                        color: Color(0xFF462A28),
                        fontSize: 30,
                        fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: 20),
                  Text(
                    '         A study method where you write down everything you know about a topic without worrying about organization or structure. It is similar to blurting, but brain dumping is done before reviewing the material, while blurting is done after. Brain dumping can be an effective way to prepare for exams and memorize information quickly.',
                    style: TextStyle(
                        color: Color(0xFFFBF0E5),
                        fontSize: 18,
                        fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: const Color(0xFFE5D3B3),
              ),
              width: 400,
              height: 170,
              child: const Column(
                children: [
                  SizedBox(height: 10),
                  Text(
                    'Leitner System',
                    style: TextStyle(
                        color: Color(0xFF371D10),
                        fontSize: 30,
                        fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: 20),
                  Text(
                    '         A study method that involves using flashcards and organizing them into different boxes based on how well you know the information. ',
                    style: TextStyle(
                        color: Color(0xFF664229),
                        fontSize: 18,
                        fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: const Color(0xFFb88b5c),
              ),
              width: 400,
              height: 240,
              child: const Column(
                children: [
                  SizedBox(height: 10),
                  Text(
                    'Mind Mapping',
                    style: TextStyle(
                        color: Color(0xFF623307),
                        fontSize: 30,
                        fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: 20),
                  Text(
                    '         A technique that allows you to visually organize information in a diagram. First, you write a word in the center of a blank page. From there, you write major ideas and keywords and connect them directly to the central concept. Other related ideas will continue to branch out.',
                    style: TextStyle(
                        color: Color(0xFFffedba),
                        fontSize: 18,
                        fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ));
  }
}

