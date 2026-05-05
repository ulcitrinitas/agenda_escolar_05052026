class Aluno {
  int?   rm;
  String nomeAluno;
  String telAluno;
  String emailAluno;
  String endAluno;
  String bairroAluno;
  String cidadeAluno;
  String estadoAluno;
 
  Aluno({
    this.rm,
    required this.nomeAluno,
    required this.telAluno,
    required this.emailAluno,
    required this.endAluno,
    required this.bairroAluno,
    required this.cidadeAluno,
    required this.estadoAluno,
  });
 
  factory Aluno.fromJson(Map<String, dynamic> json) {
    return Aluno(
      rm:          json['rm'] != null ? int.parse(json['rm'].toString()) : null,
      nomeAluno:   json['nome_aluno']    ?? '',
      telAluno:    json['tel_aluno']     ?? '',
      emailAluno:  json['email_aluno']   ?? '',
      endAluno:    json['end_aluno']     ?? '',
      bairroAluno: json['bairro_aluno']  ?? '',
      cidadeAluno: json['cidade_aluno']  ?? '',
      estadoAluno: json['estado_aluno']  ?? '',
    );
  }
 
  Map<String, dynamic> toJson() => {
    'nome_aluno':    nomeAluno,
    'tel_aluno':     telAluno,
    'email_aluno':   emailAluno,
    'end_aluno':     endAluno,
    'bairro_aluno':  bairroAluno,
    'cidade_aluno':  cidadeAluno,
    'estado_aluno':  estadoAluno,
  };
}
