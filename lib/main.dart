import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const TapSurpriseApp());
}

class TapSurpriseApp extends StatelessWidget {
  const TapSurpriseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tap Surprise',
      theme: ThemeData(
        brightness: Brightness.light,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  final Random _random = Random();
  int tapCount = 0;
  String resultText = 'Tap the button to get a surprise! 🎉';

  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _scaleAnimation =
        Tween<double>(begin: 1.0, end: 0.9).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void onTap() async {
    await _controller.forward();
    await _controller.reverse();

    setState(() {
      tapCount++;
      int chance = _random.nextInt(100);

      if (chance < 70) {
        resultText = dares[_random.nextInt(dares.length)];
      } else if (chance < 90) {
        resultText =
            challenges[_random.nextInt(challenges.length)];
      } else {
        resultText = jokes[_random.nextInt(jokes.length)];
      }

      if (tapCount == 5) {
        tapCount = 0;
        // Ad placeholder
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFe3f2fd), Color(0xFFbbdefb)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                '🎉 Tap Surprise 🎉',
                style: TextStyle(
                    fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  resultText,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 20),
                ),
              ),
              const SizedBox(height: 40),
              ScaleTransition(
                scale: _scaleAnimation,
                child: ElevatedButton(
                  onPressed: onTap,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 50, vertical: 20),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30)),
                  ),
                  child: const Text(
                    'TAP ME 🔥',
                    style: TextStyle(fontSize: 22),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

final List<String> dares = [
  "🔥 Dare: Do a crazy dance for 10 seconds! 💃😂",
  "😜 Dare: Talk in a funny accent for 1 minute!",
  "🎯 Dare: Send a random emoji to your best friend! 🤣",
  "💪 Dare: Say 'I am awesome!' loudly 3 times!",
];

final List<String> challenges = [
  "⚡ Challenge: Don’t blink for 10 seconds 👀",
  "🏆 Challenge: Balance on one leg for 10 seconds",
];

final List<String> jokes = [
  "🤣 Joke: Why did the phone go to school? To become smart!",
  "😂 Joke: Why don’t skeletons fight? They have no guts!",
];
