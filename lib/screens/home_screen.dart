import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';
import '../models/models.dart';

class HomeScreen extends StatelessWidget {
  final Function(String) onNavigate;
  final Function(String) onSelectProgram;

  const HomeScreen({
    super.key,
    required this.onNavigate,
    required this.onSelectProgram,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildHeroSection(context),
          _buildAdvantagesSection(context),
          _buildPopularProgramsSection(context),
          _buildTestimonialsSection(context),
          _buildFooter(context),
        ],
      ),
    );
  }

  Widget _buildHeroSection(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [Color(0xFF134E4A), AppTheme.slate900, AppTheme.slate950],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 32, 20, 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppTheme.teal.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppTheme.teal.withValues(alpha: 0.2)),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.auto_awesome, size: 14, color: AppTheme.tealLight),
                  SizedBox(width: 6),
                  Text(
                    'VOCATIONAL CAREER ACCELERATOR',
                    style: TextStyle(
                      color: AppTheme.tealLight,
                      fontSize: 9,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.5,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Title
            RichText(
              text: const TextSpan(
                children: [
                  TextSpan(
                    text: 'Wujudkan Karir\n',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w300,
                      color: Colors.white,
                      height: 1.2,
                    ),
                  ),
                  TextSpan(
                    text: 'Internasional Anda',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      foreground: null,
                      color: AppTheme.tealLight,
                      height: 1.2,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Description
            const Text(
              'Program pelatihan bahasa intensif, sertifikasi kompetensi industri, dan penyaluran kerja resmi luar negeri (Jepang, Korea Selatan, Jerman).',
              style: TextStyle(
                color: AppTheme.slate300,
                fontSize: 14,
                fontWeight: FontWeight.w300,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 24),

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => onNavigate('catalog'),
                    icon: const Icon(Icons.arrow_forward, size: 16),
                    label: const Text('Mulai Sekarang'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.teal,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppTheme.slate300,
                    side: BorderSide(color: AppTheme.slate700),
                    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text('Lihat Video', style: TextStyle(fontSize: 13)),
                ),
              ],
            ),
            const SizedBox(height: 28),

            // Stats Row
            Container(
              padding: const EdgeInsets.only(top: 20),
              decoration: BoxDecoration(
                border: Border(top: BorderSide(color: AppTheme.slate800.withValues(alpha: 0.8))),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _StatItem(value: '1200+', label: 'Alumni Deployed', color: Colors.white),
                  _StatItem(value: '98%', label: 'Lulus Ujian', color: AppTheme.tealLight),
                  _StatItem(value: '100%', label: 'Visa Legal', color: AppTheme.indigoLight),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Event Card
            Container(
              decoration: BoxDecoration(
                color: AppTheme.slate950,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppTheme.slate800),
              ),
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                    child: Image.network(
                      'https://images.unsplash.com/photo-1541339907198-e08756dedf3f?auto=format&fit=crop&q=80&w=600',
                      height: 160,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (ctx, err, st) => Container(
                        height: 160,
                        color: AppTheme.slate800,
                        child: const Center(child: Icon(Icons.image, color: AppTheme.slate600, size: 40)),
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.slate900,
                      border: Border(top: BorderSide(color: AppTheme.slate800)),
                      borderRadius: const BorderRadius.vertical(bottom: Radius.circular(15)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Live Event Update', style: TextStyle(color: AppTheme.slate400, fontSize: 10)),
                            Container(
                              width: 8, height: 8,
                              decoration: BoxDecoration(color: AppTheme.teal, shape: BoxShape.circle),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'Pelepasan Angkatan XXIV - Tokyo Japan',
                          style: TextStyle(color: AppTheme.tealLight, fontSize: 13, fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Sebanyak 42 kandidat teknik manufaktur berhasil lolos Certificate of Eligibility (CoE).',
                          style: TextStyle(color: AppTheme.slate400, fontSize: 11, height: 1.4),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAdvantagesSection(BuildContext context) {
    final advantages = [
      {'icon': Icons.menu_book, 'title': 'Kurikulum Otentik', 'desc': 'Materi ajar diadaptasi langsung dari standardisasi industri Jepang, Korea, & Jerman.', 'color': AppTheme.teal},
      {'icon': Icons.emoji_events, 'title': 'Sertifikasi Internasional', 'desc': 'Bimbingan intensif ujian terpadu (JLPT N4, JFT-Basic, EPS-TOPIK, Goethe B1).', 'color': AppTheme.indigo},
      {'icon': Icons.work, 'title': 'Dana Talangan Diklat', 'desc': 'Kemudahan opsi pembayaran bertahap maupun subsidi potong gaji pasca-penempatan.', 'color': AppTheme.teal},
      {'icon': Icons.verified_user, 'title': 'Penempatan Legal 100%', 'desc': 'Bekerjasama langsung dengan SO berlisensi resmi BP2MI RI.', 'color': AppTheme.indigo},
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 32),
      color: AppTheme.slate50,
      child: Column(
        children: [
          Text('MENGAPA LPK GLOBAL?', style: TextStyle(color: AppTheme.teal, fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 2)),
          const SizedBox(height: 8),
          const Text('Kelebihan Pelatihan Kami', textAlign: TextAlign.center, style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: AppTheme.slate950)),
          const SizedBox(height: 8),
          Text(
            'Kami mendampingi Anda melewati kurikulum industri khusus sampai resmi menandatangani kontrak penempatan.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppTheme.slate600, fontSize: 13, height: 1.5),
          ),
          const SizedBox(height: 24),
          ...advantages.map((a) => Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppTheme.slate200),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 44, height: 44,
                  decoration: BoxDecoration(
                    color: (a['color'] as Color).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(a['icon'] as IconData, color: a['color'] as Color, size: 22),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(a['title'] as String, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppTheme.slate900)),
                      const SizedBox(height: 4),
                      Text(a['desc'] as String, style: TextStyle(fontSize: 12, color: AppTheme.slate600, height: 1.4)),
                    ],
                  ),
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }

  Widget _buildPopularProgramsSection(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 32),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('TERSALURKAN CEPAT', style: TextStyle(color: AppTheme.teal, fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 2)),
                const SizedBox(height: 6),
                const Text('Program Pilihan Terpopuler', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppTheme.slate950)),
                const SizedBox(height: 6),
                Text('Paling banyak diminati oleh perusahaan mitra luar negeri.', style: TextStyle(color: AppTheme.slate600, fontSize: 13)),
                const SizedBox(height: 4),
                TextButton.icon(
                  onPressed: () => onNavigate('catalog'),
                  icon: const Text('Lihat Semua Program', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                  label: const Icon(Icons.chevron_right, size: 16),
                  style: TextButton.styleFrom(foregroundColor: AppTheme.teal, padding: EdgeInsets.zero),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 320,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: 3,
              itemBuilder: (ctx, index) {
                final p = programsMock[index];
                return _ProgramCard(
                  program: p,
                  onTap: () => onSelectProgram(p.id),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTestimonialsSection(BuildContext context) {
    final testimonials = [
      {
        'text': '"Masuk LPK Global adalah pilihan terbaik. Sekarang sudah 2 tahun kerja di Sektor Otomotif Prefektur Shiga."',
        'name': 'Heri Prasetyo',
        'role': 'Precision Die Casting | Toyota Tsusho Corp',
        'avatar': 'https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?auto=format&fit=crop&q=80&w=100',
      },
      {
        'text': '"Dampingan LPK Global dari pengurusan ijazah, STR perawat, hingga matching interview di Osaka sangat terarah."',
        'name': 'Sarah Kurnia, S.Kep',
        'role': 'Kaigo Professional | Medical Group Osaka',
        'avatar': 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&q=80&w=100',
      },
      {
        'text': '"Berkat kesabaran staf pengajar, saya bisa menembus posisi Hotel Management di Berlin. Kuliah gratis!"',
        'name': 'Rizky Darmawan',
        'role': 'Ausbildung | Steigenberger Hotel Berlin',
        'avatar': 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&q=80&w=100',
      },
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 32),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppTheme.slate900, AppTheme.slate950],
        ),
      ),
      child: Column(
        children: [
          Text('BUKTI SUKSES ALUMNI', style: TextStyle(color: AppTheme.tealLight, fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 2)),
          const SizedBox(height: 8),
          const Text('Mereka Yang Telah Terbang', textAlign: TextAlign.center, style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: Colors.white)),
          const SizedBox(height: 24),
          ...testimonials.map((t) => Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppTheme.slate800.withValues(alpha: 0.8),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppTheme.slate800),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(t['text']!, style: const TextStyle(color: AppTheme.slate300, fontSize: 13, fontStyle: FontStyle.italic, height: 1.5)),
                const SizedBox(height: 16),
                Row(
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundImage: NetworkImage(t['avatar']!),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(t['name']!, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w700)),
                          Text(t['role']!, style: TextStyle(color: AppTheme.slate400, fontSize: 10)),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      color: AppTheme.slate950,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32, height: 32,
                decoration: BoxDecoration(color: AppTheme.teal, borderRadius: BorderRadius.circular(8)),
                child: const Center(child: Text('L', style: TextStyle(color: AppTheme.slate950, fontWeight: FontWeight.w900, fontSize: 16))),
              ),
              const SizedBox(width: 10),
              const Text('LPK GLOBAL', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 14, letterSpacing: 1.5)),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'Lembaga Pelatihan Kerja Swasta dan Sending SO Penyalur Resmi Calon Tenaga Kerja Profesional Indonesia ke Luar Negeri.',
            style: TextStyle(color: AppTheme.slate500, fontSize: 11, height: 1.4),
          ),
          const SizedBox(height: 16),
          Text(
            'Izin Kemenaker LPK-SO RI No: Kep.112/LATTAS/X/2024',
            style: TextStyle(color: AppTheme.slate500, fontSize: 10),
          ),
          const SizedBox(height: 12),
          Divider(color: AppTheme.slate800),
          const SizedBox(height: 8),
          Text(
            '© 2026 LPK Global Indonesia. Seluruh Hak Cipta Dilindungi.',
            style: TextStyle(color: AppTheme.slate600, fontSize: 10),
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;
  final Color color;

  const _StatItem({required this.value, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: color)),
        const SizedBox(height: 2),
        Text(label, style: TextStyle(fontSize: 9, color: AppTheme.slate400, letterSpacing: 0.5)),
      ],
    );
  }
}

class _ProgramCard extends StatelessWidget {
  final Program program;
  final VoidCallback onTap;

  const _ProgramCard({required this.program, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 260,
        margin: const EdgeInsets.only(right: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.slate200),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 2))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                  child: Image.network(
                    program.image,
                    height: 130,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (ctx, err, st) => Container(
                      height: 130, color: AppTheme.slate200,
                      child: const Center(child: Icon(Icons.image, color: AppTheme.slate400)),
                    ),
                  ),
                ),
                Positioned(
                  top: 10, left: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(color: AppTheme.slate900.withValues(alpha: 0.9), borderRadius: BorderRadius.circular(20)),
                    child: Text(program.country, style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w600, letterSpacing: 0.5)),
                  ),
                ),
              ],
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(program.category, style: TextStyle(color: AppTheme.teal, fontSize: 9, fontWeight: FontWeight.w700, letterSpacing: 0.5)),
                    const SizedBox(height: 4),
                    Text(program.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppTheme.slate900)),
                    const SizedBox(height: 4),
                    Text(program.description, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 11, color: AppTheme.slate600, height: 1.4)),
                    const Spacer(),
                    Divider(color: AppTheme.slate100),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('EST. GAJI', style: TextStyle(color: AppTheme.slate400, fontSize: 8, letterSpacing: 1)),
                            Text(program.salary.split('/')[0], style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: AppTheme.slate900)),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(color: AppTheme.slate50, borderRadius: BorderRadius.circular(8)),
                          child: const Text('Detail', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppTheme.slate700)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
