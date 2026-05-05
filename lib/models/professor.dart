class Professor {
  int?   id;
  String nomeProfessor;
  String telProfessor;
 
  Professor({
    this.id,
    required this.nomeProfessor,
    required this.telProfessor,
  });
 
  factory Professor.fromJson(Map<String, dynamic> json) {
    return Professor(
      id:             json['id'] != null ? int.parse(json['id'].toString()) : null,
      nomeProfessor:  json['nome_professor'] ?? '',
      telProfessor:   json['tel_professor']  ?? '',
    );
  }
 
  Map<String, dynamic> toJson() => {
    'nome_professor': nomeProfessor,
    'tel_professor':  telProfessor,
  };
}
