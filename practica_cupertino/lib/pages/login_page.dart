import 'package:flutter/cupertino.dart';
import 'menu_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('LOGIN'),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CupertinoTextField(
                controller: emailController,
                placeholder: 'Email',
              ),
              const SizedBox(height: 12),
              CupertinoTextField(
                controller: passController,
                placeholder: 'Password',
                obscureText: true,
              ),
              const SizedBox(height: 20),
              CupertinoButton.filled(
                child: const Text('LOGIN'),
                onPressed: () {
                  Navigator.push(
                    context,
                    CupertinoPageRoute(builder: (_) => const MenuPage()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
