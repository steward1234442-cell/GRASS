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
        scaffoldBackgroundColor: const Color(0xFF050806),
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

class _GrassLiquidPlayerPageState extends State<GrassLiquidPlayerPage>
    with SingleTickerProviderStateMixin {
  bool isPlaying = false;
  bool isShuffle = false;
  bool isRepeat = false;

  late AnimationController _animController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.05).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  void _showToast(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(color: Colors.greenAccent)),
        backgroundColor: Colors.black54,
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
          // Latar belakang cahaya cair (Liquid Glass Orbs) yang bergerak/bernafas
          AnimatedBuilder(
            animation: _animController,
            builder: (context, child) {
              return Stack(
                children: [
                  Positioned(
                    top: -80 + (_animController.value * 20),
                    left: -40,
                    child: Container(
                      width: 320,
                      height: 320,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.greenAccent.withOpacity(0.12),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -60 - (_animController.value * 20),
                    right: -20,
                    child: Container(
                      width: 280,
                      height: 280,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.teal.withOpacity(0.08),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),

          // Lapisan Kandungan Utama Penuh Transparensi Kaca
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Header Menu & Tetapan
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.menu_rounded, color: Colors.white70),
                        onPressed: () => _showToast('Menu Kaca Dibuka'),
                      ),
                      const Text(
                        'GRASS LIQUID',
                        style: TextStyle(
                          fontSize: 14,
                          letterSpacing: 3.0,
                          fontWeight: FontWeight.w600,
                          color: Colors.white70,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.settings_outlined, color: Colors.white70),
                        onPressed: () => _showToast('Tetapan Estetik Dibuka'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 35),

                  // Kotak Seni Album Animasi (Penuh Kesan Kaca Cair)
                  Center(
                    child: ScaleTransition(
                      scale: _scaleAnimation,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(40),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 25, sigmaY: 25),
                          child: Container(
                            width: 280,
                            height: 280,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.04),
                              borderRadius: BorderRadius.circular(40),
                              border: Border.all(
                                color: Colors.white.withOpacity(0.15),
                                width: 1.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.5),
                                  blurRadius: 35,
                                  spreadRadius: 5,
                                ),
                              ],
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(28),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.greenAccent.withOpacity(0.08),
                                    border: Border.all(
                                      color: Colors.greenAccent.withOpacity(0.3),
                                      width: 1,
                                    ),
                                  ),
                                  child: const Icon(
                                    Icons.music_note_rounded,
                                    size: 75,
                                    color: Colors.greenAccent,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),

                  // Maklumat Lagu
                  const Text(
                    'Ethereal Grass',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Full Liquid Glass & Motion',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.greenAccent,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const Spacer(),

                  // Baris Kemajuan Lagu (Slider Transparan)
                  Column(
                    children: [
                      SliderTheme(
                        data: SliderTheme.of(context).copyWith(
                          trackHeight: 3,
                          thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
                        ),
                        child: Slider(
                          value: 0.45,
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
                            Text('01:42', style: TextStyle(color: Colors.white54, fontSize: 12)),
                            Text('03:45', style: TextStyle(color: Colors.white54, fontSize: 12)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Panel Kawalan Pemutar Kaca Cair (Glass Control Dock)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(40),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.03),
                          borderRadius: BorderRadius.circular(40),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.12),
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
                                _showToast(isShuffle ? 'Mod Rawak On' : 'Mod Rawak Off');
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.skip_previous_rounded, color: Colors.white, size: 32),
                              onPressed: () => _showToast('Sebelumnya'),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.greenAccent.withOpacity(0.15),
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
                                  _showToast(isPlaying ? 'Memutar...' : 'Dijeda');
                                },
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.skip_next_rounded, color: Colors.white, size: 32),
                              onPressed: () => _showToast('Seterusnya'),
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
                                _showToast(isRepeat ? 'Ulang On' : 'Ulang Off');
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
