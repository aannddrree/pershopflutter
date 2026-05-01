class Produto {
  final String? id;
  final String nome;
  final String descricao;
  final String preco;
  final String categoria;

  Produto({
    this.id,
    required this.nome,
    required this.descricao,
    required this.preco,
    required this.categoria,
  });

  factory Produto.fromJson(Map<String, dynamic> json) {
    return Produto(
      id: json['id']?.toString(),
      nome: json['nome'] ?? '',
      descricao: json['descricao'] ?? '',
      preco: json['preco']?.toString() ?? '',
      categoria: json['categoria'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nome': nome,
      'descricao': descricao,
      'preco': preco,
      'categoria': categoria,
    };
  }
}
