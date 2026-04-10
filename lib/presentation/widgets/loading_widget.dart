import 'package:flutter/material.dart';

class LoadingWidget extends StatelessWidget {
  const LoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // ✨ Pulsing celestial orb
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.5, end: 1.0),
            duration: const Duration(seconds: 1),
            builder: (context, scale, child) {
              return Transform.scale(
                scale: scale,
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        Colors.cyan.withOpacity(0.8),
                        Colors.purpleAccent.withOpacity(0.6),
                        Colors.indigo.withOpacity(0.3),
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.cyan.withOpacity(0.4),
                        blurRadius: 30,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: const CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    strokeWidth: 4,
                    backgroundColor: Colors.white24,
                  ),
                ),
              );
            },
          ),

          const SizedBox(height: 32),

          // 🌌 Loading text with shimmer
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.2, end: 1.0),
            duration: const Duration(milliseconds: 1200),
            builder: (context, opacity, child) {
              return Opacity(
                opacity: opacity,
                child: const Text(
                  "Searching for user...",
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white70,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 1.2,
                  ),
                ),
              );
            },
          ),

          const SizedBox(height: 8),

          // ✨ Orbiting dots
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildOrbitingDot(0),
              const SizedBox(width: 12),
              _buildOrbitingDot(1),
              const SizedBox(width: 12),
              _buildOrbitingDot(2),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOrbitingDot(int index) {
    return TweenAnimationBuilder(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 800 + (index * 200)),
      builder: (context, value, child) {
        return Transform.scale(
          scale: 0.3 + (0.7 * value),
          child: Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.6 * value),
              shape: BoxShape.circle,
            ),
          ),
        );
      },
    );
  }
}
