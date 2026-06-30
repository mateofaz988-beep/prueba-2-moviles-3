import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('prueba2')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/login'),
              child: const Text('Acceder a Login'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/registro'),
              child: const Text('Acceder a Registro'),
            ),
            const SizedBox(height: 50),
            const Text('Desarrollador: Adrian  Faz ', style: TextStyle(color: Colors.grey)),
            const Text('GitHub: mateofaz988', style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}