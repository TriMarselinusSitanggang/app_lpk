import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';
import '../models/models.dart';

class AdminBilling extends StatefulWidget {
  final List<Student> students;

  const AdminBilling({super.key, required this.students});

  @override
  State<AdminBilling> createState() => _AdminBillingState();
}

class _AdminBillingState extends State<AdminBilling> {
  late List<Invoice> invoices;

  @override
  void initState() {
    super.initState();
    invoices = List.from(invoicesMock);
  }

  void _markAsPaid(int idx) {
    setState(() => invoices[idx].status = 'Paid');
  }

  double get totalRevenue {
    return widget.students.fold<double>(0, (acc, s) => acc + (s.paymentStatus == PaymentStatus.fullyPaid ? 25000000 : 0)) + 280000000;
  }

  double get totalOutstanding {
    return widget.students.fold<double>(0, (acc, s) => acc + s.balance);
  }

  int get paidInvoices => invoices.where((i) => i.status == 'Paid').length;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Keuangan & Penagihan', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppTheme.slate900)),
          const SizedBox(height: 4),
          Text('Kelola tagihan angsuran calon peserta.', style: TextStyle(fontSize: 11, color: AppTheme.slate500)),
          const SizedBox(height: 20),

          // Financial Summary Cards
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [AppTheme.slate900, Color(0xFF1A2E40)]),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('RINGKASAN KEUANGAN', style: TextStyle(color: AppTheme.slate400, fontSize: 9, fontWeight: FontWeight.w800, letterSpacing: 1.5)),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: _FinCard(
                        label: 'TOTAL REVENUE',
                        value: 'Rp ${(totalRevenue / 1000000).toStringAsFixed(0)} JT',
                        icon: Icons.trending_up,
                        color: AppTheme.emerald,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _FinCard(
                        label: 'OUTSTANDING',
                        value: 'Rp ${(totalOutstanding / 1000000).toStringAsFixed(0)} JT',
                        icon: Icons.schedule,
                        color: AppTheme.amber,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _FinCard(
                        label: 'INVOICE LUNAS',
                        value: '$paidInvoices / ${invoices.length}',
                        icon: Icons.check_circle,
                        color: AppTheme.tealLight,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _FinCard(
                        label: 'COLLECTION RATE',
                        value: '${(paidInvoices / invoices.length * 100).toStringAsFixed(0)}%',
                        icon: Icons.pie_chart,
                        color: AppTheme.indigoLight,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Invoice List
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Daftar Invoice', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppTheme.slate900)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: AppTheme.slate100, borderRadius: BorderRadius.circular(20)),
                child: Text('${invoices.length} total', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: AppTheme.slate600)),
              ),
            ],
          ),
          const SizedBox(height: 12),

          ...invoices.asMap().entries.map((e) {
            final idx = e.key;
            final inv = e.value;
            final isPaid = inv.status == 'Paid';

            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: isPaid ? const Color(0xFFBBF7D0) : AppTheme.slate200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(inv.id, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: AppTheme.slate400, letterSpacing: 0.5)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: isPaid ? const Color(0xFFD1FAE5) : const Color(0xFFFEF3C7),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          isPaid ? '✓ Lunas' : '⏳ Pending',
                          style: TextStyle(
                            fontSize: 9, fontWeight: FontWeight.w800,
                            color: isPaid ? const Color(0xFF065F46) : const Color(0xFF92400E),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(inv.studentName, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppTheme.slate900)),
                  const SizedBox(height: 2),
                  Text(inv.label, style: TextStyle(fontSize: 11, color: AppTheme.slate500)),
                  const SizedBox(height: 12),
                  Divider(color: AppTheme.slate100),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('NOMINAL', style: TextStyle(color: AppTheme.slate400, fontSize: 8, letterSpacing: 1)),
                          Text(inv.amount, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: AppTheme.slate900)),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text('JATUH TEMPO', style: TextStyle(color: AppTheme.slate400, fontSize: 8, letterSpacing: 1)),
                          Text(inv.dueDate, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppTheme.slate700)),
                        ],
                      ),
                    ],
                  ),
                  if (!isPaid) ...[
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () => _markAsPaid(idx),
                            icon: const Icon(Icons.check, size: 16),
                            label: const Text('Tandai Lunas'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.emerald,
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.send, size: 14),
                            label: const Text('Kirim Reminder'),
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _FinCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _FinCard({required this.label, required this.value, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.slate800.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.slate700.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 16),
              const SizedBox(width: 6),
              Text(label, style: TextStyle(color: AppTheme.slate400, fontSize: 8, fontWeight: FontWeight.w800, letterSpacing: 0.8)),
            ],
          ),
          const SizedBox(height: 8),
          Text(value, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: color)),
        ],
      ),
    );
  }
}
