class CarbonResponse {
  final double totalCo2;
  final double transport;
  final double food;
  final double electricity;
  final String score;
  final String suggestion;

  CarbonResponse({
    required this.totalCo2,
    required this.transport,
    required this.food,
    required this.electricity,
    required this.score,
    required this.suggestion,
  });

  factory CarbonResponse.fromJson(Map<String, dynamic> json) {
    return CarbonResponse(
      totalCo2: (json['total_co2'] as num).toDouble(),
      transport: (json['breakdown']['transport'] as num).toDouble(),
      food: (json['breakdown']['food'] as num).toDouble(),
      electricity: (json['breakdown']['electricity'] as num).toDouble(),
      score: json['score'],
      suggestion: json['suggestion'],
    );
  }
}
