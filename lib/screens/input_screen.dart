import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../models/carbon_response.dart';
import '../widgets/result_sheet.dart';

class InputScreen extends StatefulWidget {
  const InputScreen({super.key});

  @override
  State<InputScreen> createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  String transportMode = "bus";
  String mealType = "veg";

  final distanceController = TextEditingController(text: "0");
  final electricityController = TextEditingController(text: "0");

  bool isLoading = false;

  Future<void> calculateFootprint() async {
    setState(() => isLoading = true);

    try {
      final response = await http
          .post(
            Uri.parse(
                "https://carbon-backend-bbve.onrender.com/calculate"),
            headers: {"Content-Type": "application/json"},
            body: jsonEncode({
              "transport_mode": transportMode,
              "distance_km": double.parse(distanceController.text),
              "meal_type": mealType,
              "electricity_kwh":
                  double.parse(electricityController.text),
            }),
          )
          .timeout(const Duration(seconds: 15));

      final result =
    CarbonResponse.fromJson(jsonDecode(response.body));

if (!mounted) return;

showModalBottomSheet(
  context: context,
  isScrollControlled: true,
  backgroundColor: Colors.transparent,
  builder: (_) => ResultSheet(result: result),
);

    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("🌱 Carbon Tracker 🌱 ")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            DropdownButtonFormField(
              value: transportMode,
              items: const [
                DropdownMenuItem(value: "car", child: Text("Car")),
                DropdownMenuItem(value: "bus", child: Text("Bus")),
                DropdownMenuItem(value: "bike", child: Text("Bike")),
                DropdownMenuItem(value: "walk", child: Text("Walk")),
              ],
              onChanged: (v) => setState(() => transportMode = v!),
              decoration:
                  const InputDecoration(labelText: "Transport"),
            ),

            const SizedBox(height: 10),
            TextField(
              controller: distanceController,
              keyboardType: TextInputType.number,
              decoration:
                  const InputDecoration(labelText: "Distance (km)"),
            ),

            const SizedBox(height: 10),
            DropdownButtonFormField(
              value: mealType,
              items: const [
                DropdownMenuItem(value: "veg", child: Text("Veg")),
                DropdownMenuItem(
                    value: "non-veg", child: Text("Non-Veg")),
              ],
              onChanged: (v) => setState(() => mealType = v!),
              decoration:
                  const InputDecoration(labelText: "Meal Type"),
            ),

            const SizedBox(height: 10),
            TextField(
              controller: electricityController,
              keyboardType: TextInputType.number,
              decoration:
                  const InputDecoration(labelText: "Electricity (kWh)"),
            ),

            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isLoading ? null : calculateFootprint,
                child: isLoading
                    ? const CircularProgressIndicator()
                    : const Text("Calculate"),
              ),
            )
          ],
        ),
      ),
    );
  }
}
