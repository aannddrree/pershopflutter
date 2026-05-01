import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/produto.dart';

class ApiService {
  // Troque pela URL do seu MockAPI.
  static const String baseUrl = 'https://69c5cd2bf272266f3eab8bca.mockapi.io/produtos';

  Future<List<Produto>> listarProdutos() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final List dados = jsonDecode(response.body);
      return dados.map((item) => Produto.fromJson(item)).toList();
    }

    throw Exception('Erro ao listar produtos');
  }

  Future<void> cadastrarProduto(Produto produto) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(produto.toJson()),
    );

    if (response.statusCode != 201) {
      throw Exception('Erro ao cadastrar produto');
    }
  }
}
