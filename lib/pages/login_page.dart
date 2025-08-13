import 'package:flutter/material.dart';
import '../utils/responsive.dart';
import '../widgets/circle.dart';
import '../widgets/icon_container.dart';
import '../widgets/login_form.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive.of(context);
    final size = MediaQuery.of(context).size;
    final pinkSize = size.width * 0.8;
    final orangeSize = size.width * 0.57;

    return Scaffold(
      body: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: -pinkSize * 0.4,
            right: -pinkSize * 0.2,
            child: Circle(size: 420, colors: const [Colors.pinkAccent, Colors.pink]),
          ),
          Positioned(
            top: -orangeSize * 0.55,
            left: -orangeSize * 0.15,
            child: Circle(size: 350, colors: const [Colors.orange, Colors.deepOrangeAccent]),
          ),
          SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Column(
              children: [
                SizedBox(height: responsive.hp(18)),
                const IconContainer(size: 110),
                const SizedBox(height: 18),
                Text(
                  "Welcome back!",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: responsive.dp(1.8), fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 16),
                Card(
                  elevation: 8,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: LoginForm(),
                  ),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () => Navigator.pushNamed(context, '/register'),
                  child: const Text("¿No tienes cuenta? Regístrate"),
                ),
                SizedBox(height: responsive.hp(8)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
