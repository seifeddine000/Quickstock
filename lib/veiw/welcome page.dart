import 'package:flutter/material.dart';
import 'dart:math' as math;

import 'package:quickcounts/inscri/inss.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({Key? key}) : super(key: key);

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with TickerProviderStateMixin {
  late AnimationController _backgroundController;
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late AnimationController _scaleController;
  late AnimationController _glowController;
  late AnimationController _waveController;

  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();

    // Background wave animation
    _backgroundController = AnimationController(
      duration: const Duration(seconds: 15),
      vsync: this,
    )..repeat();

    // Wave overlay animation
    _waveController = AnimationController(
      duration: const Duration(seconds: 8),
      vsync: this,
    )..repeat();

    // Fade animation
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );

    // Slide animation
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic),
    );

    // Scale animation with bounce
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 1800),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.elasticOut),
    );

    // Glow pulse animation
    _glowController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);
    _glowAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _glowController, curve: Curves.easeInOut),
    );

    // Start animations with stagger
    Future.delayed(const Duration(milliseconds: 200), () {
      _fadeController.forward();
    });
    Future.delayed(const Duration(milliseconds: 400), () {
      _slideController.forward();
    });
    Future.delayed(const Duration(milliseconds: 600), () {
      _scaleController.forward();
    });

    // Navigate to ModernOnboardingScreen after 4 seconds
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) =>
            const ins(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              return FadeTransition(
                opacity: animation,
                child: ScaleTransition(
                  scale: Tween<double>(begin: 0.9, end: 1.0).animate(
                    CurvedAnimation(parent: animation, curve: Curves.easeOut),
                  ),
                  child: child,
                ),
              );
            },
            transitionDuration: const Duration(milliseconds: 600),
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _backgroundController.dispose();
    _fadeController.dispose();
    _slideController.dispose();
    _scaleController.dispose();
    _glowController.dispose();
    _waveController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const primaryTeal = Color(0xFF009688);
    const darkTeal = Color(0xFF00796B);
    const lightTeal = Color(0xFF4DB6AC);

    return Scaffold(
      backgroundColor: const Color(0xFF004D40),
      body: Stack(
        children: [
          // ===== ANIMATED MESH BACKGROUND =====
          AnimatedMeshBackground(
            controller: _backgroundController,
            color: primaryTeal,
          ),

          // ===== ANIMATED WAVE OVERLAY =====
          AnimatedWaveOverlay(
            controller: _waveController,
            primaryColor: primaryTeal,
            secondaryColor: lightTeal,
          ),

          // ===== FLOATING PARTICLES =====
          ...List.generate(
            25,
                (index) => ModernFloatingParticle(
              delay: index * 0.15,
              size: 3 + (index % 4) * 1.5,
              color: index % 3 == 0
                  ? Colors.white.withOpacity(0.6)
                  : primaryTeal.withOpacity(0.4),
            ),
          ),

          // ===== GRADIENT OVERLAY =====
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  darkTeal.withOpacity(0.3),
                  primaryTeal.withOpacity(0.2),
                  const Color(0xFF004D40).withOpacity(0.4),
                ],
              ),
            ),
          ),

          // ===== MAIN CONTENT =====
          SafeArea(
            child: Center(
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: SlideTransition(
                  position: _slideAnimation,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // ===== ANIMATED LOGO WITH GLOW =====
                      ScaleTransition(
                        scale: _scaleAnimation,
                        child: AnimatedBuilder(
                          animation: _glowAnimation,
                          builder: (context, child) {
                            return Container(
                              width: 180,
                              height: 180,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: RadialGradient(
                                  colors: [
                                    Colors.white,
                                    lightTeal.withOpacity(0.9),
                                    primaryTeal.withOpacity(0.7),
                                  ],
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: primaryTeal
                                        .withOpacity(0.6 * _glowAnimation.value),
                                    blurRadius: 40 * _glowAnimation.value,
                                    spreadRadius: 15 * _glowAnimation.value,
                                  ),
                                  BoxShadow(
                                    color: lightTeal
                                        .withOpacity(0.4 * _glowAnimation.value),
                                    blurRadius: 60 * _glowAnimation.value,
                                    spreadRadius: 25 * _glowAnimation.value,
                                  ),
                                  BoxShadow(
                                    color: Colors.white
                                        .withOpacity(0.3 * _glowAnimation.value),
                                    blurRadius: 80 * _glowAnimation.value,
                                    spreadRadius: 10 * _glowAnimation.value,
                                  ),
                                ],
                              ),
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  // Rotating background circle
                                  AnimatedBuilder(
                                    animation: _backgroundController,
                                    builder: (context, child) {
                                      return Transform.rotate(
                                        angle: _backgroundController.value *
                                            2 *
                                            math.pi,
                                        child: Container(
                                          width: 140,
                                          height: 140,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            border: Border.all(
                                              color: primaryTeal.withOpacity(0.3),
                                              width: 2,
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                  // Main icon
                                  Icon(
                                    Icons.inventory_2_rounded,
                                    size: 90,
                                    color: darkTeal,
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),

                      const SizedBox(height: 60),

                      // ===== WELCOME TEXT - ENGLISH =====
                      ShaderMask(
                        shaderCallback: (bounds) => LinearGradient(
                          colors: [
                            Colors.white,
                            Colors.white.withOpacity(0.9),
                            lightTeal.withOpacity(0.8),
                          ],
                        ).createShader(bounds),
                        child: const Text(
                          'Welcome to',
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w300,
                            letterSpacing: 3,
                            color: Colors.white,
                            height: 1.2,
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),

                      // ===== QUICKSTOCK TITLE WITH ANIMATED UNDERLINE =====
                      Column(
                        children: [
                          ShaderMask(
                            shaderCallback: (bounds) => LinearGradient(
                              colors: [
                                Colors.white,
                                Colors.white.withOpacity(0.95),
                                lightTeal,
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ).createShader(bounds),
                            child: const Text(
                              'QUICKSTOCK',
                              style: TextStyle(
                                fontSize: 52,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 5,
                                color: Colors.white,
                                height: 1.1,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          // Animated underline
                          AnimatedBuilder(
                            animation: _backgroundController,
                            builder: (context, child) {
                              return Container(
                                width: 120 +
                                    math.sin(_backgroundController.value *
                                        2 *
                                        math.pi) *
                                        20,
                                height: 3,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      primaryTeal,
                                      lightTeal,
                                      Colors.white.withOpacity(0.8),
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(2),
                                  boxShadow: [
                                    BoxShadow(
                                      color: primaryTeal.withOpacity(0.5),
                                      blurRadius: 8,
                                      spreadRadius: 2,
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // ===== WELCOME TEXT - ARABIC =====
                      ShaderMask(
                        shaderCallback: (bounds) => LinearGradient(
                          colors: [
                            Colors.white,
                            lightTeal.withOpacity(0.9),
                          ],
                        ).createShader(bounds),
                        child: const Text(
                          'مرحباً بكم في',
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 1,
                            color: Colors.white,
                            fontFamily: 'Arial',
                          ),
                          textDirection: TextDirection.rtl,
                        ),
                      ),

                      const SizedBox(height: 50),

                      // ===== MODERN LOADING INDICATOR =====
                      SizedBox(
                        width: 220,
                        child: ModernLoadingBar(color: primaryTeal),
                      ),

                      const SizedBox(height: 24),

                      // ===== TAGLINE - ARABIC =====
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: lightTeal.withOpacity(0.3),
                            width: 1,
                          ),
                        ),
                        child: Text(
                          'نظام إدارة المخزون الذكي',
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.white.withOpacity(0.95),
                            letterSpacing: 1,
                            fontWeight: FontWeight.w500,
                          ),
                          textDirection: TextDirection.rtl,
                        ),
                      ),

                      const SizedBox(height: 10),

                      // ===== TAGLINE - ENGLISH =====
                      Text(
                        'Smart Inventory Management System',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.white.withOpacity(0.7),
                          letterSpacing: 1,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // ===== DECORATIVE ANIMATED CIRCLES =====
          Positioned(
            top: -100,
            right: -100,
            child: AnimatedBuilder(
              animation: _backgroundController,
              builder: (context, child) {
                return Transform.scale(
                  scale: 1 +
                      math.sin(_backgroundController.value * 2 * math.pi) * 0.15,
                  child: Container(
                    width: 300,
                    height: 300,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          primaryTeal.withOpacity(0.2),
                          lightTeal.withOpacity(0.1),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          Positioned(
            bottom: -120,
            left: -120,
            child: AnimatedBuilder(
              animation: _backgroundController,
              builder: (context, child) {
                return Transform.scale(
                  scale: 1 +
                      math.cos(_backgroundController.value * 2 * math.pi) * 0.15,
                  child: Container(
                    width: 350,
                    height: 350,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          lightTeal.withOpacity(0.2),
                          primaryTeal.withOpacity(0.1),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ===== ANIMATED MESH BACKGROUND =====
class AnimatedMeshBackground extends StatelessWidget {
  final AnimationController controller;
  final Color color;

  const AnimatedMeshBackground({
    Key? key,
    required this.controller,
    required this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return CustomPaint(
          painter: MeshBackgroundPainter(controller.value, color),
          size: Size.infinite,
        );
      },
    );
  }
}

class MeshBackgroundPainter extends CustomPainter {
  final double animationValue;
  final Color color;

  MeshBackgroundPainter(this.animationValue, this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    // Draw animated mesh grid
    final gridSize = 60.0;
    final offset = animationValue * gridSize;

    for (double y = -gridSize; y < size.height + gridSize; y += gridSize) {
      for (double x = -gridSize; x < size.width + gridSize; x += gridSize) {
        final adjustedX = x + (y / gridSize % 2) * (gridSize / 2);
        final waveOffset =
            math.sin((x + offset) / 50) * 10 + math.cos((y + offset) / 50) * 10;

        paint.color = color.withOpacity(0.05);
        canvas.drawCircle(
          Offset(adjustedX, y + waveOffset),
          2,
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

// ===== ANIMATED WAVE OVERLAY =====
class AnimatedWaveOverlay extends StatelessWidget {
  final AnimationController controller;
  final Color primaryColor;
  final Color secondaryColor;

  const AnimatedWaveOverlay({
    Key? key,
    required this.controller,
    required this.primaryColor,
    required this.secondaryColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return CustomPaint(
          painter: WaveOverlayPainter(
            controller.value,
            primaryColor,
            secondaryColor,
          ),
          size: Size.infinite,
        );
      },
    );
  }
}

class WaveOverlayPainter extends CustomPainter {
  final double animationValue;
  final Color primaryColor;
  final Color secondaryColor;

  WaveOverlayPainter(this.animationValue, this.primaryColor, this.secondaryColor);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    // Draw multiple wave layers
    for (int i = 0; i < 3; i++) {
      final path = Path();
      final offset = animationValue * 2 * math.pi + i * math.pi / 1.5;
      final yBase = size.height * (0.3 + i * 0.15);

      path.moveTo(0, yBase);

      for (double x = 0; x <= size.width; x += 5) {
        final y = yBase +
            math.sin((x / size.width) * 3 * math.pi + offset) * (30 - i * 8) +
            math.cos((x / size.width) * 5 * math.pi + offset * 1.5) *
                (20 - i * 5);
        path.lineTo(x, y);
      }

      path.lineTo(size.width, size.height);
      path.lineTo(0, size.height);
      path.close();

      paint.color = i % 2 == 0
          ? primaryColor.withOpacity(0.08 - i * 0.02)
          : secondaryColor.withOpacity(0.06 - i * 0.015);

      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

// ===== MODERN FLOATING PARTICLE =====
class ModernFloatingParticle extends StatefulWidget {
  final double delay;
  final double size;
  final Color color;

  const ModernFloatingParticle({
    Key? key,
    required this.delay,
    required this.size,
    required this.color,
  }) : super(key: key);

  @override
  State<ModernFloatingParticle> createState() => _ModernFloatingParticleState();
}

class _ModernFloatingParticleState extends State<ModernFloatingParticle>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late double startX;
  late double endX;
  late double startY;
  late double drift;

  @override
  void initState() {
    super.initState();
    final random = math.Random();
    startX = random.nextDouble();
    endX = startX + (random.nextDouble() - 0.5) * 0.3;
    startY = random.nextDouble();
    drift = random.nextDouble() * 0.2;

    _controller = AnimationController(
      duration: Duration(seconds: 6 + random.nextInt(6)),
      vsync: this,
    );

    Future.delayed(Duration(milliseconds: (widget.delay * 1000).toInt()), () {
      if (mounted) {
        _controller.repeat();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final progress = _controller.value;
        final horizontalDrift =
            math.sin(progress * 2 * math.pi) * drift;

        return Positioned(
          left: MediaQuery.of(context).size.width *
              (startX + (endX - startX) * progress + horizontalDrift),
          top: MediaQuery.of(context).size.height * (startY - progress),
          child: Opacity(
            opacity: (1 - progress) * 0.8,
            child: Container(
              width: widget.size,
              height: widget.size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: widget.color,
                boxShadow: [
                  BoxShadow(
                    color: widget.color.withOpacity(0.6),
                    blurRadius: widget.size * 2,
                    spreadRadius: widget.size * 0.5,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

// ===== MODERN LOADING BAR =====
class ModernLoadingBar extends StatefulWidget {
  final Color color;

  const ModernLoadingBar({Key? key, required this.color}) : super(key: key);

  @override
  State<ModernLoadingBar> createState() => _ModernLoadingBarState();
}

class _ModernLoadingBarState extends State<ModernLoadingBar>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 2500),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Stack(
          children: [
            // Background bar
            Container(
              height: 5,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.15),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            // Animated progress bar
            FractionallySizedBox(
              widthFactor: Curves.easeInOut.transform(_controller.value),
              child: Container(
                height: 5,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      widget.color,
                      widget.color.withOpacity(0.7),
                      Colors.white.withOpacity(0.9),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: widget.color.withOpacity(0.6),
                      blurRadius: 12,
                      spreadRadius: 2,
                    ),
                    BoxShadow(
                      color: Colors.white.withOpacity(0.4),
                      blurRadius: 8,
                      spreadRadius: 1,
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

// ===== PLACEHOLDER FOR NEXT SCREEN =====
// Replace this with your actual ModernOnboardingScreen
