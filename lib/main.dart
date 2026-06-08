import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'theme/app_theme.dart';
import 'data/mock_data.dart';
import 'models/models.dart';
import 'widgets/app_drawer.dart';
import 'screens/home_screen.dart';
import 'screens/catalog_screen.dart';
import 'screens/program_detail_screen.dart';
import 'screens/register_screen.dart';
import 'screens/login_screen.dart';
import 'screens/student_dashboard.dart';
import 'screens/student_learning.dart';
import 'screens/student_exam.dart';
import 'screens/student_documents.dart';
import 'screens/admin_overview.dart';
import 'screens/admin_students.dart';
import 'screens/admin_billing.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const LPKGlobalApp());
}

class LPKGlobalApp extends StatelessWidget {
  const LPKGlobalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LPK Global',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      home: const AppShell(),
    );
  }
}

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  // Navigation State
  String portalRole = 'public'; // public, student, admin
  String activeRoute = 'home';
  String? selectedProgramId;
  String? preselectedProgramIdForRegister;

  // Data State
  late List<Student> students;
  Student? loggedInStudent;

  @override
  void initState() {
    super.initState();
    students = List.from(studentsMock);
  }

  void _navigate(String route) {
    setState(() {
      activeRoute = route;
      selectedProgramId = null;
    });
  }

  void _selectProgram(String programId) {
    setState(() {
      activeRoute = 'program_detail';
      selectedProgramId = programId;
    });
  }

  void _applyToProgram(String programId) {
    setState(() {
      activeRoute = 'register';
      preselectedProgramIdForRegister = programId;
    });
  }

  void _handleLogin(String role, String? studentId) {
    setState(() {
      portalRole = role;
      if (role == 'student') {
        loggedInStudent = students.firstWhere(
          (s) => s.id == (studentId ?? 'stud-001'),
          orElse: () => students[0],
        );
        activeRoute = 'student_dashboard';
      } else if (role == 'admin') {
        activeRoute = 'admin_overview';
      }
    });
  }

  void _handleLogout() {
    setState(() {
      portalRole = 'public';
      activeRoute = 'home';
      loggedInStudent = null;
    });
  }

  void _handleRegisterSuccess(Student newStudent) {
    setState(() {
      students.add(newStudent);
      loggedInStudent = newStudent;
      portalRole = 'student';
      activeRoute = 'student_dashboard';
    });
  }

  void _updateStudent(Student updated) {
    setState(() {
      final idx = students.indexWhere((s) => s.id == updated.id);
      if (idx >= 0) {
        students[idx] = updated;
        if (loggedInStudent?.id == updated.id) {
          loggedInStudent = updated;
        }
      }
    });
  }

  String get _appBarTitle {
    switch (activeRoute) {
      case 'home': return 'LPK GLOBAL';
      case 'catalog': return 'MODUL KARIR';
      case 'program_detail': return 'DETAIL PROGRAM';
      case 'register': return 'REGISTRASI';
      case 'login': return 'PORTAL LOGIN';
      case 'student_dashboard': return 'DASHBOARD SISWA';
      case 'student_learning': return 'MATERI BELAJAR';
      case 'student_exam': return 'UJIAN SIMULASI';
      case 'student_documents': return 'VERIFIKASI BERKAS';
      case 'admin_overview': return 'PANEL ADMIN';
      case 'admin_students': return 'DATA SISWA';
      case 'admin_billing': return 'KEUANGAN';
      default: return 'LPK GLOBAL';
    }
  }

  Color get _appBarColor {
    if (portalRole == 'admin') return const Color(0xFF1E1B4B);
    return AppTheme.slate900;
  }

  Widget _buildBody() {
    switch (activeRoute) {
      case 'home':
        return HomeScreen(
          onNavigate: _navigate,
          onSelectProgram: _selectProgram,
        );
      case 'catalog':
        return CatalogScreen(
          onSelectProgram: _selectProgram,
          onApply: _applyToProgram,
        );
      case 'program_detail':
        return ProgramDetailScreen(
          programId: selectedProgramId!,
          onBack: () => _navigate('catalog'),
          onApply: _applyToProgram,
        );
      case 'register':
        return RegisterScreen(
          onRegisterSuccess: _handleRegisterSuccess,
          preselectedProgramId: preselectedProgramIdForRegister,
        );
      case 'login':
        return LoginScreen(onLogin: _handleLogin);
      case 'student_dashboard':
        return StudentDashboard(
          student: loggedInStudent!,
          onNavigate: _navigate,
        );
      case 'student_learning':
        return const StudentLearning();
      case 'student_exam':
        return const StudentExam();
      case 'student_documents':
        return StudentDocumentsScreen(
          student: loggedInStudent!,
          onUpdateStudent: _updateStudent,
        );
      case 'admin_overview':
        return AdminOverview(students: students);
      case 'admin_students':
        return AdminStudents(
          students: students,
          onUpdateStudent: _updateStudent,
        );
      case 'admin_billing':
        return AdminBilling(students: students);
      default:
        return HomeScreen(onNavigate: _navigate, onSelectProgram: _selectProgram);
    }
  }

  @override
  Widget build(BuildContext context) {
    // Login screen has its own full-page layout
    if (activeRoute == 'login') {
      return Scaffold(
        appBar: AppBar(
          backgroundColor: AppTheme.slate950,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => _navigate('home'),
          ),
          title: const Text('PORTAL LOGIN'),
        ),
        body: LoginScreen(onLogin: _handleLogin),
      );
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: _appBarColor,
        title: Text(_appBarTitle),
        leading: Builder(
          builder: (ctx) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => Scaffold.of(ctx).openDrawer(),
          ),
        ),
        actions: [
          if (activeRoute == 'program_detail')
            IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => _navigate('catalog'),
              tooltip: 'Kembali',
            ),
          if (portalRole == 'student')
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: CircleAvatar(
                radius: 16,
                backgroundImage: loggedInStudent != null ? NetworkImage(loggedInStudent!.avatar) : null,
                backgroundColor: AppTheme.teal,
              ),
            ),
          if (portalRole == 'admin')
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: CircleAvatar(
                radius: 16,
                backgroundColor: AppTheme.indigo,
                child: const Text('A', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w800)),
              ),
            ),
        ],
      ),
      drawer: AppDrawer(
        activeRoute: activeRoute,
        portalRole: portalRole,
        studentName: loggedInStudent?.name,
        studentAvatar: loggedInStudent?.avatar,
        onLogout: _handleLogout,
        onNavigate: _navigate,
      ),
      body: _buildBody(),
    );
  }
}
