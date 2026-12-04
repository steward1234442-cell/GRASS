import 'dart:ui';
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
        scaffoldBackgroundColor: const Color(0xFF0A0F0D),
        primarySwatch: Colors.green,
      ),
      home: const GrassLiquidPlayerPage(),
    );
  }
}

class GrassLiquidPlayerPage extends StatefulWidget {
  const GrassLiquidPlayerPage({super.key});

  @override
  State<GrassLiquidPlayerPage> createState() => _GrassLiquidPlayerPageState();
}

class _GrassLiquidPlayerPageState extends State<GrassLiquidPlayerPage> {
  bool isPlaying = false;
  bool isShuffle = false;
  bool isRepeat = false;

  void _showToast(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(color: Colors.greenAccent)),
        backgroundColor: Colors.black87,
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: -100,
            left: -50,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.greenAccent.withOpacity(0.15),
              ),
            ),
          ),
          Positioned(
            bottom: -80,
            right: -30,
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.teal.withOpacity(0.1),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.menu_rounded, color: Colors.white70),
                        onPressed: () => _showToast('Menu dibuka'),
                      ),
                      const Text(
                        'GRASS PLAYER',
                        style: TextStyle(
                          fontSize: 14,
                          letterSpacing: 2.5,
                          fontWeight: FontWeight.w600,
                          color: Colors.white70,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.settings_outlined, color: Colors.white70),
                        onPressed: () => _showToast('Tetapan dibuka'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),
                  Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(35),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                        child: Container(
                          width: 280,
                          height: 280,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.05),
                            borderRadius: BorderRadius.circular(35),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.15),
                              width: 1.5,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.4),
                                blurRadius: 30,
                                spreadRadius: 5,
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(24),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.greenAccent.withOpacity(0.1),
                                  border: Border.all(
                                    color: Colors.greenAccent.withOpacity(0.3),
                                    width: 1,
                                  ),
                                ),
                                child: const Icon(
                                  Icons.music_note_rounded,
                                  size: 70,
                                  color: Colors.greenAccent,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 45),
                  const Text(
                    'Demo Track Name',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Liquid Glass Edition',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.greenAccent,
                      letterSpacing: 1.1,
                    ),
                  ),
                  const Spacer(),
                  Column(
                    children: [
                      SliderTheme(
                        data: SliderTheme.of(context).copyWith(
                          trackHeight: 3,
                          thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
                        ),
                        child: Slider(
                          value: 0.3,
                          min: 0,
                          max: 1,
                          activeColor: Colors.greenAccent,
                          inactiveColor: Colors.white24,
                          onChanged: (val) {},
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('01:15', style: TextStyle(color: Colors.white54, fontSize: 12)),
                            Text('03:45', style: TextStyle(color: Colors.white54, fontSize: 12)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(40),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.04),
                          borderRadius: BorderRadius.circular(40),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.1),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            IconButton(
                              icon: Icon(
                                Icons.shuffle_rounded,
                                color: isShuffle ? Colors.greenAccent : Colors.white70,
                              ),
                              onPressed: () {
                                setState(() {
                                  isShuffle = !isShuffle;
                                });
                                _showToast(isShuffle ? 'Mod Rawak Diaktifkan' : 'Mod Rawak Dimatikan');
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.skip_previous_rounded, color: Colors.white, size: 32),
                              onPressed: () => _showToast('Lagu Sebelumnya'),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.greenAccent.withOpacity(0.2),
                                border: Border.all(
                                  color: Colors.greenAccent.withOpacity(0.5),
                                  width: 1.5,
                                ),
                              ),
                              child: IconButton(
                                iconSize: 42,
                                icon: Icon(
                                  isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                                ),
                                color: Colors.greenAccent,
                                onPressed: () {
                                  setState(() {
                                    isPlaying = !isPlaying;
                                  });
                                  _showToast(isPlaying ? 'Memutar Lagu...' : 'Dijeda');
                                },
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.skip_next_rounded, color: Colors.white, size: 32),
                              onPressed: () => _showToast('Lagu Seterusnya'),
                            ),
                            IconButton(
                              icon: Icon(
                                Icons.repeat_rounded,
                                color: isRepeat ? Colors.greenAccent : Colors.white70,
                              ),
                              onPressed: () {
                                setState(() {
                                  isRepeat = !isRepeat;
                                });
                                _showToast(isRepeat ? 'Mod Ulang Diaktifkan' : 'Mod Ulang Dimatikan');
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
