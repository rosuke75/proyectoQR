import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class RecuperarPage extends StatefulWidget {
  const RecuperarPage({super.key});

  @override
  State<RecuperarPage> createState() => _RecuperarPageState();
}

class _RecuperarPageState extends State<RecuperarPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController nuevaClaveController = TextEditingController();

  Future<void> _recuperar() async {
    String email = emailController.text.trim();
    String nuevaClave = nuevaClaveController.text.trim();

    final snapshot = await FirebaseFirestore.instance
        .collection('usuarios')
        .where('usuario', isEqualTo: email)
        .get();

    if (snapshot.docs.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Usuario no encontrado")),
      );
      return;
    }

    await snapshot.docs.first.reference.update({'clave': nuevaClave});

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Contraseña actualizada")),
    );

    Navigator.pop(context); // Regresa al login
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 54, 54, 54),
      appBar: AppBar(title: const Text("Recuperar contraseña")),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            TextField(
              controller: emailController,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: "Correo electrónico",
                labelStyle: TextStyle(color: Colors.white),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: nuevaClaveController,
              obscureText: true,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: "Nueva contraseña",
                labelStyle: TextStyle(color: Colors.white),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _recuperar,
              child: const Text("Actualizar contraseña"),
            ),
          ],
        ),
      ),
    );
  }
}
