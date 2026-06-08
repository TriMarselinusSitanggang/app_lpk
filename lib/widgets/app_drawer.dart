import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class AppDrawer extends StatelessWidget {
  final String activeRoute;
  final String portalRole; // 'public', 'student', 'admin'
  final String? studentName;
  final String? studentAvatar;
  final VoidCallback? onLogout;
  final Function(String) onNavigate;

  const AppDrawer({
    super.key,
    required this.activeRoute,
    required this.portalRole,
    this.studentName,
    this.studentAvatar,
    this.onLogout,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppTheme.slate900,
      child: SafeArea(
        child: Column(
          children: [
            // Logo Header
            Container(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppTheme.teal,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Center(
                      child: Text(
                        'L',
                        style: TextStyle(
                          color: AppTheme.slate950,
                          fontWeight: FontWeight.w900,
                          fontSize: 20,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'LPK GLOBAL',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 14,
                          letterSpacing: 1.5,
                        ),
                      ),
                      Text(
                        portalRole == 'student'
                            ? 'PORTAL SISWA'
                            : portalRole == 'admin'
                                ? 'ADMIN PANEL'
                                : 'SO PLACEMENT AGENCY',
                        style: TextStyle(
                          color: portalRole == 'admin'
                              ? AppTheme.indigoLight
                              : AppTheme.tealLight,
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Student/Admin profile info
            if (portalRole == 'student' && studentName != null) ...[
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppTheme.slate800,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppTheme.slate700.withValues(alpha: 0.5)),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 18,
                      backgroundImage: NetworkImage(studentAvatar ?? ''),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            studentName!,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const Text(
                            'Siswa Aktif',
                            style: TextStyle(
                              color: AppTheme.tealLight,
                              fontSize: 9,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
            ],

            if (portalRole == 'admin') ...[
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppTheme.slate800,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppTheme.slate700.withValues(alpha: 0.5)),
                ),
                child: const Row(
                  children: [
                    CircleAvatar(
                      radius: 18,
                      backgroundColor: AppTheme.indigo,
                      child: Text('A', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800)),
                    ),
                    SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Administrator', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700)),
                        Text('Panel Lembaga', style: TextStyle(color: AppTheme.indigoLight, fontSize: 9, fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
            ],

            Divider(color: AppTheme.slate800, thickness: 1, indent: 16, endIndent: 16),
            const SizedBox(height: 4),

            // Menu label
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  portalRole == 'public'
                      ? 'MENU UTAMA'
                      : portalRole == 'student'
                          ? 'WORKSPACE SISWA'
                          : 'PANEL ADMIN',
                  style: TextStyle(
                    color: AppTheme.slate500,
                    fontSize: 9,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 2,
                  ),
                ),
              ),
            ),

            // Navigation items based on portal role
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                children: _buildMenuItems(),
              ),
            ),

            // Bottom actions
            if (portalRole != 'public') ...[
              Divider(color: AppTheme.slate800, thickness: 1, indent: 16, endIndent: 16),
              _DrawerItem(
                icon: Icons.logout_rounded,
                label: 'Keluar Portal',
                isActive: false,
                iconColor: AppTheme.rose,
                onTap: () {
                  Navigator.pop(context);
                  if (onLogout != null) onLogout!();
                },
              ),
              const SizedBox(height: 12),
            ],

            // Footer
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                '© 2026 LPK Global Indonesia',
                style: TextStyle(color: AppTheme.slate600, fontSize: 9),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildMenuItems() {
    if (portalRole == 'public') {
      return [
        _DrawerItem(
          icon: Icons.home_rounded,
          label: 'Beranda',
          isActive: activeRoute == 'home',
          onTap: () => onNavigate('home'),
        ),
        _DrawerItem(
          icon: Icons.school_rounded,
          label: 'Modul Karir',
          isActive: activeRoute == 'catalog',
          onTap: () => onNavigate('catalog'),
        ),
        _DrawerItem(
          icon: Icons.app_registration_rounded,
          label: 'Registrasi Online',
          isActive: activeRoute == 'register',
          onTap: () => onNavigate('register'),
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: ElevatedButton.icon(
            onPressed: () => onNavigate('login'),
            icon: const Icon(Icons.login_rounded, size: 16),
            label: const Text('Masuk Portal'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.teal,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 44),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ),
      ];
    } else if (portalRole == 'student') {
      return [
        _DrawerItem(
          icon: Icons.dashboard_rounded,
          label: 'Ringkasan Dashboard',
          isActive: activeRoute == 'student_dashboard',
          onTap: () => onNavigate('student_dashboard'),
        ),
        _DrawerItem(
          icon: Icons.menu_book_rounded,
          label: 'Materi Belajar & Diklat',
          isActive: activeRoute == 'student_learning',
          onTap: () => onNavigate('student_learning'),
        ),
        _DrawerItem(
          icon: Icons.quiz_rounded,
          label: 'Ujian Uji Coba (Mock)',
          isActive: activeRoute == 'student_exam',
          onTap: () => onNavigate('student_exam'),
        ),
        _DrawerItem(
          icon: Icons.folder_shared_rounded,
          label: 'Verifikasi Berkas',
          isActive: activeRoute == 'student_documents',
          onTap: () => onNavigate('student_documents'),
        ),
      ];
    } else {
      return [
        _DrawerItem(
          icon: Icons.analytics_rounded,
          label: 'KPI & Grafik Intake',
          isActive: activeRoute == 'admin_overview',
          iconColor: AppTheme.indigo,
          onTap: () => onNavigate('admin_overview'),
        ),
        _DrawerItem(
          icon: Icons.people_rounded,
          label: 'Manajemen Data Siswa',
          isActive: activeRoute == 'admin_students',
          iconColor: AppTheme.indigo,
          onTap: () => onNavigate('admin_students'),
        ),
        _DrawerItem(
          icon: Icons.receipt_long_rounded,
          label: 'Keuangan & Penagihan',
          isActive: activeRoute == 'admin_billing',
          iconColor: AppTheme.indigo,
          onTap: () => onNavigate('admin_billing'),
        ),
      ];
    }
  }
}

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final Color? iconColor;
  final VoidCallback onTap;

  const _DrawerItem({
    required this.icon,
    required this.label,
    required this.isActive,
    this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final activeColor = iconColor ?? AppTheme.teal;
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: isActive ? activeColor.withValues(alpha: 0.15) : Colors.transparent,
      ),
      child: ListTile(
        dense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12),
        leading: Icon(
          icon,
          size: 20,
          color: isActive ? activeColor : AppTheme.slate400,
        ),
        title: Text(
          label,
          style: TextStyle(
            color: isActive ? Colors.white : AppTheme.slate400,
            fontSize: 12,
            fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        onTap: () {
          Navigator.pop(context);
          onTap();
        },
      ),
    );
  }
}
