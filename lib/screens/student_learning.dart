import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';
import '../models/models.dart';

class StudentLearning extends StatefulWidget {
  const StudentLearning({super.key});

  @override
  State<StudentLearning> createState() => _StudentLearningState();
}

class _StudentLearningState extends State<StudentLearning> {
  LearnModule? activeModule;
  Map<String, bool> readLessons = {'mod-1-lesson-0': true, 'mod-2-lesson-0': true};

  @override
  void initState() {
    super.initState();
    activeModule = studyModulesMock[0];
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Bimbingan Materi & Kurikulum', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppTheme.slate900)),
          const SizedBox(height: 4),
          Text('Materi pelatihan modular berbasis kompetensi.', style: TextStyle(fontSize: 12, color: AppTheme.slate500)),
          const SizedBox(height: 20),

          // Module List
          Text('DAFTAR MODUL DIKLAT (${studyModulesMock.length})', style: TextStyle(color: AppTheme.slate400, fontSize: 9, fontWeight: FontWeight.w800, letterSpacing: 1.5)),
          const SizedBox(height: 10),

          ...studyModulesMock.map((m) {
            final isActive = activeModule?.id == m.id;
            return GestureDetector(
              onTap: m.isLocked ? null : () => setState(() => activeModule = m),
              child: Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: m.isLocked ? AppTheme.slate100 : isActive ? AppTheme.slate900 : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: m.isLocked ? AppTheme.slate200 : isActive ? AppTheme.slate900 : AppTheme.slate200),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: isActive ? AppTheme.teal : AppTheme.slate100,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(m.category, style: TextStyle(fontSize: 9, fontWeight: FontWeight.w700, color: isActive ? AppTheme.slate950 : AppTheme.slate600)),
                        ),
                        Text(m.duration, style: TextStyle(fontSize: 9, color: AppTheme.slate400)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(m.title, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: isActive ? Colors.white : AppTheme.slate950)),
                    if (!m.isLocked) ...[
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Kemajuan', style: TextStyle(fontSize: 9, color: AppTheme.slate400)),
                          Text('${m.progress}% Selesai', style: TextStyle(fontSize: 9, fontWeight: FontWeight.w700, color: AppTheme.slate400)),
                        ],
                      ),
                      const SizedBox(height: 4),
                      LinearProgressIndicator(
                        value: m.progress / 100,
                        backgroundColor: isActive ? AppTheme.slate700 : AppTheme.slate200,
                        valueColor: AlwaysStoppedAnimation(isActive ? AppTheme.tealLight : AppTheme.teal),
                        minHeight: 4,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ],
                    if (m.isLocked)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Text('🔒 Terkunci (Selesaikan Modul 4 dulu)', style: TextStyle(fontSize: 9, color: AppTheme.slate400)),
                      ),
                  ],
                ),
              ),
            );
          }),

          const SizedBox(height: 20),

          // Module Detail Content
          if (activeModule != null)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppTheme.slate200)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(activeModule!.category, style: TextStyle(color: AppTheme.teal, fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 0.5)),
                  const SizedBox(height: 4),
                  Text(activeModule!.title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppTheme.slate900)),
                  Text('BERISI ${activeModule!.lessonsCount} TOPIK UTAMA', style: TextStyle(color: AppTheme.slate400, fontSize: 9, letterSpacing: 1)),
                  const SizedBox(height: 16),
                  Divider(color: AppTheme.slate100),
                  const SizedBox(height: 12),
                  Text('GARIS BESAR MATERI:', style: TextStyle(color: AppTheme.slate500, fontSize: 9, fontWeight: FontWeight.w800, letterSpacing: 1.5)),
                  const SizedBox(height: 12),

                  ...activeModule!.content.asMap().entries.map((e) {
                    final idx = e.key;
                    final lesson = e.value;
                    final lessonKey = '${activeModule!.id}-lesson-$idx';
                    final isRead = readLessons[lessonKey] ?? false;

                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), border: Border.all(color: AppTheme.slate200)),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Checkbox(
                            value: isRead,
                            onChanged: (v) => setState(() => readLessons[lessonKey] = v ?? false),
                            activeColor: AppTheme.teal,
                            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            visualDensity: VisualDensity.compact,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Topik ${idx + 1}: ${lesson.split(' (')[0]}',
                                  style: TextStyle(
                                    fontSize: 12, fontWeight: FontWeight.w600,
                                    color: isRead ? AppTheme.slate400 : AppTheme.slate800,
                                    decoration: isRead ? TextDecoration.lineThrough : null,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(lesson, style: TextStyle(fontSize: 11, color: AppTheme.slate500, height: 1.3)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }),

                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: const Color(0xFFF0FDF4), borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFBBF7D0))),
                    child: const Text(
                      '📚 Tips Sukses: Tandai daftar setelah menyelesaikan video / zoom bersama sensei asrama.',
                      style: TextStyle(fontSize: 11, color: Color(0xFF14532D), height: 1.4),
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
