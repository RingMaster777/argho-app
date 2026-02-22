import '../models/chemical.dart';

class MockData {
  static List<Chemical> getChemicals() {
    return [
      Chemical(
        id: '1',
        name: 'Sulfuric Acid',
        category: 'Acid',
        currentStock: 450,
        unit: 'L',
        minimumLevel: 200,
        status: ChemicalStatus.safe,
        totalPurchased: 1200,
        totalUsed: 750,
      ),
      Chemical(
        id: '2',
        name: 'Sodium Hydroxide',
        category: 'Base',
        currentStock: 180,
        unit: 'kg',
        minimumLevel: 150,
        status: ChemicalStatus.safe,
        totalPurchased: 800,
        totalUsed: 620,
      ),
      Chemical(
        id: '3',
        name: 'Hydrochloric Acid',
        category: 'Acid',
        currentStock: 95,
        unit: 'L',
        minimumLevel: 100,
        status: ChemicalStatus.low,
        totalPurchased: 600,
        totalUsed: 505,
      ),
      Chemical(
        id: '4',
        name: 'Ethanol',
        category: 'Solvent',
        currentStock: 320,
        unit: 'L',
        minimumLevel: 200,
        status: ChemicalStatus.safe,
        totalPurchased: 1500,
        totalUsed: 1180,
      ),
      Chemical(
        id: '5',
        name: 'Acetone',
        category: 'Solvent',
        currentStock: 145,
        unit: 'L',
        minimumLevel: 150,
        status: ChemicalStatus.low,
        totalPurchased: 900,
        totalUsed: 755,
      ),
      Chemical(
        id: '6',
        name: 'Ammonia',
        category: 'Base',
        currentStock: 35,
        unit: 'L',
        minimumLevel: 100,
        status: ChemicalStatus.critical,
        totalPurchased: 500,
        totalUsed: 465,
      ),
      Chemical(
        id: '7',
        name: 'Methanol',
        category: 'Solvent',
        currentStock: 220,
        unit: 'L',
        minimumLevel: 150,
        status: ChemicalStatus.safe,
        totalPurchased: 800,
        totalUsed: 580,
      ),
      Chemical(
        id: '8',
        name: 'Potassium Chloride',
        category: 'Salt',
        currentStock: 85,
        unit: 'kg',
        minimumLevel: 80,
        status: ChemicalStatus.low,
        totalPurchased: 400,
        totalUsed: 315,
      ),
    ];
  }

  static List<Prediction> getPredictions() {
    return [
      Prediction(
        chemicalName: 'Sulfuric Acid',
        estimatedQuantity: 200,
        unit: 'L',
        estimatedDate: 'March 2026',
        confidence: 92,
      ),
      Prediction(
        chemicalName: 'Ammonia',
        estimatedQuantity: 150,
        unit: 'L',
        estimatedDate: 'February 2026',
        confidence: 95,
      ),
      Prediction(
        chemicalName: 'Hydrochloric Acid',
        estimatedQuantity: 120,
        unit: 'L',
        estimatedDate: 'March 2026',
        confidence: 88,
      ),
      Prediction(
        chemicalName: 'Ethanol',
        estimatedQuantity: 250,
        unit: 'L',
        estimatedDate: 'April 2026',
        confidence: 85,
      ),
    ];
  }

  static List<MonthlyUsage> getMonthlyUsage() {
    return [
      MonthlyUsage(month: 'Aug', usage: 95),
      MonthlyUsage(month: 'Sep', usage: 110),
      MonthlyUsage(month: 'Oct', usage: 125),
      MonthlyUsage(month: 'Nov', usage: 105),
      MonthlyUsage(month: 'Dec', usage: 130),
      MonthlyUsage(month: 'Jan', usage: 115),
      MonthlyUsage(month: 'Feb', usage: 120),
    ];
  }

  static int getTotalChemicals() => getChemicals().length;

  static int getLowStockCount() {
    return getChemicals()
        .where((c) => c.status == ChemicalStatus.low || c.status == ChemicalStatus.critical)
        .length;
  }

  static Map<String, double> getTotalQuantity() {
    final chemicals = getChemicals();
    final totalKg = chemicals
        .where((c) => c.unit == 'kg')
        .fold(0.0, (sum, c) => sum + c.currentStock);
    final totalL = chemicals
        .where((c) => c.unit == 'L')
        .fold(0.0, (sum, c) => sum + c.currentStock);
    return {'kg': totalKg, 'L': totalL};
  }

  static double getMonthlyUsageTotal() => 120.0;
}
