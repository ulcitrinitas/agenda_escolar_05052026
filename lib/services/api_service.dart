import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/aluno.dart';
import '../models/professor.dart';
 
class ApiService {
  // Ajuste conforme seu ambiente:
  // Chrome/Web        → localhost
  // Android Emulator  → 10.0.2.2
  // Dispositivo físico → IP da máquina (ex: 192.168.0.10)
  // static const String _base = 'http://localhost/flutter_escolar';
  static const String _base = 'http://localhost/agenda_escolar';
 
  // ── ALUNOS ──────────────────────────────────────────────
  static Future<List<Aluno>> listarAlunos() async {
    final res = await http.get(Uri.parse('$_base/api_alunos.php'));
    if (res.statusCode == 200) {
      final List dados = json.decode(res.body);
      return dados.map((j) => Aluno.fromJson(j)).toList();
    }
    throw Exception('Erro ao carregar alunos: ${res.statusCode}');
  }
 
  static Future<void> inserirAluno(Aluno a) async {
    final res = await http.post(Uri.parse('$_base/api_alunos.php'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(a.toJson()));
    if (res.statusCode != 201) throw Exception('Erro ao inserir aluno');
  }
 
  static Future<void> atualizarAluno(Aluno a) async {
    final res = await http.put(Uri.parse('$_base/api_alunos.php?rm=${a.rm}'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(a.toJson()));
    if (res.statusCode != 200) throw Exception('Erro ao atualizar aluno');
  }
 
  static Future<void> excluirAluno(int rm) async {
    final res = await http.delete(Uri.parse('$_base/api_alunos.php?rm=$rm'));
    if (res.statusCode != 200) throw Exception('Erro ao excluir aluno');
  }
 
  // ── PROFESSORES ─────────────────────────────────────────
  static Future<List<Professor>> listarProfessores() async {
    final res = await http.get(Uri.parse('$_base/api_professores.php'));
    if (res.statusCode == 200) {
      final List dados = json.decode(res.body);
      return dados.map((j) => Professor.fromJson(j)).toList();
    }
    throw Exception('Erro ao carregar professores: ${res.statusCode}');
  }
 
  static Future<void> inserirProfessor(Professor p) async {
    final res = await http.post(Uri.parse('$_base/api_professores.php'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(p.toJson()));
    if (res.statusCode != 201) throw Exception('Erro ao inserir professor');
  }
 
  static Future<void> atualizarProfessor(Professor p) async {
    final res = await http.put(Uri.parse('$_base/api_professores.php?id=${p.id}'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(p.toJson()));
    if (res.statusCode != 200) throw Exception('Erro ao atualizar professor');
  }
 
  static Future<void> excluirProfessor(int id) async {
    final res = await http.delete(Uri.parse('$_base/api_professores.php?id=$id'));
    if (res.statusCode != 200) throw Exception('Erro ao excluir professor');
  }
}
