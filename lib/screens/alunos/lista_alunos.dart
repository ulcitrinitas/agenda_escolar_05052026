import 'package:flutter/material.dart';
import '../../models/aluno.dart';
import '../../services/api_service.dart';
import 'form_aluno.dart';
 
class ListaAlunos extends StatefulWidget {
  const ListaAlunos({super.key});
  @override
  State<ListaAlunos> createState() => _ListaAlunosState();
}
 
class _ListaAlunosState extends State<ListaAlunos> {
  List<Aluno> _alunos = [];
  bool _carregando = true;
 
  @override
  void initState() { super.initState(); _carregar(); }
 
  Future<void> _carregar() async {
    setState(() => _carregando = true);
    try {
      final lista = await ApiService.listarAlunos();
      setState(() => _alunos = lista);
    } catch (e) { _snack('Erro: $e', erro: true); }
    finally { setState(() => _carregando = false); }
  }
 
  Future<void> _excluir(Aluno a) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Confirmar exclusão'),
        content: Text('Excluir ${a.nomeAluno}?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancelar')),
          TextButton(onPressed: () => Navigator.pop(context, true),
            child: const Text('Excluir', style: TextStyle(color: Colors.red))),
        ],
      ),
    );
    if (ok == true) {
      await ApiService.excluirAluno(a.rm!);
      _snack('Aluno excluído!'); _carregar();
    }
  }
 
  void _abrirForm({Aluno? aluno}) async {
    final atualizado = await Navigator.push<bool>(
      context, MaterialPageRoute(builder: (_) => FormAluno(aluno: aluno)));
    if (atualizado == true) _carregar();
  }
 
  void _snack(String msg, {bool erro = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg),
      backgroundColor: erro ? Colors.red : Colors.green));
  }
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Alunos'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [IconButton(icon: const Icon(Icons.refresh), onPressed: _carregar)],
      ),
      body: _carregando
          ? const Center(child: CircularProgressIndicator())
          : _alunos.isEmpty
              ? const Center(child: Text('Nenhum aluno cadastrado.'))
              : ListView.separated(
                  itemCount: _alunos.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (_, i) {
                    final a = _alunos[i];
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.blue,
                        child: Text(a.nomeAluno[0].toUpperCase(),
                          style: const TextStyle(color: Colors.white))),
                      title: Text(a.nomeAluno,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text('${a.telAluno}\n${a.emailAluno}'),
                      isThreeLine: true,
                      trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                        IconButton(icon: const Icon(Icons.edit, color: Colors.orange),
                          onPressed: () => _abrirForm(aluno: a)),
                        IconButton(icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _excluir(a)),
                      ]),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _abrirForm(),
        backgroundColor: Colors.blue,
        child: const Icon(Icons.add, color: Colors.white)),
    );
  }
}
