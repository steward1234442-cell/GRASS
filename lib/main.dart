import 'package:flutter/material.dart';

void main() {
  runApp(const GrassApp());
}

class GrassApp extends StatelessWidget {
  const GrassApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Grass',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF121212),
        primarySwatch: Colors.green,
      ),
      home: const GrassHomePage(),
    );
  }
}

class GrassHomePage extends StatelessWidget {
  const GrassHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GRASS Player'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Kontena Estetik ala Liquid Glass / Minimalis
            Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  color: Colors.white.withOpacity(0.1),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: const Icon(
                Icons.music_note_rounded,
                size: 80,
                color: Colors.greenAccent,
              ),
            ),
            const SizedBox(height: 40),
            const Text(
              'No Audio Loaded',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 20),
            // Butang Kawalan Asas Demo
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  iconSize: 48,
                  icon: const Icon(Icons.play_circle_filled_rounded),
                  color: Colors.greenAccent,
                  onPressed: () {
                    // Logik player akan ditambah di sini nanti
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
