import 'package:flutter/material.dart';
import '../models/carbon_response.dart';
import 'eco_badge.dart';

class ResultSheet extends StatelessWidget {
  final CarbonResponse result;

  const ResultSheet({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            "🌱 Your Carbon Footprint",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          EcoBadge(score: result.score),

          const SizedBox(height: 12),
          Text("Total CO₂: ${result.totalCo2} kg"),

          const Divider(),
          Text("🚗 Transport: ${result.transport} kg"),
          Text("🍽 Food: ${result.food} kg"),
          Text("⚡ Electricity: ${result.electricity} kg"),

          const SizedBox(height: 12),
          /*Text(
            result.suggestion,
            style: const TextStyle(fontStyle: FontStyle.italic),
          ),*/

          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Close"),
          )
        ],
      ),
    );
  }
}
