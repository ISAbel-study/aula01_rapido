
class Animal{
  String? nome;
  int? peso;
  Animal({this.nome, this.peso});
}

void main(List<String> args){
  //
  Animal al = Animal(nome: 'caramelo', peso: 15);
  print('Peso em kg: ${al.peso! * 1000}');

  Animal a2 = Animal(nome: 'salsicha');
  //print(a2.peso! * 1000);

  try{
    print(a2.peso! * 1000);
  } catch (e) {
    print('ops, erro!!');
  }

}