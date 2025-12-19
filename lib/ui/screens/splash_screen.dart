import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'package:go_router/go_router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _zoomAnimation;
  late Animation<double> _opacityAnimation;
  late Animation<double> _linesAnimation;

  @override
  void initState() {
    super.initState();
    // Berdasarkan materi, AnimationController mengelola siklus hidup animasi [cite: 8]
    _controller = AnimationController(
      duration: const Duration(milliseconds: 3500),
      vsync: this, // Menggunakan SingleTickerProviderStateMixin [cite: 102]
    );

    // Animasi Zoom-in ekstrem seperti di video
    _zoomAnimation = Tween<double>(begin: 1.0, end: 15.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.8, curve: Curves.easeInExpo), // Efek akselerasi alami 
      ),
    );

    // Animasi garis-garis merah (reels) yang muncul di belakang
    _linesAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.2, 0.6, curve: Curves.easeInOut),
      ),
    );

    // Fade out di akhir animasi [cite: 58]
    _opacityAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.8, 1.0, curve: Curves.easeOut),
      ),
    );

    _controller.forward().then((_) {
      if (mounted) context.go('/');
    });
  }

  @override
  void dispose() {
    _controller.dispose(); // Wajib untuk mencegah memory leak [cite: 87, 102]
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Opacity(
            opacity: _opacityAnimation.value,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Layer 1: Garis-garis Merah (Reels Effect)
                CustomPaint(
                  painter: ReelLinesPainter(progress: _linesAnimation.value),
                  child: Container(),
                ),
                
                // Layer 2: Huruf W dengan Zoom
                Transform.scale(
                  scale: _zoomAnimation.value,
                  child: Text(
                    'W',
                    style: TextStyle(
                      color: const Color(0xFFE50914),
                      fontSize: 120,
                      fontWeight: FontWeight.w900,
                      shadows: [
                        Shadow(
                          blurRadius: 20 * (1 - _linesAnimation.value),
                          color: Colors.black.withOpacity(0.5),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// CustomPainter untuk membuat efek garis vertikal seperti video 
class ReelLinesPainter extends CustomPainter {
  final double progress;
  ReelLinesPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0) return;

    final paint = Paint()
      ..color = const Color(0xFFE50914).withOpacity(0.3 * progress)
      ..strokeWidth = 2.0;

    double spacing = 15.0;
    for (double i = 0; i < size.width; i += spacing) {
      // Menggunakan sin untuk membuat garis terlihat bergerak sedikit
      double xOffset = i + (math.sin(progress * math.pi) * 5);
      canvas.drawLine(
        Offset(xOffset, 0),
        Offset(xOffset, size.height),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant ReelLinesPainter oldDelegate) => true;
}