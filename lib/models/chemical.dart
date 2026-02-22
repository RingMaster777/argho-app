enum ChemicalStatus { safe, low, critical }

class Chemical {
  final String id;
  final String name;
  final String category;
  final double currentStock;
  final String unit;
  final double minimumLevel;
  final ChemicalStatus status;
  final double totalPurchased;
  final double totalUsed;

  Chemical({
    required this.id,
    required this.name,
    required this.category,
    required this.currentStock,
    required this.unit,
    required this.minimumLevel,
    required this.status,
    required this.totalPurchased,
    required this.totalUsed,
  });

  double get remainingQuantity => totalPurchased - totalUsed;
  double get stockPercentage => (currentStock / totalPurchased) * 100;
}

class Prediction {
  final String chemicalName;
  final double estimatedQuantity;
  final String unit;
  final String estimatedDate;
  final int confidence;

  Prediction({
    required this.chemicalName,
    required this.estimatedQuantity,
    required this.unit,
    required this.estimatedDate,
    required this.confidence,
  });
}

class MonthlyUsage {
  final String month;
  final double usage;

  MonthlyUsage({required this.month, required this.usage});
}
