import 'package:flutter/material.dart';
import 'dart:math';
import '../theme/app_theme.dart';
import '../models/models.dart';

class AdminOverview extends StatelessWidget {
  final List<Student> students;

  const AdminOverview({super.key, required this.students});

  @override
  Widget build(BuildContext context) {
    final totalStudents = students.length * 12 + 1012;
    final activeStudents = students.where((s) => s.status != StudentStatus.deployed).length * 8 + 840;
    final totalOutstanding = students.fold<double>(0, (acc, s) => acc + s.balance);
    int pendingDocs = students.fold<int>(0, (acc, s) {
      int c = 0;
      if (s.documents.passport == DocStatus.reviewing) c++;
      if (s.documents.diploma == DocStatus.reviewing) c++;
      if (s.documents.nationalId == DocStatus.reviewing) c++;
      if (s.documents.medicalCert == DocStatus.reviewing) c++;
      return acc + c;
    }) + 124;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Ringkasan Operasional', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppTheme.slate950)),
                    Text('Metrik performa rekrutmen dan status audit.', style: TextStyle(fontSize: 11, color: AppTheme.slate500)),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: AppTheme.indigo.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(6), border: Border.all(color: AppTheme.indigo.withValues(alpha: 0.2))),
                child: const Text('Updated Live', style: TextStyle(color: AppTheme.indigo, fontSize: 9, fontWeight: FontWeight.w700, letterSpacing: 0.5)),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // KPI Grid
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.5,
            children: [
              _KPICard(icon: Icons.people, label: 'TOTAL REGISTRASI', value: '$totalStudents', sub: 'Siswa Terdaftar', color: AppTheme.indigo),
              _KPICard(icon: Icons.emoji_events, label: 'AKTIF DIKLAT', value: '$activeStudents', sub: 'Kelas Asrama Aktif', color: AppTheme.emerald),
              _KPICard(icon: Icons.description, label: 'BERKAS PENDING', value: '$pendingDocs', sub: 'Butuh Verifikasi', color: AppTheme.amber),
              _KPICard(icon: Icons.attach_money, label: 'OUTSTANDING', value: 'Rp ${(totalOutstanding / 1000000).toStringAsFixed(1)} JT', sub: 'Sisa Angsuran', color: AppTheme.rose),
            ],
          ),
          const SizedBox(height: 20),

          // Growth Chart
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppTheme.slate200)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('GRAFIK PERTUMBUHAN PENDAFTARAN (2026)', style: TextStyle(color: AppTheme.slate500, fontSize: 9, fontWeight: FontWeight.w800, letterSpacing: 1)),
                const SizedBox(height: 16),
                SizedBox(
                  height: 180,
                  child: CustomPaint(
                    size: const Size(double.infinity, 180),
                    painter: _GrowthChartPainter(),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Country Donut
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppTheme.slate200)),
            child: Column(
              children: [
                Text('PROPORSI NEGARA TUJUAN', style: TextStyle(color: AppTheme.slate500, fontSize: 9, fontWeight: FontWeight.w800, letterSpacing: 1)),
                const SizedBox(height: 16),
                SizedBox(
                  height: 160, width: 160,
                  child: CustomPaint(
                    painter: _DonutChartPainter(),
                    child: const Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('457', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppTheme.slate800)),
                          Text('CANDIDATES', style: TextStyle(fontSize: 7, fontWeight: FontWeight.w800, color: AppTheme.slate400, letterSpacing: 1)),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                _LegendItem(color: AppTheme.teal, label: 'Jepang (TITP/SSW)', value: '55% (251)'),
                const SizedBox(height: 6),
                _LegendItem(color: AppTheme.indigo, label: 'Korea Selatan (E-9)', value: '30% (137)'),
                const SizedBox(height: 6),
                _LegendItem(color: AppTheme.amber, label: 'Jerman (Ausbildung)', value: '15% (69)'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _KPICard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final String sub;
  final Color color;

  const _KPICard({required this.icon, required this.label, required this.value, required this.sub, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppTheme.slate200)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 36, height: 36,
                decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)),
                child: Icon(icon, color: color, size: 18),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: TextStyle(color: AppTheme.slate400, fontSize: 8, fontWeight: FontWeight.w800, letterSpacing: 1)),
              Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: color == AppTheme.rose ? AppTheme.rose : AppTheme.slate900)),
              Text(sub, style: TextStyle(color: AppTheme.slate400, fontSize: 9)),
            ],
          ),
        ],
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;
  final String value;

  const _LegendItem({required this.color, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(children: [
          Container(width: 10, height: 10, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2))),
          const SizedBox(width: 8),
          Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppTheme.slate800)),
        ]),
        Text(value, style: TextStyle(fontSize: 10, color: AppTheme.slate500)),
      ],
    );
  }
}

