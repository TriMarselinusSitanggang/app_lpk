import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';
import '../models/models.dart';

class AdminStudents extends StatefulWidget {
  final List<Student> students;
  final Function(Student) onUpdateStudent;

  const AdminStudents({super.key, required this.students, required this.onUpdateStudent});

  @override
  State<AdminStudents> createState() => _AdminStudentsState();
}

class _AdminStudentsState extends State<AdminStudents> {
  String searchQuery = '';
  String selectedProgFilter = 'All';
  String selectedStatusFilter = 'All';

  List<Student> get filteredStudents {
    return widget.students.where((s) {
      final matchesSearch = s.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
          s.id.toLowerCase().contains(searchQuery.toLowerCase()) ||
          s.languageLevel.toLowerCase().contains(searchQuery.toLowerCase());
      final matchesProg = selectedProgFilter == 'All' || s.programId == selectedProgFilter;
      final matchesStatus = selectedStatusFilter == 'All' || s.status.label == selectedStatusFilter;
      return matchesSearch && matchesProg && matchesStatus;
    }).toList();
  }

  void _showStudentModal(Student student) {
    StudentStatus tempStatus = student.status;
    double tempProgress = student.progress.toDouble();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Container(
              margin: const EdgeInsets.only(top: 60),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: Padding(
                padding: EdgeInsets.fromLTRB(20, 20, 20, MediaQuery.of(context).viewInsets.bottom + 20),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Handle bar
                      Center(
                        child: Container(
                          width: 40, height: 4,
                          decoration: BoxDecoration(color: AppTheme.slate300, borderRadius: BorderRadius.circular(2)),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Profile
                      Row(
                        children: [
                          CircleAvatar(radius: 28, backgroundImage: NetworkImage(student.avatar)),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(student.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.slate950)),
                                Text('ID: ${student.id}', style: TextStyle(fontSize: 11, color: AppTheme.slate500)),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: () => Navigator.pop(ctx),
                            icon: const Icon(Icons.close, color: AppTheme.slate400),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Divider(color: AppTheme.slate100),
                      const SizedBox(height: 16),

                      // Document Verification
                      Text('VERIFIKASI BERKAS:', style: TextStyle(color: AppTheme.slate500, fontSize: 9, fontWeight: FontWeight.w800, letterSpacing: 1.5)),
                      const SizedBox(height: 12),

                      _DocVerifyRow(
                        label: 'Paspor RI',
                        status: student.documents.passport,
                        onVerify: () {
                          setState(() => student.documents.passport = DocStatus.approved);
                          setModalState(() {});
                          widget.onUpdateStudent(student.copyWith(
                            documents: student.documents.copyWith(passport: DocStatus.approved),
                            progress: (student.progress + 6).clamp(0, 100),
                          ));
                        },
                      ),
                      _DocVerifyRow(
                        label: 'Kesehatan MCU',
                        status: student.documents.medicalCert,
                        onVerify: () {
                          setState(() => student.documents.medicalCert = DocStatus.approved);
                          setModalState(() {});
                          widget.onUpdateStudent(student.copyWith(
                            documents: student.documents.copyWith(medicalCert: DocStatus.approved),
                            progress: (student.progress + 6).clamp(0, 100),
                          ));
                        },
                      ),

                      const SizedBox(height: 20),
                      Divider(color: AppTheme.slate100),
                      const SizedBox(height: 16),

                      // Status & Progress
                      Text('PERBARUI STATUS:', style: TextStyle(color: AppTheme.slate500, fontSize: 9, fontWeight: FontWeight.w800, letterSpacing: 1.5)),
                      const SizedBox(height: 12),

                      // Progress Slider
                      Text('Progress: ${tempProgress.toInt()}%', style: TextStyle(fontSize: 12, color: AppTheme.slate500)),
                      Slider(
                        value: tempProgress,
                        min: 0, max: 100,
                        activeColor: AppTheme.indigo,
                        onChanged: (v) => setModalState(() => tempProgress = v),
                      ),

                      // Status Dropdown
                      DropdownButtonFormField<StudentStatus>(
                        initialValue: tempStatus,
                        items: StudentStatus.values.map((s) => DropdownMenuItem(value: s, child: Text(s.label, style: const TextStyle(fontSize: 13)))).toList(),
                        onChanged: (v) => setModalState(() => tempStatus = v!),
                        decoration: InputDecoration(
                          labelText: 'Status Terbaru',
                          labelStyle: TextStyle(fontSize: 11, color: AppTheme.slate500),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Actions
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => Navigator.pop(ctx),
                              child: const Text('Batal'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                widget.onUpdateStudent(student.copyWith(
                                  status: tempStatus,
                                  progress: tempProgress.toInt(),
                                ));
                                Navigator.pop(ctx);
                              },
                              style: ElevatedButton.styleFrom(backgroundColor: AppTheme.slate900),
                              child: const Text('Simpan'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Database Kandidat', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppTheme.slate900)),
                  Text('Kelola verifikasi berkas dan kualifikasi siswa.', style: TextStyle(fontSize: 11, color: AppTheme.slate500)),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(color: AppTheme.slate100, borderRadius: BorderRadius.circular(20)),
                child: Text('${filteredStudents.length}/${widget.students.length}', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: AppTheme.slate600)),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Search
          TextField(
            onChanged: (v) => setState(() => searchQuery = v),
            decoration: InputDecoration(
              hintText: 'Cari nama, ID, level bahasa...',
              prefixIcon: const Icon(Icons.search, color: AppTheme.slate400, size: 20),
              filled: true, fillColor: Colors.white,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: AppTheme.slate200)),
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: AppTheme.slate200)),
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
            ),
            style: const TextStyle(fontSize: 13),
          ),
          const SizedBox(height: 12),

          // Filters Row
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  initialValue: selectedProgFilter,
                  isExpanded: true,
                  items: [
                    const DropdownMenuItem(value: 'All', child: Text('Semua Program', style: TextStyle(fontSize: 11))),
                    ...programsMock.map((p) => DropdownMenuItem(value: p.id, child: Text(p.country, style: const TextStyle(fontSize: 11)))),
                  ],
                  onChanged: (v) => setState(() => selectedProgFilter = v!),
                  decoration: InputDecoration(
                    labelText: 'Program',
                    labelStyle: TextStyle(fontSize: 10, color: AppTheme.slate400),
                    filled: true, fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: AppTheme.slate200)),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: DropdownButtonFormField<String>(
                  initialValue: selectedStatusFilter,
                  isExpanded: true,
                  items: ['All', 'In Training', 'Interviewing', 'Visa Prep', 'Deployed']
                      .map((s) => DropdownMenuItem(value: s, child: Text(s == 'All' ? 'Semua Status' : s, style: const TextStyle(fontSize: 11))))
                      .toList(),
                  onChanged: (v) => setState(() => selectedStatusFilter = v!),
                  decoration: InputDecoration(
                    labelText: 'Status',
                    labelStyle: TextStyle(fontSize: 10, color: AppTheme.slate400),
                    filled: true, fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: AppTheme.slate200)),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Student Cards
          if (filteredStudents.isEmpty)
            Container(
              padding: const EdgeInsets.all(40),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppTheme.slate200)),
              child: const Center(child: Text('Tidak ada kandidat ditemukan.', style: TextStyle(color: AppTheme.slate500))),
            )
          else
            ...filteredStudents.map((s) {
              final prog = programsMock.firstWhere((p) => p.id == s.programId, orElse: () => programsMock[0]);
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppTheme.slate200)),
                child: Column(
                  children: [
                    Row(
                      children: [
                        CircleAvatar(radius: 20, backgroundImage: NetworkImage(s.avatar)),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(s.name, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppTheme.slate900)),
                              Text('${prog.title} • ${prog.country}', style: TextStyle(fontSize: 10, color: AppTheme.slate500)),
                            ],
                          ),
                        ),
                        _StatusBadge(status: s.status),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                            decoration: BoxDecoration(color: AppTheme.slate100, borderRadius: BorderRadius.circular(4), border: Border.all(color: AppTheme.slate200)),
                            child: Text(s.languageLevel, style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w700, color: AppTheme.slate700)),
                          ),
                          const SizedBox(width: 8),
                          Text('📄 ${s.documents.approvedCount}/4', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: s.documents.approvedCount == 4 ? AppTheme.emerald : AppTheme.slate500)),
                        ]),
                        OutlinedButton(
                          onPressed: () => _showStudentModal(s),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            side: BorderSide(color: AppTheme.indigo.withValues(alpha: 0.3)),
                            foregroundColor: AppTheme.indigo,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          child: const Text('Kelola', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            }),
        ],
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final StudentStatus status;

  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    Color bg, fg;
    switch (status) {
      case StudentStatus.deployed:
        bg = const Color(0xFFD1FAE5); fg = const Color(0xFF065F46);
      case StudentStatus.visaPrep:
        bg = AppTheme.teal.withValues(alpha: 0.1); fg = AppTheme.tealDark;
      case StudentStatus.interviewing:
        bg = AppTheme.amber.withValues(alpha: 0.1); fg = const Color(0xFF92400E);
      case StudentStatus.inTraining:
        bg = AppTheme.indigo.withValues(alpha: 0.1); fg = AppTheme.indigo;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(20), border: Border.all(color: fg.withValues(alpha: 0.2))),
      child: Text(status.label, style: TextStyle(fontSize: 9, fontWeight: FontWeight.w700, color: fg, letterSpacing: 0.3)),
    );
  }
}

class _DocVerifyRow extends StatelessWidget {
  final String label;
  final DocStatus status;
  final VoidCallback onVerify;

  const _DocVerifyRow({required this.label, required this.status, required this.onVerify});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), border: Border.all(color: AppTheme.slate200)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppTheme.slate900)),
              Text('Status: ${status.label}', style: TextStyle(fontSize: 10, color: AppTheme.slate500)),
            ],
          ),
          if (status == DocStatus.reviewing)
            ElevatedButton(
              onPressed: onVerify,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.emerald,
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                minimumSize: Size.zero,
              ),
              child: const Text('Verify', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700)),
            )
          else if (status == DocStatus.approved)
            const Text('✓ Verified', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppTheme.emerald))
          else
            Text('Missing', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppTheme.rose)),
        ],
      ),
    );
  }
}
