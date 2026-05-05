import 'package:flutter/material.dart';
import '../../models/professor.dart';
import '../../services/api_service.dart';
 
class FormProfessor extends StatefulWidget {
  final Professor? professor;
  const FormProfessor({super.key, this.professor});
  @override
  State<FormProfessor> createState() => _FormProfessorState();
}
 
class _FormProfessorState extends State<FormProfessor> {
  final _formKey  = GlobalKey<FormState>();
  final _nomeCtrl = TextEditingController();
  final _telCtrl  = TextEditingController();
  bool _salvando  = false;
 
  @override
  void initState() {
    super.initState();
    if (widget.professor != null) {
      _nomeCtrl.text = widget.professor!.nomeProfessor;
      _telCtrl.text  = widget.professor!.telProfessor;
    }
  }
 
  @override
  void dispose() { _nomeCtrl.dispose(); _telCtrl.dispose(); super.dispose(); }
 
  Future<void> _salvar() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _salvando = true);
    final prof = Professor(
      id: widget.professor?.id,
      nomeProfessor: _nomeCtrl.text.trim(),
      telProfessor:  _telCtrl.text.trim(),
    );
    try {
      if (widget.professor == null) {
        await ApiService.inserirProfessor(prof);
        if (mounted) _snack('Professor cadastrado!');
      } else {
        await ApiService.atualizarProfessor(prof);
        if (mounted) _snack('Professor atualizado!');
      }
      if (mounted) Navigator.pop(context, true);
    } catch (e) {
      if (mounted) _snack('Erro: $e', erro: true);
    } finally {
      if (mounted) setState(() => _salvando = false);
    }
  }
 
  void _snack(String msg, {bool erro = false}) =>
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg), backgroundColor: erro ? Colors.red : Colors.green));
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.professor == null ? 'Novo Professor' : 'Editar Professor'),
        backgroundColor: Colors.indigo, foregroundColor: Colors.white),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(children: [
            TextFormField(
              controller: _nomeCtrl,
              decoration: const InputDecoration(
                labelText: 'Nome *', prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder()),
              validator: (v) =>
                (v == null || v.trim().isEmpty) ? 'Informe o nome' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _telCtrl,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'Telefone', prefixIcon: Icon(Icons.phone),
                border: OutlineInputBorder()),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity, height: 48,
              child: ElevatedButton.icon(
                onPressed: _salvando ? null : _salvar,
                icon: _salvando
                  ? const SizedBox(width: 20, height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                  : const Icon(Icons.save),
                label: Text(_salvando ? 'Salvando...' : 'Salvar'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo, foregroundColor: Colors.white),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
