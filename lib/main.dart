import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PetShop',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: kIsWeb ? const UnsupportedWebScreen() : const HomeScreen(),
    );
  }
}

class UnsupportedWebScreen extends StatelessWidget {
  const UnsupportedWebScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('PetShop')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.warning_amber_rounded, size: 72, color: Colors.teal),
            SizedBox(height: 24),
            Text(
              'Este app usa SQLite e deve ser executado em Android, iOS ou Windows desktop.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Text(
              'No navegador, o plugin de banco de dados não está disponível. Use um dispositivo compatível para testar o aplicativo completo.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
