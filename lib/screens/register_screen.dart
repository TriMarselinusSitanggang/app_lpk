import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';
import '../models/models.dart';

class RegisterScreen extends StatefulWidget {
  final Function(Student) onRegisterSuccess;
  final String? preselectedProgramId;

  const RegisterScreen({super.key, required this.onRegisterSuccess, this.preselectedProgramId});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  int currentStep = 0;

  // Form fields
  String firstName = '', lastName = '', dob = '', gender = 'Laki-laki', nationality = 'Indonesia';
  String email = '', phone = '', address = '', emergencyContact = '';
  String education = 'SMK', major = '', experience = '', languageProf = 'None';
  String username = '', password = '';
  bool acceptTerms = false;
  late String selectedProgramId;
  String? errorMsg;

  @override
  void initState() {
    super.initState();
    selectedProgramId = widget.preselectedProgramId ?? programsMock[0].id;
  }

  void _nextStep() {
    if (currentStep == 0) {
      if (firstName.isEmpty || lastName.isEmpty || dob.isEmpty) {
        setState(() => errorMsg = 'Mohon lengkapi Nama Depan, Nama Belakang, dan Tanggal Lahir.');
        return;
      }
    } else if (currentStep == 1) {
      if (email.isEmpty || phone.isEmpty || address.isEmpty) {
        setState(() => errorMsg = 'Mohon lengkapi Email, Nomor Telepon, dan Alamat.');
        return;
      }
    } else if (currentStep == 2) {
      if (major.isEmpty) {
        setState(() => errorMsg = 'Mohon isi Jurusan / Program Studi.');
        return;
      }
    }
    setState(() { errorMsg = null; currentStep++; });
  }

  void _submit() {
    if (username.isEmpty || password.isEmpty) {
      setState(() => errorMsg = 'Mohon lengkapi Username dan Password.');
      return;
    }
    if (!acceptTerms) {
      setState(() => errorMsg = 'Anda harus menyetujui Syarat dan Ketentuan.');
      return;
    }

    final newStudent = Student(
      id: 'stud-${DateTime.now().millisecondsSinceEpoch % 1000}',
      name: '$firstName $lastName',
      email: email,
      avatar: gender == 'Laki-laki'
          ? 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?auto=format&fit=crop&q=80&w=200'
          : 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&q=80&w=200',
      programId: selectedProgramId,
      progress: 0,
      languageLevel: languageProf == 'None' ? 'Pre-A1 / N5 Beginner' : '$languageProf Prep',
      status: StudentStatus.inTraining,
      joinedDate: DateTime.now().toIso8601String().split('T')[0],
      balance: 20000000,
      paymentStatus: PaymentStatus.unpaid,
      documents: StudentDocuments(
        passport: DocStatus.missing,
        diploma: DocStatus.reviewing,
        nationalId: DocStatus.reviewing,
        medicalCert: DocStatus.missing,
      ),
    );

    widget.onRegisterSuccess(newStudent);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text('FORM PENDAFTARAN', style: TextStyle(color: AppTheme.teal, fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 2)),
          const SizedBox(height: 6),
          const Text('Kandidat Karir Internasional', textAlign: TextAlign.center, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppTheme.slate950)),
          const SizedBox(height: 20),

          // Step Indicator
          _StepIndicator(currentStep: currentStep),
          const SizedBox(height: 16),

