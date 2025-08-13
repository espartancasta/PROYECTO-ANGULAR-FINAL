import 'package:flutter/material.dart';
import '../utils/responsive.dart';
import '../widgets/circle.dart';
import '../widgets/input_text.dart';
import '../services/auth_service.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({Key? key}) : super(key: key);

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _loading = true);
    final ok = await AuthService.instance.registerWithEmail(
      _emailCtrl.text.trim(),
      _passCtrl.text,
      name: _nameCtrl.text.trim(),
    );
    setState(() => _loading = false);
    if (ok) {
      if (mounted) Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Error al registrar')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive.of(context);
    final size = MediaQuery.of(context).size;
    final pinkSize = size.width * 0.8;
    final orangeSize = size.width * 0.57;

    return Scaffold(
      appBar: AppBar(title: const Text('Crear cuenta')),
      body: Stack(
        children: [
          Positioned(
            top: -pinkSize * 0.45,
            right: -pinkSize * 0.2,
            child: Circle(size: 260, colors: const [Colors.pinkAccent, Colors.pink]),
          ),
          Positioned(
            top: -orangeSize * 0.55,
            left: -orangeSize * 0.15,
            child: Circle(size: 210, colors: const [Colors.orange, Colors.deepOrangeAccent]),
          ),
          SingleChildScrollView(
            padding: const EdgeInsets.all(18),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: responsive.hp(2)),
                  InputText(
                    controller: _nameCtrl,
                    label: 'Nombre',
                    hint: 'Tu nombre completo',
                    prefixIcon: Icons.person_outline,
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'Nombre requerido' : null,
                  ),
                  const SizedBox(height: 12),
                  InputText(
                    controller: _emailCtrl,
                    label: 'Email',
                    hint: 'you@example.com',
                    prefixIcon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                    validator: (v) {
                      if (v == null || v.isEmpty) return 'Email requerido';
                      if (!v.contains('@')) return 'Email inválido';
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  InputText(
                    controller: _passCtrl,
                    label: 'Contraseña',
                    hint: '••••••••',
                    prefixIcon: Icons.lock_outline,
                    obscureText: true,
                    validator: (v) {
                      if (v == null || v.isEmpty) return 'Contraseña requerida';
                      if (v.length < 6) return 'Mínimo 6 caracteres';
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  InputText(
                    controller: _confirmCtrl,
                    label: 'Confirmar contraseña',
                    hint: '••••••••',
                    prefixIcon: Icons.lock_outline,
                    obscureText: true,
                    validator: (v) {
                      if (v == null || v.isEmpty) return 'Repite la contraseña';
                      if (v != _passCtrl.text) return 'Las contraseñas no coinciden';
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _loading ? null : _submit,
                    style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14)),
                    child: _loading ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2)) : const Text('Crear cuenta'),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
