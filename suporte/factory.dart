//Factory para construir objetos com dados de .json

import 'dart:convert';

class Aluno{
  String nome;
  int idade;

  Aluno({required this.nome, required this.idade});

  //construtor especial que retorna um objeto a partir de um json
  factory Aluno.fromjson(Map param){
    return Aluno(nome: param['nome'], idade: param['idade']);
  }
}

/*void main(List<String> args) {
  //texto json em uma váriavel
  //usa a função jsonDecode para transformar isso em Mapa
  String json = '{"nome": "Marie", "idade": 30}';
  Map param = jsonDecode(json);

  Aluno al = Aluno.fromjson(param);
  print(al.nome);
}*/