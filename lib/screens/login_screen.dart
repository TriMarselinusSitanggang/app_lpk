import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class LoginScreen extends StatefulWidget {
  final Function(String role, String? studentId) onLogin;

  const LoginScreen({super.key, required this.onLogin});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  String role = 'student';
  String username = '';
  String password = '';
  String? error;

  void _handleLogin() {
    if (username.isEmpty) {
      setState(() => error = 'Mohon isi username');
      return;
    }
    setState(() => error = null);

    if (role == 'student') {
      widget.onLogin('student', 'stud-001');
    } else {
      widget.onLogin('admin', null);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomLeft,
          end: Alignment.topRight,
          colors: [AppTheme.slate950, AppTheme.slate900, Color(0xFF134E4A)],
        ),
      ),
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppTheme.slate950,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppTheme.slate800.withValues(alpha: 0.8)),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.3), blurRadius: 20, offset: const Offset(0, 8))],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppTheme.tealLight.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'SISTEM PORTAL TERPADU LPK GLOBAL',
                    style: TextStyle(color: AppTheme.tealLight, fontSize: 8, fontWeight: FontWeight.w800, letterSpacing: 1.5),
                  ),
                ),
                const SizedBox(height: 12),
                const Text('Silakan Masuk', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Text('Pilih role Anda untuk mengeksplorasi modul.', style: TextStyle(color: AppTheme.slate400, fontSize: 11)),
                const SizedBox(height: 20),

                // Role Toggle
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: AppTheme.slate900,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => role = 'student'),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              color: role == 'student' ? AppTheme.teal : Colors.transparent,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Center(
                              child: Text(
                                'Siswa Portal',
                                style: TextStyle(
                                  color: role == 'student' ? Colors.white : AppTheme.slate400,
                                  fontSize: 11, fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => role = 'admin'),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              color: role == 'admin' ? AppTheme.indigo : Colors.transparent,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Center(
                              child: Text(
                                'Lembaga Admin',
                                style: TextStyle(
                                  color: role == 'admin' ? Colors.white : AppTheme.slate400,
                                  fontSize: 11, fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Error
                if (error != null)
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFF450A0A),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFF991B1B)),
                    ),
                    child: Text(error!, textAlign: TextAlign.center, style: const TextStyle(color: Color(0xFFFCA5A5), fontSize: 11)),
                  ),

                // Username
                TextField(
                  onChanged: (v) => username = v,
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                  decoration: InputDecoration(
                    hintText: role == 'student' ? 'budi (atau kosongkan)' : 'admin',
                    hintStyle: TextStyle(color: AppTheme.slate500, fontSize: 12),
                    labelText: 'Username',
                    labelStyle: TextStyle(color: AppTheme.slate400, fontSize: 11),
                    prefixIcon: const Icon(Icons.person, color: AppTheme.slate500, size: 18),
                    filled: true,
                    fillColor: AppTheme.slate900,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: AppTheme.slate800)),
                    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: AppTheme.slate800)),
                    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppTheme.teal, width: 2)),
                  ),
                ),
                const SizedBox(height: 14),

                // Password
                TextField(
                  onChanged: (v) => password = v,
                  obscureText: true,
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                  decoration: InputDecoration(
                    hintText: role == 'student' ? 'bebas sandi' : 'admin123',
                    hintStyle: TextStyle(color: AppTheme.slate500, fontSize: 12),
                    labelText: 'Password',
                    labelStyle: TextStyle(color: AppTheme.slate400, fontSize: 11),
                    prefixIcon: const Icon(Icons.lock, color: AppTheme.slate500, size: 18),
                    filled: true,
                    fillColor: AppTheme.slate900,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: AppTheme.slate800)),
                    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: AppTheme.slate800)),
                    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppTheme.teal, width: 2)),
                  ),
                ),
                const SizedBox(height: 20),

                // Login Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _handleLogin,
                    icon: const Icon(Icons.chevron_right, size: 18),
                    label: const Text('Masuk Sekarang'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: role == 'student' ? AppTheme.teal : AppTheme.indigo,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Demo Credentials
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppTheme.slate900.withValues(alpha: 0.6),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppTheme.slate800),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('AKSES DEMO:', style: TextStyle(color: AppTheme.slate300, fontSize: 9, fontWeight: FontWeight.w800, letterSpacing: 1)),
                      const SizedBox(height: 6),
                      RichText(
                        text: const TextSpan(
                          style: TextStyle(fontSize: 10, height: 1.6),
                          children: [
                            TextSpan(text: '🙋‍♂️ Siswa: username ', style: TextStyle(color: AppTheme.slate400)),
                            TextSpan(text: 'budi', style: TextStyle(color: AppTheme.tealLight, fontWeight: FontWeight.w700)),
                            TextSpan(text: ' (bebas sandi)\n', style: TextStyle(color: AppTheme.slate400)),
                            TextSpan(text: '🧑‍💼 Admin: username ', style: TextStyle(color: AppTheme.slate400)),
                            TextSpan(text: 'admin', style: TextStyle(color: AppTheme.indigoLight, fontWeight: FontWeight.w700)),
                            TextSpan(text: ' sandi ', style: TextStyle(color: AppTheme.slate400)),
                            TextSpan(text: 'admin123', style: TextStyle(color: AppTheme.indigoLight, fontWeight: FontWeight.w700)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
