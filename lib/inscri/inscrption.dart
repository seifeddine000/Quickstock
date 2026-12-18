import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:math' as math;

import 'package:quickcounts/const/Colorconst.dart';
import 'package:quickcounts/controleur/Auth.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with TickerProviderStateMixin {
  final AuthController authController = Get.put(AuthController());

  final _formKey = GlobalKey<FormState>();
  final TextEditingController cardController = TextEditingController();
  final TextEditingController passController = TextEditingController();

  final FocusNode cardFocus = FocusNode();
  final FocusNode passFocus = FocusNode();

  // Animation controllers
  late AnimationController _backgroundController;
  late AnimationController _floatingController;
  late AnimationController _slideController;
  late AnimationController _fadeController;

  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();

    // Background wave animation
    _backgroundController = AnimationController(
      duration: const Duration(seconds: 15),
      vsync: this,
    )..repeat();

    // Floating elements animation
    _floatingController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);

    // Slide animation for form
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0.3, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));

    // Fade animation
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeIn,
    ));

    // Start animations
    Future.delayed(const Duration(milliseconds: 100), () {
      _slideController.forward();
      _fadeController.forward();
    });
  }

  @override
  void dispose() {
    _backgroundController.dispose();
    _floatingController.dispose();
    _slideController.dispose();
    _fadeController.dispose();
    cardController.dispose();
    passController.dispose();
    cardFocus.dispose();
    passFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const primaryTeal = Color(0xFF009688);
    const darkTeal = Color(0xFF00796B);
    const lightTeal = Color(0xFF4DB6AC);

    return Scaffold(
      body: Stack(
        children: [
          // ===== ANIMATED BACKGROUND =====
          AnimatedWaveBackground(
            controller: _backgroundController,
            primaryColor: primaryTeal,
            secondaryColor: darkTeal,
          ),

          // ===== FLOATING PARTICLES =====
          ...List.generate(
            20,
                (index) => FloatingLoginParticle(
              controller: _floatingController,
              delay: index * 0.15,
              size: 3 + (index % 4) * 1.5,
            ),
          ),

          // ===== GRADIENT OVERLAY =====
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  darkTeal.withOpacity(0.3),
                  primaryTeal.withOpacity(0.2),
                  Colors.transparent,
                ],
              ),
            ),
          ),

          // ===== MAIN CONTENT =====
          SafeArea(
            child: Row(
              children: [
                // ===== LEFT SIDE - BRANDING =====
                Expanded(
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: Container(
                      padding: const EdgeInsets.all(60),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Animated logo
                          AnimatedBuilder(
                            animation: _floatingController,
                            builder: (context, child) {
                              return Transform.translate(
                                offset: Offset(
                                  0,
                                  math.sin(_floatingController.value * 2 * math.pi) * 10,
                                ),
                                child: Container(
                                  height: 200,
                                  width: 200,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.white.withOpacity(0.3),
                                        blurRadius: 40,
                                        spreadRadius: 10,
                                      ),
                                    ],
                                  ),
                                  child: ClipOval(
                                    child: Image.asset(
                                      "image/logo.png",
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                          const SizedBox(height: 40),
                          // Welcome text with gradient
                          ShaderMask(
                            shaderCallback: (bounds) => LinearGradient(
                              colors: [
                                Colors.white,
                                Colors.white.withOpacity(0.9),
                              ],
                            ).createShader(bounds),
                            child: Text(
                              'Welcome Back',
                              style: TextStyle(
                                fontSize: 48,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                height: 1.2,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Sign in to continue managing your inventory',
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.white.withOpacity(0.9),
                              height: 1.5,
                            ),
                          ),
                          const SizedBox(height: 40),
                          // Decorative line
                          Container(
                            width: 100,
                            height: 4,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Colors.white,
                                  Colors.white.withOpacity(0.3),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // ===== RIGHT SIDE - LOGIN FORM =====
                Expanded(
                  child: Center(
                    child: SlideTransition(
                      position: _slideAnimation,
                      child: FadeTransition(
                        opacity: _fadeAnimation,
                        child: Container(
                          constraints: const BoxConstraints(maxWidth: 480),
                          margin: const EdgeInsets.all(40),
                          child: Card(
                            elevation: 30,
                            shadowColor: primaryTeal.withOpacity(0.4),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                            color: Colors.white,
                            child: Padding(
                              padding: const EdgeInsets.all(50),
                              child: Form(
                                key: _formKey,
                                child: Obx(
                                      () => Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment: CrossAxisAlignment.stretch,
                                    children: [
                                      // Logo (small version)
                                      Center(
                                        child: Container(
                                          height: 80,
                                          width: 80,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            border: Border.all(
                                              color: primaryTeal,
                                              width: 3,
                                            ),
                                            boxShadow: [
                                              BoxShadow(
                                                color: primaryTeal.withOpacity(0.3),
                                                blurRadius: 20,
                                                spreadRadius: 2,
                                              ),
                                            ],
                                          ),
                                          child: ClipOval(
                                            child: Image.asset(
                                              "image/logo.png",
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 30),

                                      // Title
                                      Text(
                                        "Connect to your account".tr,
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontSize: 26,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black87,
                                        ),
                                      ),
                                      const SizedBox(height: 10),

                                      // Subtitle
                                      Text(
                                        "Welcome! Please feel free to contact your customers.".tr,
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.grey[600],
                                        ),
                                      ),
                                      const SizedBox(height: 40),

                                      // Phone number field
                                      _buildModernTextField(
                                        controller: cardController,
                                        focusNode: cardFocus,
                                        label: "Phone number".tr,
                                        icon: Icons.phone_outlined,
                                        textInputAction: TextInputAction.next,
                                        onFieldSubmitted: (_) {
                                          FocusScope.of(context).requestFocus(passFocus);
                                        },
                                        validator: (val) =>
                                        val!.isEmpty ? "Required field".tr : null,
                                      ),
                                      const SizedBox(height: 20),

                                      // Password field
                                      _buildPasswordField(),
                                      const SizedBox(height: 30),

                                      // Error message
                                      if (authController.errorMessage.isNotEmpty)
                                        Container(
                                          padding: const EdgeInsets.all(12),
                                          decoration: BoxDecoration(
                                            color: Colors.red.shade50,
                                            borderRadius: BorderRadius.circular(12),
                                            border: Border.all(
                                              color: Colors.red.shade200,
                                              width: 1,
                                            ),
                                          ),
                                          child: Row(
                                            children: [
                                              Icon(
                                                Icons.error_outline,
                                                color: Colors.red,
                                                size: 20,
                                              ),
                                              const SizedBox(width: 10),
                                              Expanded(
                                                child: Text(
                                                  authController.errorMessage.value,
                                                  style: TextStyle(
                                                    color: Colors.red.shade700,
                                                    fontSize: 14,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      if (authController.errorMessage.isNotEmpty)
                                        const SizedBox(height: 20),

                                      // Login button
                                      SizedBox(
                                        height: 56,
                                        child: ElevatedButton(
                                          onPressed: authController.isLoading.value
                                              ? null
                                              : () {
                                            if (_formKey.currentState!.validate()) {
                                              authController.login(
                                                cardController.text,
                                                passController.text,
                                              );
                                            }
                                          },
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: primaryTeal,
                                            foregroundColor: Colors.white,
                                            disabledBackgroundColor: Colors.grey[300],
                                            elevation: 8,
                                            shadowColor: primaryTeal.withOpacity(0.5),
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(16),
                                            ),
                                          ),
                                          child: authController.isLoading.value
                                              ? SizedBox(
                                            height: 24,
                                            width: 24,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2.5,
                                              valueColor:
                                              AlwaysStoppedAnimation<Color>(
                                                  Colors.white),
                                            ),
                                          )
                                              : Row(
                                            mainAxisAlignment:
                                            MainAxisAlignment.center,
                                            children: [
                                              Text(
                                                "Login".tr,
                                                style: TextStyle(
                                                  fontSize: 18,
                                                  fontWeight: FontWeight.w600,
                                                  letterSpacing: 0.5,
                                                ),
                                              ),
                                              const SizedBox(width: 10),
                                              Icon(
                                                Icons.arrow_forward_rounded,
                                                size: 20,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),

                                      const SizedBox(height: 20),

                                      // Footer text
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Container(
                                            width: 40,
                                            height: 1,
                                            color: Colors.grey[300],
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 12),
                                            child: Text(
                                              'Secure Login',
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: Colors.grey[500],
                                              ),
                                            ),
                                          ),
                                          Container(
                                            width: 40,
                                            height: 1,
                                            color: Colors.grey[300],
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ===== DECORATIVE CIRCLES =====
          Positioned(
            top: -100,
            right: -100,
            child: AnimatedBuilder(
              animation: _backgroundController,
              builder: (context, child) {
                return Transform.scale(
                  scale: 1 +
                      math.sin(_backgroundController.value * 2 * math.pi) * 0.1,
                  child: Container(
                    width: 300,
                    height: 300,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          Colors.white.withOpacity(0.1),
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
            bottom: -80,
            left: -80,
            child: AnimatedBuilder(
              animation: _backgroundController,
              builder: (context, child) {
                return Transform.scale(
                  scale: 1 +
                      math.cos(_backgroundController.value * 2 * math.pi) * 0.1,
                  child: Container(
                    width: 250,
                    height: 250,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          lightTeal.withOpacity(0.15),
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

  // ===== MODERN TEXT FIELD =====
  Widget _buildModernTextField({
    required TextEditingController controller,
    required FocusNode focusNode,
    required String label,
    required IconData icon,
    required TextInputAction textInputAction,
    required Function(String) onFieldSubmitted,
    String? Function(String?)? validator,
  }) {
    const primaryTeal = Color(0xFF009688);

    return TextFormField(
      controller: controller,
      focusNode: focusNode,
      textInputAction: textInputAction,
      onFieldSubmitted: onFieldSubmitted,
      validator: validator,
      style: TextStyle(fontSize: 16),
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: primaryTeal),
        filled: true,
        fillColor: Colors.grey[50],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Colors.grey[300]!, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: primaryTeal, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Colors.red, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Colors.red, width: 2),
        ),
        labelStyle: TextStyle(color: Colors.grey[700]),
        floatingLabelStyle: const TextStyle(color: primaryTeal),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      ),
    );
  }

  // ===== PASSWORD FIELD WITH TOGGLE =====
  Widget _buildPasswordField() {
    const primaryTeal = Color(0xFF009688);

    return TextFormField(
      controller: passController,
      focusNode: passFocus,
      obscureText: _obscurePassword,
      textInputAction: TextInputAction.done,
      onFieldSubmitted: (_) {
        if (_formKey.currentState!.validate()) {
          authController.login(
            cardController.text,
            passController.text,
          );
        }
      },
      validator: (val) => val!.isEmpty ? "Required field".tr : null,
      style: TextStyle(fontSize: 16),
      decoration: InputDecoration(
        labelText: "Password".tr,
        prefixIcon: Icon(Icons.lock_outline, color: primaryTeal),
        suffixIcon: IconButton(
          icon: Icon(
            _obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
            color: Colors.grey[600],
          ),
          onPressed: () {
            setState(() {
              _obscurePassword = !_obscurePassword;
            });
          },
        ),
        filled: true,
        fillColor: Colors.grey[50],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Colors.grey[300]!, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: primaryTeal, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Colors.red, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Colors.red, width: 2),
        ),
        labelStyle: TextStyle(color: Colors.grey[700]),
        floatingLabelStyle: const TextStyle(color: primaryTeal),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      ),
    );
  }
}

// ===== ANIMATED WAVE BACKGROUND =====
class AnimatedWaveBackground extends StatelessWidget {
  final AnimationController controller;
  final Color primaryColor;
  final Color secondaryColor;

  const AnimatedWaveBackground({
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
        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                primaryColor,
                secondaryColor,
                primaryColor.withOpacity(0.8),
              ],
              stops: [
                0.0,
                controller.value,
                1.0,
              ],
            ),
          ),
          child: CustomPaint(
            painter: WaveBackgroundPainter(
              controller.value,
              primaryColor,
              secondaryColor,
            ),
            size: Size.infinite,
          ),
        );
      },
    );
  }
}

class WaveBackgroundPainter extends CustomPainter {
  final double animationValue;
  final Color primaryColor;
  final Color secondaryColor;

  WaveBackgroundPainter(this.animationValue, this.primaryColor, this.secondaryColor);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    // Draw multiple wave layers
    for (int i = 0; i < 3; i++) {
      final path = Path();
      final offset = animationValue * 2 * math.pi + i * math.pi / 1.5;
      final yBase = size.height * (0.2 + i * 0.2);

      path.moveTo(0, yBase);

      for (double x = 0; x <= size.width; x += 5) {
        final y = yBase +
            math.sin((x / size.width) * 4 * math.pi + offset) * (40 - i * 10) +
            math.cos((x / size.width) * 6 * math.pi + offset * 1.3) *
                (25 - i * 7);
        path.lineTo(x, y);
      }

      path.lineTo(size.width, size.height);
      path.lineTo(0, size.height);
      path.close();

      paint.color = Colors.white.withOpacity(0.05 - i * 0.015);
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

// ===== FLOATING PARTICLE =====
class FloatingLoginParticle extends StatefulWidget {
  final AnimationController controller;
  final double delay;
  final double size;

  const FloatingLoginParticle({
    Key? key,
    required this.controller,
    required this.delay,
    required this.size,
  }) : super(key: key);

  @override
  State<FloatingLoginParticle> createState() => _FloatingLoginParticleState();
}

class _FloatingLoginParticleState extends State<FloatingLoginParticle> {
  late double startX;
  late double startY;
  late double drift;

  @override
  void initState() {
    super.initState();
    final random = math.Random();
    startX = random.nextDouble();
    startY = random.nextDouble();
    drift = (random.nextDouble() - 0.5) * 0.3;
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.controller,
      builder: (context, child) {
        final progress = (widget.controller.value + widget.delay) % 1.0;
        final horizontalDrift = math.sin(progress * 2 * math.pi) * drift;

        return Positioned(
          left: MediaQuery.of(context).size.width * (startX + horizontalDrift),
          top: MediaQuery.of(context).size.height *
              (startY + math.sin(progress * 2 * math.pi) * 0.1),
          child: Opacity(
            opacity: 0.4 + math.sin(progress * math.pi) * 0.3,
            child: Container(
              width: widget.size,
              height: widget.size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.6),
                boxShadow: [
                  BoxShadow(
                    color: Colors.white.withOpacity(0.4),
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