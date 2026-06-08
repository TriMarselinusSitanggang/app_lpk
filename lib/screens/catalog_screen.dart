import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';
import '../models/models.dart';

class CatalogScreen extends StatefulWidget {
  final Function(String) onSelectProgram;
  final Function(String) onApply;

  const CatalogScreen({super.key, required this.onSelectProgram, required this.onApply});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  String searchQuery = '';
  String selectedCountry = 'All';
  String selectedCategory = 'All';

  final countries = ['All', 'Jepang', 'Korea Selatan', 'Jerman'];
  final categories = ['All', 'Manufacturing & Engineering', 'Healthcare & Nursing', 'Agriculture & Fishery', 'Hospitality & Tourism'];

  List<Program> get filteredPrograms {
    return programsMock.where((p) {
      final matchesSearch = p.title.toLowerCase().contains(searchQuery.toLowerCase()) ||
          p.category.toLowerCase().contains(searchQuery.toLowerCase()) ||
          p.description.toLowerCase().contains(searchQuery.toLowerCase());
      final matchesCountry = selectedCountry == 'All' || p.country == selectedCountry;
      final matchesCategory = selectedCategory == 'All' || p.category.contains(selectedCategory);
      return matchesSearch && matchesCountry && matchesCategory;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('TERSEDIA PROGRAM PELATIHAN', style: TextStyle(color: AppTheme.teal, fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 2)),
          const SizedBox(height: 6),
          const Text('Pilih Jalur Karir Global Anda', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: AppTheme.slate950)),
          const SizedBox(height: 6),
          Text('Lihat klasifikasi industri sesuai minat dan target negara.', style: TextStyle(color: AppTheme.slate600, fontSize: 12)),
          const SizedBox(height: 20),

          // Search
          TextField(
            onChanged: (v) => setState(() => searchQuery = v),
            decoration: InputDecoration(
              hintText: 'Cari program pelatihan...',
              prefixIcon: const Icon(Icons.search, color: AppTheme.slate400),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: AppTheme.slate200)),
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: AppTheme.slate200)),
            ),
          ),
          const SizedBox(height: 16),

          // Country Filters
          const Text('Negara Tujuan', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppTheme.slate500)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: countries.map((c) {
              final isSelected = selectedCountry == c;
              return ChoiceChip(
                label: Text(c == 'All' ? 'Semua' : c, style: TextStyle(fontSize: 11, color: isSelected ? Colors.white : AppTheme.slate700)),
                selected: isSelected,
                onSelected: (_) => setState(() => selectedCountry = c),
                selectedColor: AppTheme.teal,
                backgroundColor: Colors.white,
                side: BorderSide(color: isSelected ? AppTheme.teal : AppTheme.slate200),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              );
            }).toList(),
          ),
          const SizedBox(height: 12),

          // Category Filters
          const Text('Kategori Sektor', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppTheme.slate500)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: categories.map((c) {
              final isSelected = selectedCategory == c;
              return ChoiceChip(
                label: Text(c == 'All' ? 'Semua' : c, style: TextStyle(fontSize: 10, color: isSelected ? Colors.white : AppTheme.slate700)),
                selected: isSelected,
                onSelected: (_) => setState(() => selectedCategory = c),
                selectedColor: AppTheme.slate900,
                backgroundColor: Colors.white,
                side: BorderSide(color: isSelected ? AppTheme.slate900 : AppTheme.slate200),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              );
            }).toList(),
          ),
          const SizedBox(height: 8),

          // Reset
          TextButton(
            onPressed: () => setState(() { selectedCountry = 'All'; selectedCategory = 'All'; searchQuery = ''; }),
            child: const Text('Reset Semua Filter', style: TextStyle(fontSize: 11, color: AppTheme.slate500)),
          ),
          const SizedBox(height: 16),

          // Results
          if (filteredPrograms.isEmpty)
            Container(
              padding: const EdgeInsets.all(40),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppTheme.slate200)),
              child: Column(
                children: [
                  Icon(Icons.search_off, size: 40, color: AppTheme.slate400),
                  const SizedBox(height: 12),
                  const Text('Tidak ada program yang cocok', style: TextStyle(fontWeight: FontWeight.w700, color: AppTheme.slate800)),
                  const SizedBox(height: 4),
                  Text('Coba sesuaikan filter pencarian.', style: TextStyle(fontSize: 12, color: AppTheme.slate500)),
                ],
              ),
            )
          else
            ...filteredPrograms.map((p) => _CatalogProgramCard(
              program: p,
              onDetail: () => widget.onSelectProgram(p.id),
              onApply: () => widget.onApply(p.id),
            )),
        ],
      ),
    );
  }
}

class _CatalogProgramCard extends StatelessWidget {
  final Program program;
  final VoidCallback onDetail;
  final VoidCallback onApply;

  const _CatalogProgramCard({required this.program, required this.onDetail, required this.onApply});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.slate200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                child: Image.network(
                  program.image, height: 150, width: double.infinity, fit: BoxFit.cover,
                  errorBuilder: (ctx, err, st) => Container(height: 150, color: AppTheme.slate200, child: const Center(child: Icon(Icons.image, color: AppTheme.slate400))),
                ),
              ),
              Positioned(
                top: 10, left: 10,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: AppTheme.slate950.withValues(alpha: 0.9), borderRadius: BorderRadius.circular(20)),
                  child: Text(program.country, style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w600)),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(program.category, style: TextStyle(color: AppTheme.teal, fontSize: 9, fontWeight: FontWeight.w700, letterSpacing: 0.5)),
                const SizedBox(height: 4),
                Text(program.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.slate950)),
                const SizedBox(height: 6),
                Text(program.description, maxLines: 3, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 12, color: AppTheme.slate600, height: 1.4)),
                const SizedBox(height: 14),
                Divider(color: AppTheme.slate100),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('EST. GAJI', style: TextStyle(color: AppTheme.slate400, fontSize: 8, letterSpacing: 1)),
                        Text(program.salary.split(' / ')[0], style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: AppTheme.slate900)),
                      ],
                    ),
                    Row(
                      children: [
                        OutlinedButton(
                          onPressed: onDetail,
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            side: BorderSide(color: AppTheme.slate200),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          child: const Text('Detail', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: onApply,
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                            backgroundColor: AppTheme.teal,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          child: const Text('Daftar', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
