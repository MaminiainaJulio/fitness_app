import 'package:flutter/material.dart';

class AdaptiveProgressIndicator extends StatelessWidget {
  final double value;
  final Color? color;
  final double height;
  
  const AdaptiveProgressIndicator({
    super.key,
    required this.value,
    this.color,
    this.height = 8,
  });
  
  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final progressColor = color ?? Theme.of(context).primaryColor;
    
    return ClipRRect(
      borderRadius: BorderRadius.circular(height / 2),
      child: LinearProgressIndicator(
        value: value.clamp(0.0, 1.0),
        backgroundColor: isDarkMode ? Colors.grey.shade800 : Colors.grey.shade200,
        color: progressColor,
        minHeight: height,
      ),
    );
  }
}