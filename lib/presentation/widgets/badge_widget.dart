import 'package:flutter/material.dart' hide Badge;
import '../../data/models/badge.dart';

class BadgeWidget extends StatelessWidget {
  final Badge badge;

  const BadgeWidget({super.key, required this.badge});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(badge.icon, size: 40, color: Theme.of(context).primaryColor),
            const SizedBox(height: 16),
            Text(
              badge.name,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              badge.description,
              style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('${badge.points} pts', style: const TextStyle(fontWeight: FontWeight.bold)),
                badge.isUnlocked
                    ? const Chip(
                        label: Text('Débloqué', style: TextStyle(fontSize: 12, color: Colors.white)),
                        backgroundColor: Colors.green,
                      )
                    : const Chip(
                        label: Text('Verrouillé', style: TextStyle(fontSize: 12, color: Colors.white)),
                        backgroundColor: Colors.grey,
                      ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
