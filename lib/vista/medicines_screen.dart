import 'package:flutter/material.dart';
import 'package:myapp/modelo/Medicine.dart';
import 'package:myapp/service/medicine_service.dart';
import '../colors/app_colors.dart';

class MedicinesScreen extends StatefulWidget {
  const MedicinesScreen({super.key});

  @override
  State<MedicinesScreen> createState() => _MedicinesScreenState();
}

class _MedicinesScreenState extends State<MedicinesScreen> {
  final MedicineService _service = MedicineService();
  List<Medicine> _allMedicines = [];
  List<Medicine> _filteredMedicines = [];

  int _currentPage = 0;
  final int _rowsPerPage = 5;
  String _searchQuery = "";

  @override
  void initState() {
    super.initState();
    _loadMedicines();
  }

  Future<void> _loadMedicines() async {
    final medicines = await _service.fetchMedicines();
    setState(() {
      _allMedicines = medicines;
      _filteredMedicines = medicines;
    });
  }

  void _filterMedicines(String query) {
    setState(() {
      _searchQuery = query.toLowerCase();
      _filteredMedicines = _allMedicines
          .where((m) => m.name.toLowerCase().contains(_searchQuery))
          .toList();
      _currentPage = 0; // reset al inicio al buscar
    });
  }

  @override
  Widget build(BuildContext context) {
    // Paginación
    final startIndex = _currentPage * _rowsPerPage;
    final endIndex =
        (_currentPage + 1) * _rowsPerPage > _filteredMedicines.length
            ? _filteredMedicines.length
            : (_currentPage + 1) * _rowsPerPage;

    final currentPageData = _filteredMedicines.sublist(startIndex, endIndex);

    return Scaffold(
      appBar: AppBar(title: const Text("Medicinas 💊")),
      body: Column(
        children: [
          // 🔍 buscador
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: "Buscar medicina...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: _filterMedicines,
            ),
          ),
          const SizedBox(height: 10),

          // 📋 tabla de medicinas
          Expanded(
            child: SingleChildScrollView(
              child: DataTable(
                headingRowColor: MaterialStateProperty.all(AppColors.primary),
                headingTextStyle:
                    const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                columns: const [
                  DataColumn(label: Text("Nombre")),
                  DataColumn(label: Text("Concentración")),
                ],
                rows: currentPageData.map((med) {
                  return DataRow(cells: [
                    DataCell(Text(med.name)),
                    DataCell(Text(med.strength)),
                  ]);
                }).toList(),
              ),
            ),
          ),

          // 📄 paginación
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: _currentPage > 0
                    ? () => setState(() => _currentPage--)
                    : null,
                child: const Text("Anterior"),
              ),
              const SizedBox(width: 20),
              Text("Página ${_currentPage + 1}"),
              const SizedBox(width: 20),
              ElevatedButton(
                onPressed: endIndex < _filteredMedicines.length
                    ? () => setState(() => _currentPage++)
                    : null,
                child: const Text("Siguiente"),
              ),
            ],
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}
