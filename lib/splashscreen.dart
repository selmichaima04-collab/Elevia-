import 'package:flutter/material.dart';
import 'package:elevia/DailyPlannerPage.dart';
import 'dart:async';
import 'dart:math' as math;

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<Splashscreen>
    with TickerProviderStateMixin {
  late AnimationController _mainController;
  late AnimationController _glowController;
  late AnimationController _petalController;

  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _rotateAnimation;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();

    // Main logo animation controller
    _mainController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    // Glow pulse animation
    _glowController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);

    // Floating petals animation
    _petalController = AnimationController(
      duration: const Duration(milliseconds: 3000),
      vsync: this,
    )..repeat();

    // Logo fade in
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeIn),
      ),
    );

    // Logo scale with bounce
    _scaleAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 0.3, end: 1.1)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 70,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.1, end: 1.0)
            .chain(CurveTween(curve: Curves.elasticOut)),
        weight: 30,
      ),
    ]).animate(_mainController);

    // Gentle rotation
    _rotateAnimation = Tween<double>(begin: -0.1, end: 0.0).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.2, 0.8, curve: Curves.easeInOut),
      ),
    );

    // Glow pulse
    _glowAnimation = Tween<double>(begin: 0.3, end: 0.8).animate(
      CurvedAnimation(parent: _glowController, curve: Curves.easeInOut),
    );

    _mainController.forward();

    // Navigate after 3 seconds
    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const DailyPlannerPage()),
        );
      }
    });
  }

  @override
  void dispose() {
    _mainController.dispose();
    _glowController.dispose();
    _petalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const AssetImage('assets/elevia_back.jpeg'),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.black.withOpacity(0.4),
              BlendMode.darken,
            ),
          ),
        ),
        child: Stack(
          children: [
            // Floating petals
            ...List.generate(8, (index) => _buildFloatingPetal(index)),

            // Main content
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Logo with glow effect
                  AnimatedBuilder(
                    animation: Listenable.merge([
                      _mainController,
                      _glowController,
                    ]),
                    builder: (context, child) {
                      return Transform.rotate(
                        angle: _rotateAnimation.value,
                        child: Transform.scale(
                          scale: _scaleAnimation.value,
                          child: Opacity(
                            opacity: _fadeAnimation.value,
                            child: Image.asset(
                              'assets/logo.png', // Corrected path
                              width: 350,
                              height: 350,
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) {
                                return const Icon(Icons.error, size: 100, color: Colors.white);
                              },
                            ),
                          ),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 60),

                  // Animated loading indicator
                  FadeTransition(
                    opacity: _fadeAnimation,
                    child: Column(
                      children: [
                        // Spinning flower-like loader
                        AnimatedBuilder(
                          animation: _petalController,
                          builder: (context, child) {
                            return Transform.rotate(
                              angle: _petalController.value * 2 * math.pi,
                              child: SizedBox(
                                width: 50,
                                height: 50,
                                child: CustomPaint(
                                  painter: FlowerLoaderPainter(
                                    progress: _petalController.value,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),

                        const SizedBox(height: 20),

                        // Loading text with fade
                        AnimatedBuilder(
                          animation: _glowController,
                          builder: (context, child) {
                            return Opacity(
                              opacity: 0.5 + (_glowAnimation.value * 0.5),
                              child: const Text(
                                'Loading...',
                                style: TextStyle(
                                  color: Color(0xFFAD1457),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  letterSpacing: 2,
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFloatingPetal(int index) {
    final random = math.Random(index);
    final startX = random.nextDouble();
    final duration = 3000 + random.nextInt(2000);
    final size = 15.0 + random.nextDouble() * 25;
    final delay = random.nextInt(1000);

    return AnimatedBuilder(
      animation: _petalController,
      builder: (context, child) {
        final progress = (_petalController.value + (delay / duration)) % 1.0;

        return Positioned(
          left: MediaQuery.of(context).size.width * startX,
          top: MediaQuery.of(context).size.height * progress - 50,
          child: Opacity(
            opacity: (math.sin(progress * math.pi) * 0.6).clamp(0.0, 1.0),
            child: Transform.rotate(
              angle: progress * 4 * math.pi,
              child: Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      const Color(0xFFE91E63).withOpacity(0.9),
                      const Color(0xFFAD1457).withOpacity(0.6),
                    ],
                  ),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.6),
                    width: 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFAD1457).withOpacity(0.5),
                      blurRadius: 15,
                      spreadRadius: 3,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

// Custom painter for flower-like loading indicator
class FlowerLoaderPainter extends CustomPainter {
  final double progress;

  FlowerLoaderPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.fill
      ..color = const Color(0xFFE91E63);

    final center = Offset(size.width / 2, size.height / 2);
    final petalCount = 6;
    final petalRadius = size.width / 4;

    for (int i = 0; i < petalCount; i++) {
      final angle = (i / petalCount) * 2 * math.pi;
      final opacity = ((progress * petalCount - i) % petalCount) / petalCount;

      paint.color = const Color(0xFFAD1457).withOpacity(opacity.clamp(0.4, 1.0));

      final petalX = center.dx + math.cos(angle) * petalRadius;
      final petalY = center.dy + math.sin(angle) * petalRadius;

      canvas.drawCircle(Offset(petalX, petalY), 6, paint);
    }

    // Center circle
    paint.color = Colors.white;
    canvas.drawCircle(center, 4, paint);
  }

  @override
  bool shouldRepaint(FlowerLoaderPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
