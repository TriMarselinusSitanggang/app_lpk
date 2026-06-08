import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';

class StudentExam extends StatefulWidget {
  const StudentExam({super.key});

  @override
  State<StudentExam> createState() => _StudentExamState();
}

class _StudentExamState extends State<StudentExam> {
  String examState = 'intro'; // intro, active, completed
  int currentQuestionIdx = 0;
  Map<String, int> selectedAnswers = {};
  Map<String, bool> flaggedQuestions = {};
  int timeLeft = 600;
  Timer? timer;

  void _startExam() {
    setState(() {
      examState = 'active';
      selectedAnswers = {};
      flaggedQuestions = {};
      currentQuestionIdx = 0;
      timeLeft = 600;
    });
    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (timeLeft > 0) {
        setState(() => timeLeft--);
      } else {
        _submitExam();
      }
    });
  }

  void _submitExam() {
    timer?.cancel();
    setState(() => examState = 'completed');
  }

  String _formatTime(int secs) {
    final m = secs ~/ 60;
    final s = secs % 60;
    return '$m:${s < 10 ? '0' : ''}$s';
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (examState == 'intro') return _buildIntro();
    if (examState == 'active') return _buildActiveExam();
    return _buildResults();
  }

  Widget _buildIntro() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Kualifikasi Ujian Simulasi', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppTheme.slate900)),
          const SizedBox(height: 4),
          Text('Uji pemahaman bahasa Anda.', style: TextStyle(fontSize: 12, color: AppTheme.slate500)),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(color: AppTheme.teal.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(6)),
            child: const Text('Materi: Kanji & Grammar N4', style: TextStyle(color: AppTheme.teal, fontSize: 10, fontWeight: FontWeight.w700)),
          ),
          const SizedBox(height: 12),
          const Text('Evaluasi Kanji Dasar Industri', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppTheme.slate950)),
          const SizedBox(height: 8),
          Text('Uji evaluasi kemampuan menulis Kanji dan tata bahasa Jepang terapan kerja.', style: TextStyle(fontSize: 13, color: AppTheme.slate600, height: 1.5)),
          const SizedBox(height: 20),

          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppTheme.slate200)),
            child: Column(
              children: [
                _InfoRow(label: 'JUMLAH SOAL', value: '${mockQuestions.length} Pertanyaan'),
                const SizedBox(height: 8),
                const _InfoRow(label: 'DURASI', value: '10 Menit (Simulasi)'),
                Divider(color: AppTheme.slate100, height: 20),
                const _InfoRow(label: 'PASSING GRADE', value: 'Skor minimal 60%'),
              ],
            ),
          ),
          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _startExam,
              style: ElevatedButton.styleFrom(backgroundColor: AppTheme.slate900, padding: const EdgeInsets.symmetric(vertical: 14)),
              child: const Text('Mulai Simulasi Ujian'),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () => setState(() => examState = 'completed'),
              child: const Text('Lihat Hasil Ujian Terakhir', style: TextStyle(fontSize: 12)),
            ),
          ),
          const SizedBox(height: 24),

          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppTheme.slate200)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Ketentuan Tata Tertib:', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppTheme.slate900)),
                const SizedBox(height: 8),
                ...['Dilarang membuka modul bimbingan di tab lain.', 'Jawaban tersimpan otomatis.', 'Waktu berjalan konstan.'].map(
                  (t) => Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(children: [
                      Text('●  ', style: TextStyle(color: AppTheme.slate400, fontSize: 10)),
                      Expanded(child: Text(t, style: TextStyle(fontSize: 12, color: AppTheme.slate600))),
                    ]),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActiveExam() {
    final activeQ = mockQuestions[currentQuestionIdx];
    final alphabets = ['A', 'B', 'C', 'D'];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Timer
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(color: AppTheme.slate900, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppTheme.slate800)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(children: [
                  Icon(Icons.timer, color: AppTheme.tealLight, size: 18),
                  const SizedBox(width: 8),
                  Text('WAKTU SISA:', style: TextStyle(color: AppTheme.slate400, fontSize: 9, fontWeight: FontWeight.w800, letterSpacing: 1)),
                ]),
                Text(_formatTime(timeLeft), style: const TextStyle(color: AppTheme.tealLight, fontSize: 18, fontWeight: FontWeight.w800)),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Question Map
          Text('NAVIGASI SOAL', style: TextStyle(color: AppTheme.slate500, fontSize: 9, fontWeight: FontWeight.w800, letterSpacing: 1)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8, runSpacing: 8,
            children: mockQuestions.asMap().entries.map((e) {
              final idx = e.key;
              final q = e.value;
              final isCurrent = currentQuestionIdx == idx;
              final isAnswered = selectedAnswers.containsKey(q.id);
              final isFlagged = flaggedQuestions[q.id] ?? false;

              return GestureDetector(
                onTap: () => setState(() => currentQuestionIdx = idx),
                child: Container(
                  width: 40, height: 40,
                  decoration: BoxDecoration(
                    color: isCurrent ? AppTheme.teal : isFlagged ? AppTheme.amber : isAnswered ? AppTheme.slate950 : AppTheme.slate50,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: isCurrent ? AppTheme.teal : AppTheme.slate200),
                  ),
                  child: Center(
                    child: Text('${idx + 1}', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: (isCurrent || isAnswered || isFlagged) ? Colors.white : AppTheme.slate500)),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),

          // Submit Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _submitExam,
              icon: const Icon(Icons.check_circle, size: 18),
              label: const Text('Selesaikan & Kumpulkan'),
              style: ElevatedButton.styleFrom(backgroundColor: AppTheme.rose, padding: const EdgeInsets.symmetric(vertical: 12)),
            ),
          ),
          const SizedBox(height: 20),

          // Question Card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppTheme.slate200)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('PERTANYAAN ${currentQuestionIdx + 1} DARI ${mockQuestions.length}', style: TextStyle(color: AppTheme.slate500, fontSize: 10, fontWeight: FontWeight.w700)),
                    GestureDetector(
                      onTap: () => setState(() => flaggedQuestions[activeQ.id] = !(flaggedQuestions[activeQ.id] ?? false)),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: (flaggedQuestions[activeQ.id] ?? false) ? const Color(0xFFFEF3C7) : AppTheme.slate50,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: (flaggedQuestions[activeQ.id] ?? false) ? AppTheme.amber : AppTheme.slate200),
                        ),
                        child: Text(
                          '🚩 ${(flaggedQuestions[activeQ.id] ?? false) ? "Ditandai" : "Tandai"}',
                          style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: (flaggedQuestions[activeQ.id] ?? false) ? const Color(0xFF92400E) : AppTheme.slate500),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(activeQ.text, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppTheme.slate950, height: 1.4)),
                const SizedBox(height: 20),

                ...activeQ.options.asMap().entries.map((e) {
                  final oIdx = e.key;
                  final option = e.value;
                  final isSelected = selectedAnswers[activeQ.id] == oIdx;

                  return GestureDetector(
                    onTap: () => setState(() => selectedAnswers[activeQ.id] = oIdx),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: isSelected ? AppTheme.slate950 : AppTheme.slate50,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: isSelected ? AppTheme.slate950 : AppTheme.slate200),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 26, height: 26,
                            decoration: BoxDecoration(
                              color: isSelected ? AppTheme.tealLight : Colors.white,
                              borderRadius: BorderRadius.circular(8),
                              border: isSelected ? null : Border.all(color: AppTheme.slate200),
                            ),
                            child: Center(child: Text(alphabets[oIdx], style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: isSelected ? AppTheme.slate950 : AppTheme.slate600))),
                          ),
                          const SizedBox(width: 12),
                          Expanded(child: Text(option, style: TextStyle(fontSize: 13, color: isSelected ? AppTheme.slate200 : AppTheme.slate700))),
                        ],
                      ),
                    ),
                  );
                }),

                const SizedBox(height: 16),
                Divider(color: AppTheme.slate100),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    OutlinedButton(
                      onPressed: currentQuestionIdx > 0 ? () => setState(() => currentQuestionIdx--) : null,
                      child: const Text('Sebelum', style: TextStyle(fontSize: 11)),
                    ),
                    ElevatedButton(
                      onPressed: currentQuestionIdx < mockQuestions.length - 1 ? () => setState(() => currentQuestionIdx++) : null,
                      style: ElevatedButton.styleFrom(backgroundColor: AppTheme.slate900),
                      child: const Text('Selanjutnya', style: TextStyle(fontSize: 11)),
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

  Widget _buildResults() {
    final skills = examResultMock.skills;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Result Banner
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: const Color(0xFFF0FDF4), borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFBBF7D0))),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: AppTheme.emerald.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(6)),
                  child: const Text('Hasil Akhir Kelulusan', style: TextStyle(color: Color(0xFF166534), fontSize: 9, fontWeight: FontWeight.w800, letterSpacing: 1)),
                ),
                const SizedBox(height: 8),
                const Text('Selamat! Anda LULUS ✓', textAlign: TextAlign.center, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppTheme.slate950)),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFBBF7D0))),
                  child: Column(
                    children: [
                      Text('SKOR SIMULASI', style: TextStyle(color: AppTheme.slate400, fontSize: 9, letterSpacing: 1)),
                      const SizedBox(height: 4),
                      RichText(text: const TextSpan(children: [
                        TextSpan(text: '155', style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800, color: AppTheme.teal)),
                        TextSpan(text: ' / 180', style: TextStyle(fontSize: 14, color: AppTheme.slate500)),
                      ])),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Radar Chart
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppTheme.slate200)),
            child: Column(
              children: [
                Text('RADAR KOMPETENSI', style: TextStyle(color: AppTheme.slate500, fontSize: 9, fontWeight: FontWeight.w800, letterSpacing: 1.5)),
                const SizedBox(height: 16),
                SizedBox(
                  height: 200, width: 200,
                  child: CustomPaint(painter: _RadarChartPainter(skills: skills)),
                ),
                const SizedBox(height: 16),
                // Legend
                Wrap(
                  spacing: 12, runSpacing: 8,
                  children: skills.entries.map((e) => Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(width: 8, height: 8, decoration: BoxDecoration(color: AppTheme.teal, borderRadius: BorderRadius.circular(2))),
                      const SizedBox(width: 4),
                      Text('${e.key}: ${e.value}%', style: TextStyle(fontSize: 10, color: AppTheme.slate600, fontWeight: FontWeight.w600)),
                    ],
                  )).toList(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Recommendations
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppTheme.slate200)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Rekomendasi Peningkatan', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppTheme.slate900)),
                const SizedBox(height: 12),
                ...examResultMock.recommendations.map((r) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.lightbulb_outline, color: AppTheme.teal, size: 16),
                      const SizedBox(width: 10),
                      Expanded(child: Text(r, style: TextStyle(fontSize: 12, color: AppTheme.slate600, height: 1.4))),
                    ],
                  ),
                )),
              ],
            ),
          ),
          const SizedBox(height: 16),

          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () => setState(() { examState = 'intro'; }),
              child: const Text('Kembali ke Ujian'),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(color: AppTheme.slate400, fontSize: 9, fontWeight: FontWeight.w700, letterSpacing: 1)),
        Text(value, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: AppTheme.slate900)),
      ],
    );
  }
}

