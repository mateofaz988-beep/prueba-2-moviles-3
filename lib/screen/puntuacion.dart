import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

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
    // 1. Validar que la puntuación sea un número real
    final puntuacionNum = double.tryParse(puntuacionCtrl.text);
    
    if (puntuacionNum == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Error: Por favor ingresa solo números en puntuación')),
      );
      return;
    }

    try {
      // 2. Insertar en Supabase
      await Supabase.instance.client.from('puntuaciones').insert({
        'id_pelicula': idCtrl.text,
        'nombre': nombreCtrl.text,
        'puntuacion': puntuacionNum,
      });

      // 3. Éxito
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Guardado con éxito')),
      );
      
      // Limpiar campos
      idCtrl.clear();
      nombreCtrl.clear();
      puntuacionCtrl.clear();
      
    } catch (e) {
      // 4. Mostrar error técnico si la base de datos falla
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error DB: ${e.toString()}')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          TextField(
            controller: idCtrl, 
            decoration: const InputDecoration(labelText: 'ID Película')
          ),
          TextField(
            controller: nombreCtrl, 
            decoration: const InputDecoration(labelText: 'Nombre Película')
          ),
          TextField(
            controller: puntuacionCtrl, 
            decoration: const InputDecoration(labelText: 'Puntuación (ej: 9.5)'), 
            keyboardType: const TextInputType.numberWithOptions(decimal: true)
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: guardar, 
            child: const Text('Guardar Puntuación')
          ),
        ],
      ),
    );
  }
}