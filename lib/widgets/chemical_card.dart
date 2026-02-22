import 'package:flutter/material.dart';
import '../models/chemical.dart';
import '../theme/app_theme.dart';

class ChemicalCard extends StatelessWidget {
  final Chemical chemical;
  final VoidCallback onTap;

  const ChemicalCard({
    super.key,
    required this.chemical,
    required this.onTap,
  });

  Color _getStatusColor() {
    switch (chemical.status) {
      case ChemicalStatus.safe:
        return AppTheme.green600;
      case ChemicalStatus.low:
        return AppTheme.amber600;
      case ChemicalStatus.critical:
        return AppTheme.red600;
    }
  }

  Color _getStatusBgColor() {
    switch (chemical.status) {
      case ChemicalStatus.safe:
        return AppTheme.green100;
      case ChemicalStatus.low:
        return AppTheme.amber100;
      case ChemicalStatus.critical:
        return AppTheme.red100;
    }
  }

  String _getStatusText() {
    switch (chemical.status) {
      case ChemicalStatus.safe:
        return 'Safe';
      case ChemicalStatus.low:
        return 'Low';
      case ChemicalStatus.critical:
        return 'Critical';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppTheme.blue100,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.science,
                      color: AppTheme.blue600,
                      size: 20,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: _getStatusBgColor(),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _getStatusColor().withOpacity(0.3),
                      ),
                    ),
                    child: Text(
                      _getStatusText(),
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: _getStatusColor(),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                chemical.name,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.gray900,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                chemical.category,
                style: const TextStyle(
                  fontSize: 13,
                  color: AppTheme.gray600,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Current Stock',
                        style: TextStyle(
                          fontSize: 11,
                          color: AppTheme.gray500,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${chemical.currentStock} ${chemical.unit}',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.gray900,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text(
                        'Min Level',
                        style: TextStyle(
                          fontSize: 11,
                          color: AppTheme.gray500,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${chemical.minimumLevel} ${chemical.unit}',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.gray900,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
