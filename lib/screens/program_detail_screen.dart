import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';
import '../models/models.dart';

class ProgramDetailScreen extends StatefulWidget {
  final String programId;
  final VoidCallback onBack;
  final Function(String) onApply;

  const ProgramDetailScreen({super.key, required this.programId, required this.onBack, required this.onApply});

  @override
  State<ProgramDetailScreen> createState() => _ProgramDetailScreenState();
}

class _ProgramDetailScreenState extends State<ProgramDetailScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late Program program;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    program = programsMock.firstWhere((p) => p.id == widget.programId, orElse: () => programsMock[0]);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Banner Image
          Stack(
            children: [
              Image.network(
                program.image, height: 220, width: double.infinity, fit: BoxFit.cover,
                errorBuilder: (ctx, err, st) => Container(height: 220, color: AppTheme.slate800),
              ),
              Container(
                height: 220,
                decoration: BoxDecoration(
                  gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.transparent, AppTheme.slate950.withValues(alpha: 0.8)]),
                ),
              ),
              Positioned(
                bottom: 16, left: 16, right: 16,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(color: AppTheme.teal, borderRadius: BorderRadius.circular(20)),
                      child: Text(program.country, style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w700)),
                    ),
                    const SizedBox(height: 8),
                    Text(program.title, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800)),
                    Text(program.category, style: TextStyle(color: AppTheme.tealLight, fontSize: 12, fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
            ],
          ),

          // Info Row
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            color: AppTheme.slate50,
            child: Row(
              children: [
                _InfoCell(label: 'DURASI', value: '${program.duration.split(' ')[0]} ${program.duration.split(' ')[1]}', border: true),
                _InfoCell(label: 'EST. GAJI', value: program.salary.split(' / ')[0], color: AppTheme.teal, border: true),
                _InfoCell(label: 'BIAYA', value: '${program.fee.split(' ')[0]} ${program.fee.split(' ')[1]}'),
              ],
            ),
          ),

          // Tabs
          Container(
            color: Colors.white,
            child: TabBar(
              controller: _tabController,
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              labelStyle: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
              unselectedLabelStyle: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
              indicatorColor: AppTheme.teal,
              labelColor: AppTheme.teal,
              unselectedLabelColor: AppTheme.slate500,
              tabs: const [
                Tab(text: 'Tentang'),
                Tab(text: 'Persyaratan'),
                Tab(text: 'Kurikulum'),
                Tab(text: 'Benefit'),
              ],
            ),
          ),

          // Tab Content
          SizedBox(
            height: 400,
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildAboutTab(),
                _buildRequirementsTab(),
                _buildSyllabusTab(),
                _buildBenefitsTab(),
              ],
            ),
          ),

          // Action Buttons
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => widget.onApply(program.id),
                    icon: const Icon(Icons.person_add, size: 18),
                    label: const Text('Daftar Kelas Diklat'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.teal,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // Contact Card
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppTheme.slate900,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppTheme.slate800),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('KONSULTASIKAN LANGSUNG', style: TextStyle(color: AppTheme.tealLight, fontSize: 9, fontWeight: FontWeight.w800, letterSpacing: 1.5)),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 24,
                            backgroundImage: NetworkImage(program.contactPerson.avatar),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(program.contactPerson.name, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w800)),
                                Text(program.contactPerson.role, style: TextStyle(color: AppTheme.tealLight, fontSize: 10)),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.phone, size: 16),
                          label: Text('Chat WhatsApp ${program.contactPerson.name.split(',')[0]}'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppTheme.emerald,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAboutTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Deskripsi Singkat', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.slate900)),
          const SizedBox(height: 8),
          Text(program.description, style: TextStyle(fontSize: 13, color: AppTheme.slate600, height: 1.5)),
          const SizedBox(height: 16),
          _InfoBox(label: 'JALUR VISA KERJA', value: program.country == 'Jepang' ? 'Specified Skilled Worker (SSW)' : program.country == 'Korea Selatan' ? 'Visa Kerja G-to-G E-9' : 'Duales System Ausbildung'),
          const SizedBox(height: 10),
          const _InfoBox(label: 'FASILITAS UTAMA', value: 'Lembaga Pengirim Resmi Berizin Kemenaker'),
        ],
      ),
    );
  }

  Widget _buildRequirementsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Syarat Fisik & Administrasi', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.slate900)),
          const SizedBox(height: 12),
          ...program.requirements.map((r) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.check_circle, color: AppTheme.teal, size: 18),
                const SizedBox(width: 10),
                Expanded(child: Text(r, style: TextStyle(fontSize: 13, color: AppTheme.slate600, height: 1.4))),
              ],
            ),
          )),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: const Color(0xFFFEF3C7), borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFFDE68A))),
            child: const Text(
              'Catatan: Seluruh dokumen wajib diverifikasi sebelum pendaftaran ujian internasional resmi.',
              style: TextStyle(fontSize: 11, color: Color(0xFF92400E), height: 1.4),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSyllabusTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Materi Bimbingan Terfokus', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.slate900)),
          const SizedBox(height: 12),
          ...program.syllabus.asMap().entries.map((e) => Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: AppTheme.slate50, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppTheme.slate200)),
            child: Row(
              children: [
                Container(
                  width: 28, height: 28,
                  decoration: BoxDecoration(color: AppTheme.teal, borderRadius: BorderRadius.circular(8)),
                  child: Center(child: Text('0${e.key + 1}', style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700))),
                ),
                const SizedBox(width: 12),
                Expanded(child: Text(e.value, style: const TextStyle(fontSize: 13, color: AppTheme.slate700, fontWeight: FontWeight.w500))),
              ],
            ),
          )),
        ],
      ),
    );
  }

  Widget _buildBenefitsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Fasilitas & Jaminan dari Mitra', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.slate900)),
          const SizedBox(height: 12),
          ...program.features.map((f) => Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFF0FDF4),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFBBF7D0)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.check_circle, color: AppTheme.emerald, size: 18),
                const SizedBox(width: 10),
                Expanded(child: Text(f, style: const TextStyle(fontSize: 13, color: Color(0xFF14532D), fontWeight: FontWeight.w500))),
              ],
            ),
          )),
        ],
      ),
    );
  }
}

class _InfoCell extends StatelessWidget {
  final String label;
  final String value;
  final Color? color;
  final bool border;

  const _InfoCell({required this.label, required this.value, this.color, this.border = false});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          border: border ? Border(right: BorderSide(color: AppTheme.slate200)) : null,
        ),
        child: Column(
          children: [
            Text(label, style: TextStyle(color: AppTheme.slate400, fontSize: 8, letterSpacing: 1)),
            const SizedBox(height: 4),
            Text(value, textAlign: TextAlign.center, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: color ?? AppTheme.slate900)),
          ],
        ),
      ),
    );
  }
}

class _InfoBox extends StatelessWidget {
  final String label;
  final String value;

  const _InfoBox({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: AppTheme.slate50, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppTheme.slate200.withValues(alpha: 0.6))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(color: AppTheme.slate500, fontSize: 9, fontWeight: FontWeight.w700, letterSpacing: 1)),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppTheme.slate800)),
        ],
      ),
    );
  }
}
