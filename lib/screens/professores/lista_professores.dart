import 'package:flutter/material.dart';
import '../../models/professor.dart';
import '../../services/api_service.dart';
import 'form_professor.dart';
 
class ListaProfessores extends StatefulWidget {
  const ListaProfessores({super.key});
  @override
  State<ListaProfessores> createState() => _ListaProfessoresState();
}
 
class _ListaProfessoresState extends State<ListaProfessores> {
  List<Professor> _professores = [];
  bool _carregando = true;
 
  @override
  void initState() { super.initState(); _carregar(); }
 
  Future<void> _carregar() async {
    setState(() => _carregando = true);
    try {
      final lista = await ApiService.listarProfessores();
      setState(() => _professores = lista);
    } catch (e) { _snack('Erro: $e', erro: true); }
    finally { setState(() => _carregando = false); }
  }
 
  Future<void> _excluir(Professor p) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Confirmar exclusão'),
        content: Text('Excluir ${p.nomeProfessor}?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancelar')),
          TextButton(onPressed: () => Navigator.pop(context, true),
            child: const Text('Excluir', style: TextStyle(color: Colors.red))),
        ],
      ),
    );
    if (ok == true) {
      await ApiService.excluirProfessor(p.id!);
      _snack('Professor excluído!'); _carregar();
    }
  }
 
  void _abrirForm({Professor? prof}) async {
    final ok = await Navigator.push<bool>(
      context, MaterialPageRoute(builder: (_) => FormProfessor(professor: prof)));
    if (ok == true) _carregar();
  }
 
  void _snack(String msg, {bool erro = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg), backgroundColor: erro ? Colors.red : Colors.green));
  }
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Professores'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        actions: [IconButton(icon: const Icon(Icons.refresh), onPressed: _carregar)],
      ),
      body: _carregando
          ? const Center(child: CircularProgressIndicator())
          : _professores.isEmpty
              ? const Center(child: Text('Nenhum professor cadastrado.'))
              : ListView.separated(
                  itemCount: _professores.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (_, i) {
                    final p = _professores[i];
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.indigo,
                        child: Text(p.nomeProfessor[0].toUpperCase(),
                          style: const TextStyle(color: Colors.white))),
                      title: Text(p.nomeProfessor,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text(p.telProfessor),
                      trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                        IconButton(icon: const Icon(Icons.edit, color: Colors.orange),
                          onPressed: () => _abrirForm(prof: p)),
                        IconButton(icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _excluir(p)),
                      ]),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _abrirForm(),
        backgroundColor: Colors.indigo,
        child: const Icon(Icons.add, color: Colors.white)),
    );
  }
}
