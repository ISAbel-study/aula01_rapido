//arquivo com os eventos
//Evento ocorre a partir de uma ação do usuário
//evento Initializa para iniciar o carregamento dos produtos

//'sealed class' significa que a classe é selada, ou seja, 
//não pode ser estendida fora do arquivo em que foi definida
sealed class ProductListEvent {}

class ProductListInitialize extends ProductListEvent {}

class ProductListChangeSort extends ProductListEvent {}

//evento de buscar
class ProductListSearch extends ProductListEvent {
  final String text;
  ProductListSearch({required this.text});
}