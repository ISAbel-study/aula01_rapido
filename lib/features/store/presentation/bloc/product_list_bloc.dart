/*arquivo do bloc -> gerencia os eventos, os estados
e o que vai sair na página*/
//Bloc recebe eventos, executa a lógica e libera estados
/*
  * página iniciou -> libera evento de inicializar
  * evento liberado -> estado Loading, 3 seg de espera
  * pegar lista de products no repository -> liberar estado Sucess
  * estado Sucess liberado -> retorno produtos
  * caso erro -> libera estado Failure
*/
import 'package:aula01/features/store/domain/entities/product.dart';
import 'package:aula01/features/store/infra/data/product_repository.dart';
import 'package:aula01/features/store/presentation/bloc/product_list_event.dart';
import 'package:aula01/features/store/presentation/bloc/product_list_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

class ProductListBloc extends Bloc<ProductListEvent, ProductListState> {
  final ProductRepository produtoRepo = ProductRepository();
  List<Product> dados = [];
  bool orderCrescente = true;

  ProductListBloc() : super(ProductListLoad()) {
    on<ProductListInitialize>((event, emit) async {
      try {
        dados = await produtoRepo.all();
        //ordenando a lista
        dados.sort((a, b) => a.preco.compareTo(b.preco) * (orderCrescente ? 1 : -1)); //compara o preço do produto a com o preço do produto b

        emit(ProductListSucess(produtos: dados));
      } catch (e) {
        emit(ProductListFailure(mensg: "Erro ao carregar produtos"));
      }
    });

    on<ProductListChangeSort>((event, emit) {
      try {
        orderCrescente = !orderCrescente; //inverte a ordem de classificação
        dados.sort((a, b) => a.preco.compareTo(b.preco) * (orderCrescente ? 1 : -1));
        emit(ProductListSucess(produtos: dados));
      } catch (e) {
        emit(ProductListFailure(mensg: "Erro ao ordenar produtos"));
      }    
    });

    on<ProductListSearch>((event, emit) async {
      if (event.text.length < 3) {
        return; //não faz nada se o texto for menor que 3 caracteres
      }

      emit(ProductListLoad()); //emite o estado de carregando enquanto busca os produtos
      try {
        dados = await produtoRepo.search(text: event.text);
        //ordenando a lista
        dados.sort((a, b) => a.preco.compareTo(b.preco) * (orderCrescente ? 1 : -1));

        emit(ProductListSucess(produtos: dados));
      } catch (e) {
        emit(ProductListFailure(mensg: "Erro ao buscar produtos"));
      }
    });

    //evento de inicializar
    //add(ProductListInitialize());
  }
}