class _GrowthChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final data = [45.0, 55, 72, 85, 110, 120];
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun'];
    final maxVal = 130.0;
    final chartH = size.height - 30;

    // Grid lines
    for (int i = 0; i < 4; i++) {
      final y = chartH * i / 3;
      final paint = Paint()..color = AppTheme.slate100..strokeWidth = 1;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }

    // Area & Line
    final path = Path();
    final linePath = Path();
    final points = <Offset>[];

    for (int i = 0; i < data.length; i++) {
      final x = i * size.width / (data.length - 1);
      final y = chartH - (data[i] / maxVal) * chartH;
      points.add(Offset(x, y));
      if (i == 0) {
        linePath.moveTo(x, y);
        path.moveTo(0, chartH);
        path.lineTo(x, y);
      } else {
        linePath.lineTo(x, y);
        path.lineTo(x, y);
      }
    }
    path.lineTo(size.width, chartH);
    path.close();

    // Fill area
    final areaPaint = Paint()..color = AppTheme.indigo.withValues(alpha: 0.08)..style = PaintingStyle.fill;
    canvas.drawPath(path, areaPaint);

    // Line
    final linePaint = Paint()..color = AppTheme.indigo..strokeWidth = 3..style = PaintingStyle.stroke..strokeCap = StrokeCap.round;
    canvas.drawPath(linePath, linePaint);

    // Points & labels
    for (int i = 0; i < points.length; i++) {
      canvas.drawCircle(points[i], 5, Paint()..color = AppTheme.indigo);
      canvas.drawCircle(points[i], 3, Paint()..color = Colors.white);

      // Value label
      final tp = TextPainter(
        text: TextSpan(text: '${data[i].toInt()}', style: TextStyle(color: AppTheme.indigo, fontSize: 9, fontWeight: FontWeight.w700)),
        textDirection: TextDirection.ltr,
      );
      tp.layout();
      tp.paint(canvas, Offset(points[i].dx - tp.width / 2, points[i].dy - 16));

      // Month label
      final mp = TextPainter(
        text: TextSpan(text: months[i], style: TextStyle(color: AppTheme.slate400, fontSize: 9, fontWeight: FontWeight.w700)),
        textDirection: TextDirection.ltr,
      );
      mp.layout();
      mp.paint(canvas, Offset(points[i].dx - mp.width / 2, chartH + 10));
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _DonutChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 15;
    const strokeWidth = 22.0;

    // Jepang 55%
    final japan = Paint()..color = AppTheme.teal..style = PaintingStyle.stroke..strokeWidth = strokeWidth..strokeCap = StrokeCap.butt;
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), -pi / 2, 2 * pi * 0.55, false, japan);

    // Korea 30%
    final korea = Paint()..color = AppTheme.indigo..style = PaintingStyle.stroke..strokeWidth = strokeWidth..strokeCap = StrokeCap.butt;
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), -pi / 2 + 2 * pi * 0.55, 2 * pi * 0.30, false, korea);

    // Jerman 15%
    final germany = Paint()..color = AppTheme.amber..style = PaintingStyle.stroke..strokeWidth = strokeWidth..strokeCap = StrokeCap.butt;
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), -pi / 2 + 2 * pi * 0.85, 2 * pi * 0.15, false, germany);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
