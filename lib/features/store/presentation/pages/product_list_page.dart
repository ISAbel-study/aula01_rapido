//Tela 'produz' eventos e recebe estados

import 'package:aula01/features/store/domain/entities/product.dart'; 
import 'package:aula01/features/store/presentation/bloc/product_list_event.dart';
import 'package:aula01/features/store/presentation/bloc/product_list_state.dart';
import 'package:aula01/features/store/presentation/bloc/product_list_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';

class ProductListPage extends StatelessWidget {
  final TextEditingController crtl = TextEditingController();

  ProductListPage({super.key});

  @override //'override' indica que o método está sendo sobrescrito da classe pai
  Widget build(BuildContext context) {
      return BlocProvider(
        // Cria o Bloc E dispara o Initialize assim que ele é criado
        create:(context) => ProductListBloc()..add(ProductListInitialize()),
        child:  Scaffold(
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(56),
          child: BlocBuilder<ProductListBloc, ProductListState>(
            builder:(context, state) => AppBar
            (title: const Text("Catálogo de Produtos", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),),
            toolbarHeight: 60, //altura da toolbar
            backgroundColor: const Color.fromARGB(255, 237, 145, 185), //cor da toolbar
            actions: state is ProductListSucess 
            ? [
              IconButton(
                onPressed: () => context.read<ProductListBloc>().add(
                  ProductListChangeSort(),
                ),
                icon: Icon(Icons.sort),
                ),
              ] : []
          ,),
        )
        ),

        body: BlocBuilder<ProductListBloc, ProductListState>( //BlocBuilder é um widget que constrói a interface do usuário com base no estado atual do Bloc
          builder: (context, state) {
            //joguinho de if/else

            //1 - Se estado for igual Sucess
            if (state is ProductListSucess) {
              //constrói a lista de acordo com os dados de forma dinâmica
              return Column(
                children:[
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SearchBar(
                      //barra de pesquisa
                      controller: crtl,
                      autoFocus: true,
                      hintText: "Pesquisar...",
                      trailing:[
                        IconButton(onPressed: () {
                          //limpar a Search Bar e realizar a busca novamente
                          crtl.clear();
                          context.read<ProductListBloc>().add(ProductListInitialize());
                        }, icon: Icon(Icons.cancel)),
                      ],
                      shape: WidgetStatePropertyAll(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                      ),
                      onChanged: (value) => context.read<ProductListBloc>().add(ProductListSearch(text: value),),
                    ), 
                  ),
                  Expanded(
                    child:  ListView.builder( 
                    itemCount: state.produtos.length,
                    itemBuilder: (BuildContext context, int i) {
                      Product produto = state.produtos[i];
                      return Card( //envolvendo o listile com o Card, para dar um efeito de cartão
                          child: ListTile(
                          leading: Image.network(
                              produto.URLimg,
                              width: 70,
                              height: 70,
                              fit: BoxFit.cover,
                              ),//leading - img pequena
                              title: Text("${produto.nome}", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
                              subtitle: Column( //dentro de subtitle vem uma Column
                                crossAxisAlignment: CrossAxisAlignment.start, //para alinhar os textos à esquerda
                                children: [
                                  Text("${produto.categoria}"),
                                  //inserir Row para preço + avaliações
                                  Row(
                                    children: [
                                      Text("RS ${produto.preco}", style: TextStyle(fontSize: 15,fontWeight: FontWeight.bold, color: const Color.fromARGB(255, 205, 108, 150)),),
                                      SizedBox(width: 10), //espaço entre o preco e a avaliação
                                      Icon(Icons.star, color: const Color.fromARGB(255, 252, 229, 50), size: 16), //ícone da estrela
                                      Text("${produto.avaliacao}"),
                                    ],
                                )
                              ],
                            ),
                            trailing: Icon(Icons.chevron_right),
                          ),
                        );
                      },
                    )
                  ),
                ],
              );
            }         
          
            //2 - Se estado for igual a Failure
            if (state is ProductListFailure){
              //retorno da falha/erro
              return Column(
                mainAxisAlignment: MainAxisAlignment.center, //alinhar no centro
                children: [
                  Center(child: Text("${state.mensg}", style: TextStyle(fontSize: 16)))
                ],
              );
            }

            //3 - Se estado for igual a Loading
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(child: CircularProgressIndicator())
              ],
            );

          }, 
        ),
      ),
    );
  }
}

/** 
Criar Tela para detalhe do Produto com Avaliações
Classe Base:
  ProductDetails
    * Bloc
    * Page
    * State
 */

//Dps do ListView.builder:
/** Column
      Padding
        Search Bar
      Expanded
        ListView.builder
 */


/**
            ListView(
              padding: EdgeInsets.symmetric(horizontal: 10),
              children: [
                Card( 
                  child: ListTile( //junto com leading(icone ou img pequena), title, subtitle, trailing, onTap

                    leading: Image.network(
                      'https://cdn.dummyjson.com/product-images/beauty/essence-mascara-lash-princess/1.webp',
                      width: 70,
                      height: 70,
                      fit: BoxFit.cover,
                    ),//leading - img pequena
                    title: Text("nome do produto", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
                    subtitle: Column( //dentro de subtitle vem uma Column
                      crossAxisAlignment: CrossAxisAlignment.start, //para alinhar os textos à esquerda
                      children: [
                        Text("categoria do produto"),
                        //inserir Row para preço + avaliações
                        Row(
                          children: [
                            Text("RS 9.99"),
                            SizedBox(width: 10), //espaço entre o preco e a avaliação
                            Text("4.5"),
                          ],
                        )
                      ],
                    ),
                    trailing: Icon(Icons.chevron_right),
                  ),
                )
              ],
            ), */

/**
     return Scaffold(
      appBar: AppBar(
        title: const Text("Catálogo de Produtos"),
      ), //colocar ícone dps, colocar cor dps
      body:
          ListView(
            padding: EdgeInsets.symmetric(horizontal: 10),
            children: [
              Card( 
                child: ListTile( //junto com leading(icone ou img pequena), title, subtitle, trailing, onTap

                  leading: Image.network(
                    'https://cdn.dummyjson.com/product-images/beauty/essence-mascara-lash-princess/1.webp',
                    width: 70,
                    height: 70,
                    fit: BoxFit.cover,
                  ),//leading - img pequena
                  title: Text("nome do produto", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
                  subtitle: Column( //dentro de subtitle vem uma Column
                    crossAxisAlignment: CrossAxisAlignment.start, //para alinhar os textos à esquerda
                    children: [
                      Text("categoria do produto"),
                      //inserir Row para preço + avaliações
                      Row(
                        children: [
                          Text("RS 9.99"),
                          SizedBox(width: 10), //espaço entre o preco e a avaliação
                          Text("4.5"),
                        ],
                      )
                    ],
                  ),
                  trailing: Icon(Icons.chevron_right),
                ),
              )
            ],
          ),
      );
 */

 /*Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(14),
          ),*/

//Dps de implementar o Bloc, atualizar a página de acordo com os estados
/* Fluxo esperado:
* Loading: indicador de carregamento
* Sucess: retorno com a lista de produto, use ListView e ListTile
* Failure: msg de erro caso não consiga carregar os products
*/