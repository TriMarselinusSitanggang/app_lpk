import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';
import '../models/models.dart';
import 'dart:math';

class StudentDashboard extends StatelessWidget {
  final Student student;
  final Function(String) onNavigate;

  const StudentDashboard({super.key, required this.student, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    final prog = programsMock.firstWhere((p) => p.id == student.programId, orElse: () => programsMock[0]);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Welcome Card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppTheme.slate950,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppTheme.slate800),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.teal.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppTheme.teal.withValues(alpha: 0.2)),
                  ),
                  child: Text('Kelas: ${prog.title}', style: const TextStyle(color: AppTheme.tealLight, fontSize: 9, fontWeight: FontWeight.w700)),
                ),
                const SizedBox(height: 12),
                RichText(
                  text: TextSpan(children: [
                    const TextSpan(text: 'Selamat datang,\n', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w300, color: Colors.white, height: 1.3)),
                    TextSpan(text: student.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppTheme.tealLight, height: 1.3)),
                  ]),
                ),
                const SizedBox(height: 8),
                Text(
                  'Terdaftar dalam bimbingan penempatan ${prog.country}.',
                  style: TextStyle(color: AppTheme.slate400, fontSize: 12, height: 1.4),
                ),
                const SizedBox(height: 16),
                Divider(color: AppTheme.slate800),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(children: [
                      Icon(Icons.calendar_today, size: 14, color: AppTheme.slate500),
                      const SizedBox(width: 6),
                      Text('Bergabung: ${student.joinedDate}', style: TextStyle(color: AppTheme.slate400, fontSize: 11)),
                    ]),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(color: AppTheme.teal.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(6), border: Border.all(color: AppTheme.teal.withValues(alpha: 0.2))),
                      child: Text('ID: ${student.id}', style: TextStyle(color: AppTheme.tealLight, fontSize: 9, fontWeight: FontWeight.w700)),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Streak Card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppTheme.slate200)),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('PRESENSI DIKLAT', style: TextStyle(color: AppTheme.slate500, fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 1)),
                    const Text('🔥 5 Days Streak', style: TextStyle(color: AppTheme.amber, fontSize: 11, fontWeight: FontWeight.w700)),
                  ],
                ),
                const SizedBox(height: 16),
                const Text('85%', style: TextStyle(fontSize: 36, fontWeight: FontWeight.w800, color: AppTheme.slate900)),
                Text('Kehadiran Kelas (25 dari 30 Sesi)', style: TextStyle(color: AppTheme.slate400, fontSize: 10)),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => onNavigate('student_learning'),
                    style: ElevatedButton.styleFrom(backgroundColor: AppTheme.slate900, padding: const EdgeInsets.symmetric(vertical: 12)),
                    child: const Text('Lanjutkan Belajar Modul 3', style: TextStyle(fontSize: 12)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Action Items
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppTheme.slate200)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Tindakan Penting (Action Required)', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppTheme.slate900)),
                const SizedBox(height: 4),
                Text('Selesaikan tugas administratif ini.', style: TextStyle(fontSize: 11, color: AppTheme.slate500)),
                const SizedBox(height: 16),

                // Task 1
                _ActionItem(
                  icon: Icons.warning_amber_rounded,
                  iconColor: AppTheme.amber,
                  title: 'Dokumen Kesehatan Belum Terunggah',
                  subtitle: 'Unggah bukti MCU Klinik rujukan BP2MI.',
                  tag: 'Urgent',
                  tagColor: AppTheme.amber,
                  actionLabel: 'Unggah Sekarang →',
                  onAction: () => onNavigate('student_documents'),
                ),
                const SizedBox(height: 12),

                // Task 2
                _ActionItem(
                  icon: Icons.quiz,
                  iconColor: AppTheme.slate400,
                  title: 'Selesaikan Kuiz Latih Modul Kanji',
                  subtitle: 'Skor minimal 75% benar.',
                  tag: 'Tugas',
                  tagColor: AppTheme.slate400,
                  actionLabel: 'Mulai Ujian →',
                  onAction: () => onNavigate('student_exam'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Deployment Readiness
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppTheme.slate200)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Kesiapan Keberangkatan', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppTheme.slate900)),
                const SizedBox(height: 16),
                Row(
                  children: [
                    // Progress Circle
                    SizedBox(
                      width: 80, height: 80,
                      child: CustomPaint(
                        painter: _ProgressCirclePainter(progress: student.progress / 100),
                        child: Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text('${student.progress}%', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.slate900)),
                              const Text('READY', style: TextStyle(fontSize: 7, fontWeight: FontWeight.w800, color: AppTheme.slate400, letterSpacing: 1)),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        children: [
                          _ReadinessRow(label: 'Bahasa', value: '100% Ok', color: AppTheme.emerald),
                          _ReadinessRow(label: 'Berkas Admin', value: '75% Kurang', color: AppTheme.amber),
                          _ReadinessRow(label: 'Verifikasi K3', value: 'Menunggu', color: AppTheme.rose),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: AppTheme.slate50, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppTheme.slate200.withValues(alpha: 0.6))),
                  child: Row(
                    children: [
                      Icon(Icons.emoji_events, color: AppTheme.teal, size: 18),
                      const SizedBox(width: 10),
                      const Expanded(child: Text('Perkiraan jadwal wawancara: 14 Juli 2026.', style: TextStyle(fontSize: 11, color: AppTheme.slate600))),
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
}

class _ActionItem extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final String tag;
  final Color tagColor;
  final String actionLabel;
  final VoidCallback onAction;

  const _ActionItem({required this.icon, required this.iconColor, required this.title, required this.subtitle, required this.tag, required this.tagColor, required this.actionLabel, required this.onAction});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), border: Border.all(color: AppTheme.slate200)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 24, height: 24,
            decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: iconColor, width: 2)),
            child: Icon(icon, size: 14, color: iconColor),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(child: Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppTheme.slate900))),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(color: tagColor.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(4)),
                      child: Text(tag, style: TextStyle(fontSize: 8, fontWeight: FontWeight.w800, color: tagColor, letterSpacing: 0.5)),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(subtitle, style: TextStyle(fontSize: 11, color: AppTheme.slate500)),
                const SizedBox(height: 6),
                GestureDetector(
                  onTap: onAction,
                  child: Text(actionLabel, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppTheme.teal)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ReadinessRow extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _ReadinessRow({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 11, color: AppTheme.slate500)),
          Text(value, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: color)),
        ],
      ),
    );
  }
}

class _ProgressCirclePainter extends CustomPainter {
  final double progress;

  _ProgressCirclePainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 6;

    // Background circle
    final bgPaint = Paint()..color = AppTheme.slate100..style = PaintingStyle.stroke..strokeWidth = 8;
    canvas.drawCircle(center, radius, bgPaint);

    // Progress arc
    final progressPaint = Paint()..color = AppTheme.teal..style = PaintingStyle.stroke..strokeWidth = 8..strokeCap = StrokeCap.round;
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), -pi / 2, 2 * pi * progress, false, progressPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