          // Error
          if (errorMsg != null)
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: const Color(0xFFFEF2F2), borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFFECACA))),
              child: Text(errorMsg!, style: const TextStyle(color: Color(0xFFDC2626), fontSize: 12)),
            ),

          // Form Content
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppTheme.slate200)),
            child: _buildStepContent(),
          ),
          const SizedBox(height: 16),

          // Navigation Buttons
          Row(
            children: [
              if (currentStep > 0)
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => setState(() { currentStep--; errorMsg = null; }),
                    child: const Text('Sebelumnya'),
                  ),
                ),
              if (currentStep > 0) const SizedBox(width: 12),
              Expanded(
                child: currentStep < 3
                    ? ElevatedButton(
                        onPressed: _nextStep,
                        style: ElevatedButton.styleFrom(backgroundColor: AppTheme.slate900),
                        child: Text('Lanjutkan ke Langkah ${currentStep + 2}'),
                      )
                    : ElevatedButton(
                        onPressed: _submit,
                        style: ElevatedButton.styleFrom(backgroundColor: AppTheme.emerald),
                        child: const Text('Kirim & Masuk Portal'),
                      ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStepContent() {
    switch (currentStep) {
      case 0:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Langkah 1: Biodata Personal', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
            const SizedBox(height: 16),
            _buildField('Nama Depan *', (v) => firstName = v, firstName),
            _buildField('Nama Belakang *', (v) => lastName = v, lastName),
            _buildDateField(),
            _buildDropdown('Jenis Kelamin', ['Laki-laki', 'Perempuan'], gender, (v) => setState(() => gender = v!)),
            _buildDropdown('Pilihan Jalur Karir', programsMock.map((p) => '${p.title} (${p.country})').toList(),
              '${programsMock.firstWhere((p) => p.id == selectedProgramId).title} (${programsMock.firstWhere((p) => p.id == selectedProgramId).country})',
              (v) {
                final idx = programsMock.indexWhere((p) => '${p.title} (${p.country})' == v);
                if (idx >= 0) setState(() => selectedProgramId = programsMock[idx].id);
              }),
          ],
        );
      case 1:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Langkah 2: Informasi Kontak', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
            const SizedBox(height: 16),
            _buildField('Email *', (v) => email = v, email, keyboard: TextInputType.emailAddress),
            _buildField('Nomor HP / WhatsApp *', (v) => phone = v, phone, keyboard: TextInputType.phone),
            _buildField('Kontak Darurat', (v) => emergencyContact = v, emergencyContact),
            _buildField('Alamat Lengkap *', (v) => address = v, address, maxLines: 3),
          ],
        );
      case 2:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Langkah 3: Edukasi & Pengalaman', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
            const SizedBox(height: 16),
            _buildDropdown('Pendidikan Terakhir', ['SMP', 'SMA', 'SMK', 'D3', 'S1'], education, (v) => setState(() => education = v!)),
            _buildField('Jurusan / Program Studi *', (v) => major = v, major),
            const SizedBox(height: 8),
            const Text('Kemampuan Bahasa Asing', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppTheme.slate500)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8, runSpacing: 8,
              children: ['None', 'N5 / Basic', 'N4 / JFT-Basic', 'Goethe A1/A2'].map((l) {
                final isSelected = languageProf == l;
                return ChoiceChip(
                  label: Text(l, style: TextStyle(fontSize: 10, color: isSelected ? Colors.white : AppTheme.slate700)),
                  selected: isSelected,
                  onSelected: (_) => setState(() => languageProf = l),
                  selectedColor: AppTheme.slate900,
                  backgroundColor: AppTheme.slate50,
                  side: BorderSide(color: isSelected ? AppTheme.slate900 : AppTheme.slate200),
                );
              }).toList(),
            ),
            const SizedBox(height: 12),
            _buildField('Pengalaman Kerja (Opsional)', (v) => experience = v, experience, maxLines: 2),
          ],
        );
      case 3:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Langkah 4: Kredensial Akun', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppTheme.slate50, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppTheme.slate200)),
              child: Column(
                children: [
                  _buildField('Username *', (v) => username = v, username),
                  _buildField('Password *', (v) => password = v, password, obscure: true),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Checkbox(
                  value: acceptTerms,
                  onChanged: (v) => setState(() => acceptTerms = v ?? false),
                  activeColor: AppTheme.teal,
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => acceptTerms = !acceptTerms),
                    child: Text(
                      'Saya menyatakan bahwa seluruh data di atas benar dan sah. Saya menyetujui MoU LPK Global.',
                      style: TextStyle(fontSize: 11, color: AppTheme.slate600, height: 1.4),
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      default:
        return const SizedBox();
    }
  }

  Widget _buildField(String label, Function(String) onChanged, String initialValue, {TextInputType? keyboard, int maxLines = 1, bool obscure = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: TextEditingController(text: initialValue),
        onChanged: onChanged,
        keyboardType: keyboard,
        maxLines: maxLines,
        obscureText: obscure,
        style: const TextStyle(fontSize: 13),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppTheme.slate500),
        ),
      ),
    );
  }

  Widget _buildDateField() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: GestureDetector(
        onTap: () async {
          final date = await showDatePicker(
            context: context,
            initialDate: DateTime(2000, 1, 1),
            firstDate: DateTime(1980),
            lastDate: DateTime(2010),
          );
          if (date != null) setState(() => dob = '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}');
        },
        child: InputDecorator(
          decoration: InputDecoration(
            labelText: 'Tanggal Lahir *',
            labelStyle: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppTheme.slate500),
            suffixIcon: const Icon(Icons.calendar_today, size: 18),
          ),
          child: Text(dob.isEmpty ? 'Pilih tanggal' : dob, style: TextStyle(fontSize: 13, color: dob.isEmpty ? AppTheme.slate400 : AppTheme.slate900)),
        ),
      ),
    );
  }

  Widget _buildDropdown(String label, List<String> items, String value, Function(String?) onChanged) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: DropdownButtonFormField<String>(
        initialValue: items.contains(value) ? value : items.first,
        items: items.map((i) => DropdownMenuItem(value: i, child: Text(i, style: const TextStyle(fontSize: 13)))).toList(),
        onChanged: onChanged,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppTheme.slate500),
        ),
      ),
    );
  }
}

class _StepIndicator extends StatelessWidget {
  final int currentStep;

  const _StepIndicator({required this.currentStep});

  @override
  Widget build(BuildContext context) {
    final steps = ['Biodata', 'Kontak', 'Edukasi', 'Akun'];
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppTheme.slate200)),
      child: Row(
        children: steps.asMap().entries.map((e) {
          final idx = e.key;
          final label = e.value;
          final isCompleted = idx < currentStep;
          final isActive = idx == currentStep;

          return Expanded(
            child: Column(
              children: [
                Row(
                  children: [
                    if (idx > 0) Expanded(child: Container(height: 2, color: isCompleted ? AppTheme.teal : AppTheme.slate200)),
                    Container(
                      width: 32, height: 32,
                      decoration: BoxDecoration(
                        color: isActive ? AppTheme.teal : isCompleted ? AppTheme.emerald : AppTheme.slate200,
                        shape: BoxShape.circle,
                        boxShadow: isActive ? [BoxShadow(color: AppTheme.teal.withValues(alpha: 0.3), blurRadius: 8)] : null,
                      ),
                      child: Center(
                        child: isCompleted
                            ? const Icon(Icons.check, size: 16, color: Colors.white)
                            : Text('${idx + 1}', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: isActive ? Colors.white : AppTheme.slate500)),
                      ),
                    ),
                    if (idx < steps.length - 1) Expanded(child: Container(height: 2, color: isCompleted ? AppTheme.teal : AppTheme.slate200)),
                  ],
                ),
                const SizedBox(height: 6),
                Text(label, style: TextStyle(fontSize: 9, fontWeight: FontWeight.w700, color: isActive ? AppTheme.teal : AppTheme.slate400, letterSpacing: 0.5)),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}
