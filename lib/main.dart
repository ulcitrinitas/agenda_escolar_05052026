import 'package:flutter/material.dart';
import 'screens/alunos/lista_alunos.dart';
import 'screens/professores/lista_professores.dart';
 
void main() => runApp(const EscolarApp());
 
class EscolarApp extends StatelessWidget {
  const EscolarApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sistema Escolar',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomeMenu(),
    );
  }
}
 
class HomeMenu extends StatelessWidget {
  const HomeMenu({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sistema Escolar'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.school, size: 80, color: Colors.blue),
            const SizedBox(height: 32),
            _menuBtn(context, 'Alunos', Icons.people, Colors.blue,
              () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const ListaAlunos()))),
            const SizedBox(height: 16),
            _menuBtn(context, 'Professores', Icons.person_4, Colors.indigo,
              () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const ListaProfessores()))),
          ],
        ),
      ),
    );
  }
 
  Widget _menuBtn(BuildContext context, String label,
      IconData icon, Color color, VoidCallback onTap) {
    return SizedBox(
      width: 220, height: 54,
      child: ElevatedButton.icon(
        onPressed: onTap,
        icon: Icon(icon),
        label: Text(label, style: const TextStyle(fontSize: 16)),
        style: ElevatedButton.styleFrom(
          backgroundColor: color, foregroundColor: Colors.white),
      ),
    );
  }
}
