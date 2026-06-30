import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:prueba2/widgets/menuDrawer.dart';

class PeliculasScreen extends StatefulWidget {
  const PeliculasScreen({super.key});
  @override
  State<PeliculasScreen> createState() => _PeliculasScreenState();
}

class _PeliculasScreenState extends State<PeliculasScreen> {
  List peliculas = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    cargarPeliculas();
  }

  Future<void> cargarPeliculas() async {
    try {
      final response = await http.get(
        Uri.parse('https://jritsqmet.github.io/web-api/peliculas2.json'),
      );
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          peliculas = data['peliculas'];
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() => isLoading = false);
    }
  }

  void mostrarDetalles(Map p) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(p['titulo']),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.network(
              p['enlaces']['image'],
              height: 150,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => 
                const Icon(Icons.error, size: 50),
            ),
            const SizedBox(height: 10),
            Text('Director: ${p['detalles']['director']}'),
            Text('Duración: ${p['detalles']['duracion']}'),
            const SizedBox(height: 10),
            Text(p['descripcion']),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const MenuDrawer(), // Solo el drawer, sin AppBar
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: peliculas.length,
              itemBuilder: (context, index) {
                final p = peliculas[index];
                return ListTile(
                  leading: Image.network(
                    p['enlaces']['image'],
                    width: 50,
                    errorBuilder: (context, error, stackTrace) => 
                      const Icon(Icons.error),
                  ),
                  title: Text(p['titulo']),
                  subtitle: Text('Año: ${p['anio']}'),
                  onTap: () {
                    mostrarDetalles(p);
                  },
                );
              },
            ),
    );
  }
}