import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';


class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF4DB6AC), // Teal
              Color(0xFF00897B), // Darker Teal
              Color(0xFF00695C), // Darkest Teal
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo/Icon with Pulse Animation
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 20,
                      spreadRadius: 5,
                    )
                  ],
                ),
                child: const Icon(
                  Icons.accessibility_new_rounded,
                  size: 80,
                  color: Colors.white,
                ),
              )
              .animate(onPlay: (controller) => controller.repeat(reverse: true))
              .scale(duration: 1000.ms, begin: const Offset(1, 1), end: const Offset(1.1, 1.1))
              .then() // After scale
              .shimmer(duration: 1500.ms, color: Colors.white.withOpacity(0.5)),

              const SizedBox(height: 30),

              // App Name with Fade & Slide
              Text(
                'Spine Care',
                style: const TextStyle(
                  fontFamily: 'Cairo', // Use local font
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 1.2,
                ),
              ).animate().fadeIn(duration: 800.ms).slideY(begin: 0.3, end: 0),

              const SizedBox(height: 10),

              Text(
                'Your Health, Our Priority',
                style: const TextStyle(
                  fontFamily: 'Cairo', // Use local font
                  fontSize: 16,
                  color: Colors.white70,
                ),
              ).animate().fadeIn(delay: 500.ms, duration: 800.ms),

              const SizedBox(height: 60),

              // Loading Indicator
              const CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              ).animate().fadeIn(delay: 1000.ms),
            ],
          ),
        ),
      ),
    );
  }
}
