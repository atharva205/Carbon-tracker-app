import 'package:flutter/material.dart';

class EcoBadge extends StatelessWidget {
  final String score;

  const EcoBadge({super.key, required this.score});

  Color get color {
    switch (score) {
      case "LOW":
        return Colors.green;
      case "MEDIUM":
        return Colors.orange;
      default:
        return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(
        score,
        style: const TextStyle(color: Colors.white),
      ),
      backgroundColor: color,
    );
  }
}
