import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class RegistroScreen extends StatefulWidget {
  const RegistroScreen({super.key});
  @override
  State<RegistroScreen> createState() => _RegistroScreenState();
}

class _RegistroScreenState extends State<RegistroScreen> {
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  Future<void> registrar() async {
    try {
      await Supabase.instance.client.auth.signUp(
        email: emailCtrl.text.trim(),
        password: passCtrl.text.trim(),
      );

      if (!mounted) return;
      
      // Mensaje de éxito antes de navegar
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Registro exitoso, ya puedes iniciar sesión')),
      );
      Navigator.pop(context);
      
    } on AuthException catch (error) {
      if (!mounted) return;
      mostrarAlerta(context, 'Error en el Registro', error.message);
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
      appBar: AppBar(title: const Text('Registro')),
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
              onPressed: registrar, 
              child: const Text('Registrarse')
            ),
          ],
        ),
      ),
    );
  }
}