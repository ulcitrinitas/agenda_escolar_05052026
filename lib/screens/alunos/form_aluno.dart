import 'package:flutter/material.dart';
import '../../models/aluno.dart';
import '../../services/api_service.dart';
 
class FormAluno extends StatefulWidget {
  final Aluno? aluno;
  const FormAluno({super.key, this.aluno});
  @override
  State<FormAluno> createState() => _FormAlunoState();
}
 
class _FormAlunoState extends State<FormAluno> {
  final _formKey = GlobalKey<FormState>();
  final _nomeCtrl   = TextEditingController();
  final _telCtrl    = TextEditingController();
  final _emailCtrl  = TextEditingController();
  final _endCtrl    = TextEditingController();
  final _bairroCtrl = TextEditingController();
  final _cidadeCtrl = TextEditingController();
  final _ufCtrl     = TextEditingController();
  bool _salvando = false;
 
  @override
  void initState() {
    super.initState();
    if (widget.aluno != null) {
      _nomeCtrl.text   = widget.aluno!.nomeAluno;
      _telCtrl.text    = widget.aluno!.telAluno;
      _emailCtrl.text  = widget.aluno!.emailAluno;
      _endCtrl.text    = widget.aluno!.endAluno;
      _bairroCtrl.text = widget.aluno!.bairroAluno;
      _cidadeCtrl.text = widget.aluno!.cidadeAluno;
      _ufCtrl.text     = widget.aluno!.estadoAluno;
    }
  }
 
  @override
  void dispose() {
    for (final c in [_nomeCtrl,_telCtrl,_emailCtrl,_endCtrl,
                     _bairroCtrl,_cidadeCtrl,_ufCtrl]) { c.dispose(); }
    super.dispose();
  }
 
  Future<void> _salvar() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _salvando = true);
    final aluno = Aluno(
      rm: widget.aluno?.rm,
      nomeAluno:   _nomeCtrl.text.trim(),
      telAluno:    _telCtrl.text.trim(),
      emailAluno:  _emailCtrl.text.trim(),
      endAluno:    _endCtrl.text.trim(),
      bairroAluno: _bairroCtrl.text.trim(),
      cidadeAluno: _cidadeCtrl.text.trim(),
      estadoAluno: _ufCtrl.text.trim(),
    );
    try {
      if (widget.aluno == null) {
        await ApiService.inserirAluno(aluno);
        if (mounted) _snack('Aluno cadastrado!');
      } else {
        await ApiService.atualizarAluno(aluno);
        if (mounted) _snack('Aluno atualizado!');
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
 
  Widget _campo(TextEditingController ctrl, String label, IconData icon,
      {TextInputType type = TextInputType.text, bool obrigatorio = false,
       int? maxLength}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: ctrl,
        keyboardType: type,
        maxLength: maxLength,
        decoration: InputDecoration(
          labelText: obrigatorio ? '$label *' : label,
          prefixIcon: Icon(icon),
          border: const OutlineInputBorder(),
          counterText: '',
        ),
        validator: obrigatorio
          ? (v) => (v == null || v.trim().isEmpty) ? 'Campo obrigatório' : null
          : null,
      ),
    );
  }
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.aluno == null ? 'Novo Aluno' : 'Editar Aluno'),
        backgroundColor: Colors.blue, foregroundColor: Colors.white),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(children: [
            _campo(_nomeCtrl,   'Nome',     Icons.person,  obrigatorio: true),
            _campo(_telCtrl,    'Telefone', Icons.phone,   type: TextInputType.phone),
            _campo(_emailCtrl,  'E-mail',   Icons.email,   type: TextInputType.emailAddress),
            _campo(_endCtrl,    'Endereço', Icons.home),
            _campo(_bairroCtrl, 'Bairro',   Icons.location_city),
            _campo(_cidadeCtrl, 'Cidade',   Icons.location_on),
            _campo(_ufCtrl,     'UF',       Icons.flag, maxLength: 2),
            const SizedBox(height: 8),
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
                  backgroundColor: Colors.blue, foregroundColor: Colors.white),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
