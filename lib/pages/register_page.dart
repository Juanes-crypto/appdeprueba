import 'package:flutter/material.dart';
import 'package:login_app/services/auth_service.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController _newUserController = TextEditingController();
  final TextEditingController _newPassController = TextEditingController();
  String _message = "";

  void _register() {
    String user = _newUserController.text.trim();
    String pass = _newPassController.text.trim();

    if (user.isEmpty || pass.isEmpty) {
      setState(() {
        _message = " Los campos no pueden estar vacíos";
      });
      return;
    }

    if (AuthService.userExists(user)) {
      setState(() {
        _message = " El usuario ya existe";
      });
    } else {
      AuthService.registerUser(user, pass);
      setState(() {
        _message = " Usuario registrado con éxito";
      });

      Future.delayed(const Duration(seconds: 1), () {
        Navigator.pop(context);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Registro")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _newUserController,
              decoration: const InputDecoration(
                labelText: "Nuevo usuario",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _newPassController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Nueva contraseña",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _register,
              child: const Text("Registrar"),
            ),
            const SizedBox(height: 20),
            Text(
              _message,
              style: const TextStyle(fontSize: 16, color: Colors.green),
            ),
          ],
        ),
      ),
    );
  }
}