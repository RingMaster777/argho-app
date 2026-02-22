import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../widgets/chemical_card.dart';
import '../theme/app_theme.dart';
import 'chemical_detail_screen.dart';
import '../models/chemical.dart';

class InventoryScreen extends StatefulWidget {
  const InventoryScreen({super.key});

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  String _searchQuery = '';
  String _selectedFilter = 'All';

  @override
  Widget build(BuildContext context) {
    final allChemicals = MockData.getChemicals();
    
    // Filter chemicals
    var filteredChemicals = allChemicals.where((chemical) {
      final matchesSearch = chemical.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          chemical.category.toLowerCase().contains(_searchQuery.toLowerCase());
      
      if (_selectedFilter == 'All') return matchesSearch;
      if (_selectedFilter == 'Safe') return matchesSearch && chemical.status == ChemicalStatus.safe;
      if (_selectedFilter == 'Low') return matchesSearch && chemical.status == ChemicalStatus.low;
      if (_selectedFilter == 'Critical') return matchesSearch && chemical.status == ChemicalStatus.critical;
      
      return matchesSearch;
    }).toList();

    final safeCount = allChemicals.where((c) => c.status == ChemicalStatus.safe).length;
    final lowCount = allChemicals.where((c) => c.status == ChemicalStatus.low).length;
    final criticalCount = allChemicals.where((c) => c.status == ChemicalStatus.critical).length;

    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Inventory'),
            Text(
              'All chemicals',
              style: TextStyle(fontSize: 12, color: AppTheme.gray500, fontWeight: FontWeight.normal),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Search chemicals...',
                prefixIcon: const Icon(Icons.search, color: AppTheme.gray400),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: AppTheme.gray200),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: AppTheme.gray200),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: AppTheme.blue600),
                ),
              ),
            ),
          ),

          // Status Filter Chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _FilterChip(
                  label: 'All (${allChemicals.length})',
                  isSelected: _selectedFilter == 'All',
                  onTap: () => setState(() => _selectedFilter = 'All'),
                ),
                const SizedBox(width: 8),
                _FilterChip(
                  label: 'Safe ($safeCount)',
                  isSelected: _selectedFilter == 'Safe',
                  color: AppTheme.green600,
                  bgColor: AppTheme.green50,
                  onTap: () => setState(() => _selectedFilter = 'Safe'),
                ),
                const SizedBox(width: 8),
                _FilterChip(
                  label: 'Low ($lowCount)',
                  isSelected: _selectedFilter == 'Low',
                  color: AppTheme.amber600,
                  bgColor: AppTheme.amber50,
                  onTap: () => setState(() => _selectedFilter = 'Low'),
                ),
                const SizedBox(width: 8),
                _FilterChip(
                  label: 'Critical ($criticalCount)',
                  isSelected: _selectedFilter == 'Critical',
                  color: AppTheme.red600,
                  bgColor: AppTheme.red50,
                  onTap: () => setState(() => _selectedFilter = 'Critical'),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Chemicals List
          Expanded(
            child: filteredChemicals.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.search_off, size: 64, color: AppTheme.gray400),
                        SizedBox(height: 16),
                        Text(
                          'No chemicals found',
                          style: TextStyle(color: AppTheme.gray600, fontSize: 16),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: filteredChemicals.length,
                    itemBuilder: (context, index) {
                      final chemical = filteredChemicals[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: ChemicalCard(
                          chemical: chemical,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ChemicalDetailScreen(chemical: chemical),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final Color? color;
  final Color? bgColor;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.isSelected,
    this.color,
    this.bgColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? (color ?? AppTheme.blue600) : (bgColor ?? AppTheme.gray100),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : (color ?? AppTheme.gray700),
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
