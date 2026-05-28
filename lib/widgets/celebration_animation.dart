import 'package:flutter/material.dart';
import 'dart:math';

class CelebrationAnimation extends StatefulWidget {
  final VoidCallback onComplete;
  
  const CelebrationAnimation({super.key, required this.onComplete});
  
  @override
  State<CelebrationAnimation> createState() => _CelebrationAnimationState();
}

class _CelebrationAnimationState extends State<CelebrationAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final Random _random = Random();
  
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..forward().then((_) {
        widget.onComplete();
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
        return Stack(
          children: [
            // Particules de célébration
            ...List.generate(20, (index) {
              final startX = _random.nextDouble();
              final startY = _random.nextDouble();
              final endX = startX + (_random.nextDouble() - 0.5) * 0.5;
              final endY = startY - _random.nextDouble() * 0.5;
              
              return Positioned(
                left: startX * MediaQuery.of(context).size.width,
                top: startY * MediaQuery.of(context).size.height,
                child: Opacity(
                  opacity: 1 - _controller.value,
                  child: Transform.translate(
                    offset: Offset(
                      (endX - startX) * MediaQuery.of(context).size.width * _controller.value,
                      (endY - startY) * MediaQuery.of(context).size.height * _controller.value,
                    ),
                    child: Icon(
                      Icons.star,
                      color: Colors.primaries[index % Colors.primaries.length],
                      size: 20 * (1 - _controller.value) + 10,
                    ),
                  ),
                ),
              );
            }),
            
            // Message de félicitations
            Center(
              child: Transform.scale(
                scale: 1 - _controller.value * 0.5,
                child: Opacity(
                  opacity: 1 - _controller.value,
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.8),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.emoji_events, size: 50, color: Colors.amber),
                        const SizedBox(height: 10),
                        const Text(
                          '🎉 NOUVEAU BADGE ! 🎉',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'Félicitations !',
                          style: TextStyle(color: Colors.white.withValues(alpha: 0.9)),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}