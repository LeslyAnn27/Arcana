import 'package:flutter/material.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 239, 227, 222),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 85),
            const CircleAvatar(
              radius: 100,
              backgroundImage: AssetImage('images/logo.jpg'),
            ),
            const SizedBox(height: 380),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  fixedSize: const Size(250, 75),
                  backgroundColor: Colors.white,
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(105))),
              onPressed: () {
                Navigator.pushNamed(context, '/homePage');
              },
              child: const Text(
                'Get Started',
                style: TextStyle(
                  color: Colors.brown,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
