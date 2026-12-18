//Tela com as configurações da página de detalhes do produto
import 'package:flutter/material.dart';

/** 
Criar Tela para detalhe do Produto com Avaliações
Classe Base:
  ProductDetails
    * Bloc
    * Page
    * state
*/

class ProductDetailPage extends StatelessWidget {
  const ProductDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(56), 
        child: AppBar(
          title: const Text("Detalhes dos Produtos", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),),
          toolbarHeight: 60, //altura da toolbar
          backgroundColor: const Color.fromARGB(255, 255, 154, 159),
          leading: IconButton(
            onPressed: () { },
            icon: Icon(Icons.details),
          ),
        )
      ),

      body: 
    );
  }

}

/**
  Na tela de detalhes do produto vai ser 'dividida' no meio:
  * a parte de cima vai ter como título Detalhes do Produto:
    com os seguintes atributos:
    - Título do Produto
    - Descrição do Produto
    - Preço do Produto
    - Percentual de Desconto do Produto
    - Informações de Garantia do Produto
    - Status de Disponibilidade do Produto
    - Marca do Produto
    - Dimensões 
  * a parte de baixo vai ter como título Avaliações do Produto:
    com os seguintes atributos:
    - Nome do Usuário
    - Avaliação do Produto (em estrelas)
    - Comentário do Usuário
 */