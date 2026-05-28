import 'package:flutter/material.dart';
import 'dart:math';

class FloatingMotivation extends StatefulWidget {
  final Widget child;
  
  const FloatingMotivation({super.key, required this.child});
  
  @override
  State<FloatingMotivation> createState() => _FloatingMotivationState();
}

class _FloatingMotivationState extends State<FloatingMotivation> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isVisible = true;
  
  final List<String> _tips = [
    "💧 Bois de l'eau régulièrement",
    "🏃 30 min de sport par jour",
    "😴 Dors 7-8 heures par nuit",
    "🥗 Mange équilibré",
    "🧘 Prends des pauses",
    "📏 Calcule ton IMC",
    "🎯 Fixe-toi des objectifs",
    "📝 Note tes progrès",
  ];
  
  String _currentTip = "";
  
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _changeTip();
  }
  
  void _changeTip() {
    final random = Random();
    _currentTip = _tips[random.nextInt(_tips.length)];
    
    Future.delayed(const Duration(seconds: 15), () {
      if (mounted) {
        _changeTip();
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
    return Stack(
      children: [
        widget.child,
        if (_isVisible)
          Positioned(
            bottom: 80,
            right: 16,
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _isVisible = false;
                });
              },
              child: AnimatedSlide(
                duration: const Duration(milliseconds: 300),
                offset: _isVisible ? Offset.zero : const Offset(2, 0),
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 300),
                  opacity: _isVisible ? 1 : 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade600,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.2),
                          blurRadius: 10,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.lightbulb, color: Colors.white, size: 18),
                        const SizedBox(width: 8),
                        Text(
                          _currentTip,
                          style: const TextStyle(color: Colors.white, fontSize: 12),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.3),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.close, size: 16, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}