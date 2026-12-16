//Lista de produtos usando a entidade Product
//método p/ retornar todos produtos cadastrados no repository
import '../../domain/entities/product.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

//função/método apenas para transformar o json em objeto Product, em vez de ficar repetindo bloco de codigo

class ProductRepository {
  //BD
  //void adiciona(Product produto) => produtos.add(produto);
  
  Future<List<Product>> all() async { //método p/ retornar todos produtos cadastrados no repository
    final Uri uri = Uri.parse('https://dummyjson.com/products');
    final http.Response response = await http.get(uri);

    final List<Product> produtos = [];
    if (response.statusCode == 200){
      final Map productsAsMap = jsonDecode(response.body);

      for (Map prod in productsAsMap['products']){
        Product p = Product(
          id: prod['id'],
          nome: prod['title'],
          preco: prod['price'],
          categoria: prod['category'],
          avaliacao: prod['rating'],
          URLimg: prod['thumbnail'],         
        );

        produtos.add(p);
      }
    } else{
      throw Exception();
    }

    return produtos;
  }

  Future<List<Product>> search({required String text}) async { //método p/ retornar todos produtos cadastrados no repository
    final Uri uri = Uri.parse('https://dummyjson.com/products/search?q=$text');
    final http.Response response = await http.get(uri);

    final List<Product> produtos = [];
    if (response.statusCode == 200){
      final Map productsAsMap = jsonDecode(response.body);

      for (Map prod in productsAsMap['products']){
        Product p = Product(
          id: prod['id'],
          nome: prod['title'],
          preco: prod['price'],
          categoria: prod['category'],
          avaliacao: prod['rating'],
          URLimg: prod['thumbnail'],         
        );

        produtos.add(p);
      }
    } else{
      throw Exception();
    }

    return produtos;
  }

}
//não ter internet
//não vir conexão com o servidor
//os tipos estarem errados
