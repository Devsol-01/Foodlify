import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:foodlify/core/constants/colors.dart';
import '../onboarding/get_started.dart';
import 'getstarted/get_started_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  // Tunables — nice & slow
  static const kWaitBeforeExplode = Duration(seconds: 2);
  static const kBreathDur  = Duration(milliseconds: 900);
  static const kExplodeDur = Duration(milliseconds: 900);  // was 600
  static const kFadeToNext = Duration(milliseconds: 800);  // was 300

  // Breathing
  late final AnimationController _breath;
  late final Animation<double> _scale;

  // Explode
  late final AnimationController _explode;
  late final Animation<double> _explodeT;

  bool _exploding = false;
  bool _navigated = false;

  @override
  void initState() {
    super.initState();

    // 1) Breathing loop
    _breath = AnimationController(vsync: this, duration: kBreathDur);
    _scale = Tween(begin: 0.96, end: 1.04)
        .chain(CurveTween(curve: Curves.easeInOut))
        .animate(_breath);
    _breath.repeat(reverse: true);

    // 2) Explode overlay
    _explode = AnimationController(vsync: this, duration: kExplodeDur);
    _explodeT = CurvedAnimation(parent: _explode, curve: Curves.easeOutCubic);

    // 3) Wait, then explode → slow transition to next page
    Future.delayed(kWaitBeforeExplode, _startExplode);
  }

  Future<void> _startExplode() async {
    if (!mounted || _exploding || _navigated) return;

    // Stop breathing and reveal explode painter
    _breath.stop();
    setState(() => _exploding = true);

    try {
      await _explode.forward(from: 0);
    } catch (_) {}
    if (!mounted || _navigated) return;

    _navigated = true;

    // Elegant fade + subtle slide + tiny scale-up into GetStartedPage
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        transitionDuration: kFadeToNext,
        pageBuilder: (_, __, ___) => const AuthScreen(),
        transitionsBuilder: (_, anim, __, child) {
          final curved = CurvedAnimation(parent: anim, curve: Curves.easeOutCubic);
          final fade   = curved;
          final slide  = Tween<Offset>(begin: const Offset(0, 0.02), end: Offset.zero)
              .chain(CurveTween(curve: Curves.easeOut))
              .animate(curved);
          final scale  = Tween<double>(begin: 0.98, end: 1.0)
              .chain(CurveTween(curve: Curves.easeOutCubic))
              .animate(curved);

          return FadeTransition(
            opacity: fade,
            child: SlideTransition(
              position: slide,
              child: ScaleTransition(
                scale: scale,
                child: child,
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _breath.dispose();
    _explode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // radius to cover screen diagonal for explode
    final size = MediaQuery.of(context).size;
    final maxR = math.sqrt(size.width * size.width + size.height * size.height);

    return Scaffold(
      backgroundColor: primaryColor,
      body: SafeArea(
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Breathing logo
            Center(
              child: ScaleTransition(
                scale: _exploding ? kAlwaysCompleteAnimation : _scale,
                child: Image.asset(
                  'assets/images/logo.png',
                  width: 140,
                  height: 140,
                  filterQuality: FilterQuality.high,
                ),
              ),
            ),

            // Exploding circle (only while _exploding)
            if (_exploding)
              AnimatedBuilder(
                animation: _explodeT,
                builder: (_, __) {
                  final r = _explodeT.value * maxR;
                  return CustomPaint(
                    painter: _CirclePainter(
                      // Use white for a clean flash, or swap to primaryColor for a brand wash
                      color: Colors.white,
                      radius: r,
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}

class _CirclePainter extends CustomPainter {
  final Color color;
  final double radius;
  _CirclePainter({required this.color, required this.radius});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final center = Offset(size.width / 2, size.height / 2);
    canvas.drawCircle(center, radius, paint);
  }

  @override
  bool shouldRepaint(_CirclePainter old) =>
      old.radius != radius || old.color != color;
}