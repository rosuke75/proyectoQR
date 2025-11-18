import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'logi_page.dart'; // LoginPage debe estar definido aquí
import 'src/inicio_page.dart'; // Pantalla principal después del login

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Proyecto QR',
      theme: ThemeData(
        useMaterial3: true, 
        fontFamily: 'MaterialIcons', 
        primarySwatch: Colors.deepPurple,
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
        iconTheme: const IconThemeData(color: Colors.deepPurple),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(fontSize: 16),
        ),
      ),
      home: const LoginPage(),

      // Rutas nombradas para navegación
      routes: {
        '/inicio': (context) => const InicioPage(),
        '/login': (context) => const LoginPage(),
        // Puedes agregar más rutas aquí si lo necesitas
      },
    );
  }
}
