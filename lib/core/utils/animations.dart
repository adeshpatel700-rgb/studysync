// lib/core/utils/animations.dart
import 'package:flutter/material.dart';

class AppAnimations {
  // Slide in from bottom animation
  static Widget slideInFromBottom({
    required Widget child,
    required AnimationController controller,
    double delay = 0.0,
  }) {
    final animation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: controller,
      curve: Interval(delay, 1.0, curve: Curves.easeOutCubic),
    ));

    return SlideTransition(
      position: animation,
      child: FadeTransition(
        opacity: CurvedAnimation(
          parent: controller,
          curve: Interval(delay, 1.0, curve: Curves.easeOut),
        ),
        child: child,
      ),
    );
  }

  // Scale animation
  static Widget scaleIn({
    required Widget child,
    required AnimationController controller,
    double delay = 0.0,
  }) {
    final animation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: controller,
      curve: Interval(delay, 1.0, curve: Curves.elasticOut),
    ));

    return ScaleTransition(
      scale: animation,
      child: FadeTransition(
        opacity: CurvedAnimation(
          parent: controller,
          curve: Interval(delay, 1.0, curve: Curves.easeOut),
        ),
        child: child,
      ),
    );
  }

  // Shimmer loading effect
  static Widget shimmerEffect({
    required Widget child,
    bool isLoading = false,
  }) {
    if (!isLoading) return child;

    return AnimatedBuilder(
      animation: AlwaysStoppedAnimation(0.5),
      builder: (context, _) {
        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.grey[300]!,
                Colors.grey[100]!,
                Colors.grey[300]!,
              ],
              stops: const [0.1, 0.3, 0.4],
              begin: const Alignment(-1.0, -0.3),
              end: const Alignment(1.0, 0.3),
            ),
          ),
          child: child,
        );
      },
    );
  }
}
