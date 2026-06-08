import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/models.dart';

class StudentDocumentsScreen extends StatelessWidget {
  final Student student;
  final Function(Student) onUpdateStudent;

  const StudentDocumentsScreen({super.key, required this.student, required this.onUpdateStudent});

  void _simulateUpload(String docType) {
    final updated = student.copyWith(
      documents: student.documents.copyWith(
        passport: docType == 'passport' ? DocStatus.reviewing : null,
        diploma: docType == 'diploma' ? DocStatus.approved : null,
        nationalId: docType == 'nationalId' ? DocStatus.approved : null,
        medicalCert: docType == 'medicalCert' ? DocStatus.reviewing : null,
      ),
    );
    onUpdateStudent(updated);
  }

  @override
  Widget build(BuildContext context) {
    final docs = [
      {'key': 'passport', 'label': 'Paspor RI', 'status': student.documents.passport, 'icon': Icons.credit_card},
      {'key': 'diploma', 'label': 'Ijazah Terakhir', 'status': student.documents.diploma, 'icon': Icons.school},
      {'key': 'nationalId', 'label': 'E-KTP / KTP', 'status': student.documents.nationalId, 'icon': Icons.badge},
      {'key': 'medicalCert', 'label': 'Surat Kesehatan (MCU)', 'status': student.documents.medicalCert, 'icon': Icons.local_hospital},
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Verifikasi Berkas Diklat', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppTheme.slate900)),
          const SizedBox(height: 4),
          Text('Unggah dan verifikasi dokumen administrasi Anda.', style: TextStyle(fontSize: 12, color: AppTheme.slate500)),
          const SizedBox(height: 20),

          // Status Summary
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: student.documents.approvedCount == 4 ? const Color(0xFFF0FDF4) : AppTheme.slate50,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: student.documents.approvedCount == 4 ? const Color(0xFFBBF7D0) : AppTheme.slate200),
            ),
            child: Row(
              children: [
                Icon(
                  student.documents.approvedCount == 4 ? Icons.check_circle : Icons.info_outline,
                  color: student.documents.approvedCount == 4 ? AppTheme.emerald : AppTheme.amber,
                  size: 24,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Berkas Terverifikasi: ${student.documents.approvedCount}/4',
                        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppTheme.slate900),
                      ),
                      if (student.documents.reviewingCount > 0)
                        Text('${student.documents.reviewingCount} dokumen sedang ditinjau', style: TextStyle(fontSize: 11, color: AppTheme.slate500)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Document Cards
          ...docs.map((d) {
            final status = d['status'] as DocStatus;
            final key = d['key'] as String;

            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: status == DocStatus.approved ? const Color(0xFFBBF7D0) : status == DocStatus.reviewing ? const Color(0xFFFDE68A) : AppTheme.slate200),
              ),
              child: Row(
                children: [
                  Container(
                    width: 44, height: 44,
                    decoration: BoxDecoration(
                      color: status == DocStatus.approved
                          ? AppTheme.emerald.withValues(alpha: 0.1)
                          : status == DocStatus.reviewing
                              ? AppTheme.amber.withValues(alpha: 0.1)
                              : AppTheme.slate100,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      d['icon'] as IconData,
                      color: status == DocStatus.approved ? AppTheme.emerald : status == DocStatus.reviewing ? AppTheme.amber : AppTheme.slate400,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(d['label'] as String, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppTheme.slate900)),
                        const SizedBox(height: 2),
                        Row(
                          children: [
                            Container(
                              width: 6, height: 6,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: status == DocStatus.approved ? AppTheme.emerald : status == DocStatus.reviewing ? AppTheme.amber : AppTheme.rose,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(status.label, style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: status == DocStatus.approved ? AppTheme.emerald : status == DocStatus.reviewing ? AppTheme.amber : AppTheme.rose,
                            )),
                          ],
                        ),
                      ],
                    ),
                  ),
                  if (status == DocStatus.missing)
                    ElevatedButton(
                      onPressed: () => _simulateUpload(key),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.teal,
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: const Text('Unggah', style: TextStyle(fontSize: 11)),
                    )
                  else if (status == DocStatus.approved)
                    const Icon(Icons.check_circle, color: AppTheme.emerald, size: 22)
                  else
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(color: AppTheme.amber.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(6)),
                      child: const Text('Reviewing', style: TextStyle(fontSize: 9, fontWeight: FontWeight.w700, color: AppTheme.amber)),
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
