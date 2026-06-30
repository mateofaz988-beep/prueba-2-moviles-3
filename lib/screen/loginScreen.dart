import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  Future<void> ingresar() async {
    try {
      await Supabase.instance.client.auth.signInWithPassword(
        email: emailCtrl.text.trim(),
        password: passCtrl.text.trim(),
      );
      //widgets
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, '/main');
      
    } on AuthException catch (error) {
      if (!mounted) return;
      mostrarAlerta(context, 'Error de Autenticación', error.message);
    } catch (e) {
      if (!mounted) return;
      mostrarAlerta(context, 'Error', 'Ocurrió un error inesperado');
    }
  }

  void mostrarAlerta(BuildContext context, String titulo, String mensaje) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(titulo),
        content: Text(mensaje),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Aceptar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: emailCtrl, 
              decoration: const InputDecoration(labelText: 'Correo')
            ),
            TextField(
              controller: passCtrl, 
              decoration: const InputDecoration(labelText: 'Contraseña'), 
              obscureText: true
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: ingresar, 
              child: const Text('Ingresar')
            ),
          ],
        ),
      ),
    );
  }
}