class _RadarChartPainter extends CustomPainter {
  final Map<String, int> skills;

  _RadarChartPainter({required this.skills});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final maxRadius = size.width / 2 - 20;
    final n = skills.length;
    final values = skills.values.toList();
    final labels = skills.keys.toList();

    // Grid circles
    for (int i = 1; i <= 4; i++) {
      final r = maxRadius * i / 4;
      final gridPaint = Paint()..color = AppTheme.slate100..style = PaintingStyle.stroke..strokeWidth = 1;
      canvas.drawCircle(center, r, gridPaint);
    }

    // Axis lines
    for (int i = 0; i < n; i++) {
      final angle = (i * 2 * pi) / n - pi / 2;
      final x = center.dx + maxRadius * cos(angle);
      final y = center.dy + maxRadius * sin(angle);
      final linePaint = Paint()..color = AppTheme.slate200..strokeWidth = 1;
      canvas.drawLine(center, Offset(x, y), linePaint);
    }

    // Data polygon
    final path = Path();
    for (int i = 0; i < n; i++) {
      final angle = (i * 2 * pi) / n - pi / 2;
      final factor = values[i] / 100;
      final x = center.dx + maxRadius * factor * cos(angle);
      final y = center.dy + maxRadius * factor * sin(angle);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();

    // Fill
    final fillPaint = Paint()..color = AppTheme.teal.withValues(alpha: 0.15)..style = PaintingStyle.fill;
    canvas.drawPath(path, fillPaint);

    // Stroke
    final strokePaint = Paint()..color = AppTheme.teal..style = PaintingStyle.stroke..strokeWidth = 2;
    canvas.drawPath(path, strokePaint);

    // Points
    for (int i = 0; i < n; i++) {
      final angle = (i * 2 * pi) / n - pi / 2;
      final factor = values[i] / 100;
      final x = center.dx + maxRadius * factor * cos(angle);
      final y = center.dy + maxRadius * factor * sin(angle);
      final dotPaint = Paint()..color = AppTheme.teal..style = PaintingStyle.fill;
      canvas.drawCircle(Offset(x, y), 4, dotPaint);
    }

    // Labels
    for (int i = 0; i < n; i++) {
      final angle = (i * 2 * pi) / n - pi / 2;
      final x = center.dx + (maxRadius + 14) * cos(angle);
      final y = center.dy + (maxRadius + 14) * sin(angle);
      final tp = TextPainter(
        text: TextSpan(text: labels[i], style: TextStyle(color: AppTheme.slate400, fontSize: 9, fontWeight: FontWeight.w600)),
        textDirection: TextDirection.ltr,
      );
      tp.layout();
      tp.paint(canvas, Offset(x - tp.width / 2, y - tp.height / 2));
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
