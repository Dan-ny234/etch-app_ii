import 'package:flutter/material.dart';
import '../../app_state.dart';
import '../../models.dart';
import '../../theme.dart';
import '../../widgets/brand.dart';
import 'verify_code_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key, required this.state, required this.role});
  final AppState state;
  final UserRole role;

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _form = GlobalKey<FormState>();
  final name = TextEditingController();
  final username = TextEditingController();
  final phone = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  final school = TextEditingController();
  final interests = TextEditingController();
  final subjects = TextEditingController();
  final qualification = TextEditingController();
  final experience = TextEditingController();
  final bio = TextEditingController();
  String level = 'Secondary';
  bool agree = true;
  bool obscure = true;
  bool loading = false;

  @override
  void dispose() {
    for (final c in [name, username, phone, email, password, school, interests, subjects, qualification, experience, bio]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isStudent = widget.role == UserRole.student;
    return Scaffold(
      body: SunsetBackground(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 16, 0),
              child: Row(children: [
                IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.arrow_back_rounded, color: Colors.white)),
                const SizedBox(width: 4),
                Text(isStudent ? 'Student sign up' : 'Tutor sign up', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 18)),
              ]),
            ),
            Expanded(
              child: Container(
                margin: const EdgeInsets.only(top: 10),
                decoration: const BoxDecoration(
                  color: EtchColors.bg,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                ),
                child: Form(
                  key: _form,
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
                    children: [
                      Text(isStudent ? 'Create your student account' : 'Create your tutor account',
                          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: EtchColors.ink, height: 1.15)),
                      const SizedBox(height: 8),
                      Text(
                        isStudent
                            ? 'Tell us a bit about you so we can connect you with the right tutors.'
                            : 'Tell us about your teaching so students can find and trust you.',
                        style: const TextStyle(color: EtchColors.muted, height: 1.6),
                      ),
                      const SizedBox(height: 24),
                      _label('Full name'),
                      TextFormField(controller: name, textCapitalization: TextCapitalization.words, decoration: _dec('e.g. Chidinma Eze', Icons.person_outline_rounded), validator: _req),
                      const SizedBox(height: 14),
                      _label('Username'),
                      TextFormField(controller: username, decoration: _dec('e.g. chidinma_learns', Icons.alternate_email_rounded), validator: _username),
                      const SizedBox(height: 14),
                      _label('Phone number'),
                      TextFormField(controller: phone, keyboardType: TextInputType.phone, decoration: _dec('e.g. +234 801 234 5678', Icons.phone_outlined), validator: _req),
                      const SizedBox(height: 14),
                      _label('Email address'),
                      TextFormField(controller: email, keyboardType: TextInputType.emailAddress, decoration: _dec('you@example.com', Icons.mail_outline_rounded), validator: _email),
                      const SizedBox(height: 14),
                      _label('Password'),
                      TextFormField(
                        controller: password,
                        obscureText: obscure,
                        decoration: _dec('Create a password', Icons.lock_outline_rounded).copyWith(
                          suffixIcon: IconButton(onPressed: () => setState(() => obscure = !obscure), icon: Icon(obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined)),
                        ),
                        validator: _password,
                      ),
                      const SizedBox(height: 14),
                      if (isStudent) ...[
                        _label('School / institution (optional)'),
                        TextFormField(controller: school, decoration: _dec('e.g. University of Lagos', Icons.account_balance_outlined)),
                        const SizedBox(height: 14),
                        _label('Level'),
                        DropdownButtonFormField<String>(
                          initialValue: level,
                          items: const ['Primary', 'Secondary', 'Undergraduate', 'Postgraduate', 'Professional / Other']
                              .map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                          onChanged: (v) => setState(() => level = v ?? level),
                          decoration: _dec(null, Icons.stairs_outlined),
                        ),
                        const SizedBox(height: 14),
                        _label('Subjects / interests (optional)'),
                        TextFormField(controller: interests, decoration: _dec('e.g. Maths, Physics, English', Icons.interests_outlined)),
                      ] else ...[
                        _label('Subjects you teach'),
                        TextFormField(controller: subjects, decoration: _dec('e.g. Maths, Physics, Flutter', Icons.menu_book_outlined), validator: _req),
                        const SizedBox(height: 14),
                        _label('Qualification / expertise'),
                        TextFormField(controller: qualification, decoration: _dec('e.g. BSc Mathematics, Certified Tutor', Icons.workspace_premium_outlined), validator: _req),
                        const SizedBox(height: 14),
                        _label('Experience (optional)'),
                        TextFormField(controller: experience, decoration: _dec('e.g. 3 years teaching secondary students', Icons.timeline_rounded)),
                        const SizedBox(height: 14),
                        _label('Short bio (optional)'),
                        TextFormField(controller: bio, maxLines: 3, decoration: _dec('Tell students how you teach...', Icons.edit_note_rounded)),
                      ],
                      const SizedBox(height: 18),
                      Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        SizedBox(width: 24, height: 24, child: Checkbox(value: agree, onChanged: (v) => setState(() => agree = v ?? false), activeColor: EtchColors.blue)),
                        const SizedBox(width: 10),
                        const Expanded(child: Text('I agree to the Terms and Privacy Policy, and I understand Etch will email me a verification code.', style: TextStyle(color: EtchColors.muted, fontSize: 13, height: 1.5))),
                      ]),
                      const SizedBox(height: 22),
                      PrimaryBtn(
                        label: 'Continue',
                        loading: loading,
                        onPressed: () async {
                          if (!_form.currentState!.validate()) return;
                          if (!agree) {
                            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please agree to the Terms and Privacy Policy.')));
                            return;
                          }
                          final data = <String, dynamic>{
                            'name': name.text.trim(),
                            'username': username.text.trim().toLowerCase(),
                            'phone': phone.text.trim(),
                            'email': email.text.trim(),
                            'school': school.text.trim(),
                            'level': level,
                            'interests': interests.text.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList(),
                            'subjects': subjects.text.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList(),
                            'qualification': qualification.text.trim(),
                            'experience': experience.text.trim(),
                            'bio': bio.text.trim(),
                          };
                          setState(() => loading = true);
                          final res = await widget.state.startSignup(role: widget.role, data: data, password: password.text);
                          if (!context.mounted) return;
                          setState(() => loading = false);
                          if (res.ok) {
                            Navigator.of(context).push(MaterialPageRoute(builder: (_) => VerifyCodeScreen(state: widget.state)));
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(res.message ?? 'Could not start signup.')));
                          }
                        },
                      ),
                      const SizedBox(height: 14),
                      Center(
                        child: TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Already have an account? Log in', style: TextStyle(color: EtchColors.blueDeep, fontWeight: FontWeight.w700)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _label(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(text, style: const TextStyle(fontWeight: FontWeight.w700, color: EtchColors.ink, fontSize: 13)),
      );

  InputDecoration _dec(String? hint, IconData icon) => InputDecoration(hintText: hint, prefixIcon: Icon(icon, color: EtchColors.muted));

  String? _req(String? v) => (v == null || v.trim().isEmpty) ? 'This field is required' : null;
  String? _email(String? v) {
    if (v == null || v.trim().isEmpty) return 'Email is required';
    if (!v.contains('@') || !v.contains('.')) return 'Enter a valid email address';
    return null;
  }
  String? _username(String? v) {
    if (v == null || v.trim().isEmpty) return 'Username is required';
    if (v.trim().length < 3) return 'Username is too short';
    if (!RegExp(r'^[a-zA-Z0-9_\.]+$').hasMatch(v.trim())) return 'Use letters, numbers, underscore, or dot';
    return null;
  }
  String? _password(String? v) {
    if (v == null || v.isEmpty) return 'Password is required';
    if (v.length < 6) return 'Password must be at least 6 characters';
    return null;
  }
}
