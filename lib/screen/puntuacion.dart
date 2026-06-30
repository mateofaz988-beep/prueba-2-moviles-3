import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:prueba2/widgets/menuDrawer.dart';

class PuntuacionScreen extends StatefulWidget {
  const PuntuacionScreen({super.key});
  @override
  State<PuntuacionScreen> createState() => _PuntuacionScreenState();
}

class _PuntuacionScreenState extends State<PuntuacionScreen> {
  final idCtrl = TextEditingController();
  final nombreCtrl = TextEditingController();
  final puntuacionCtrl = TextEditingController();

  Future<void> guardar() async {
    final puntuacionNum = double.tryParse(puntuacionCtrl.text);
    
    if (puntuacionNum == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Error: Ingresa solo números')),
      );
      return;
    }

    try {
      await Supabase.instance.client.from('puntuaciones').insert({
        'id_pelicula': idCtrl.text,
        'nombre': nombreCtrl.text,
        'puntuacion': puntuacionNum,
      });

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Guardado con éxito')),
      );
      
      idCtrl.clear();
      nombreCtrl.clear();
      puntuacionCtrl.clear();
      
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error DB: ${e.toString()}')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const MenuDrawer(), // Solo el drawer, sin AppBar
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: idCtrl,
              decoration: const InputDecoration(labelText: 'ID Película'),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: nombreCtrl,
              decoration: const InputDecoration(labelText: 'Nombre Película'),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: puntuacionCtrl,
              decoration: const InputDecoration(labelText: 'Puntuación (ej: 9.5)'),
              keyboardType: TextInputType.numberWithOptions(decimal: true),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: guardar,
              child: const Text('Guardar Puntuación'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: Colors.blueAccent,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}