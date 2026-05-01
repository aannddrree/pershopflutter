import 'package:flutter/material.dart';
import '../models/produto.dart';
import '../services/api_service.dart';

class ProdutosScreen extends StatefulWidget {
  const ProdutosScreen({super.key});

  @override
  State<ProdutosScreen> createState() => _ProdutosScreenState();
}

class _ProdutosScreenState extends State<ProdutosScreen> {
  final nomeController = TextEditingController();
  final descricaoController = TextEditingController();
  final precoController = TextEditingController();
  final categoriaController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  final apiService = ApiService();
  late Future<List<Produto>> produtosFuture;

  @override
  void initState() {
    super.initState();
    produtosFuture = apiService.listarProdutos();
  }

  void atualizarLista() {
    setState(() {
      produtosFuture = apiService.listarProdutos();
    });
  }

  Future<void> cadastrarProduto() async {
    if (!formKey.currentState!.validate()) return;

    final produto = Produto(
      nome: nomeController.text.trim(),
      descricao: descricaoController.text.trim(),
      preco: precoController.text.trim(),
      categoria: categoriaController.text.trim(),
    );

    try {
      await apiService.cadastrarProduto(produto);
      nomeController.clear();
      descricaoController.clear();
      precoController.clear();
      categoriaController.clear();
      atualizarLista();

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Produto cadastrado com sucesso!')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erro: $e')),
      );
    }
  }

  @override
  void dispose() {
    nomeController.dispose();
    descricaoController.dispose();
    precoController.dispose();
    categoriaController.dispose();
    super.dispose();
  }

  String? campoObrigatorio(String? valor) {
    if (valor == null || valor.trim().isEmpty) {
      return 'Campo obrigatório';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Produtos'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: atualizarLista,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'Cadastro de Produto',
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: nomeController,
                        validator: campoObrigatorio,
                        decoration: const InputDecoration(
                          labelText: 'Nome do produto',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: descricaoController,
                        validator: campoObrigatorio,
                        decoration: const InputDecoration(
                          labelText: 'Descrição',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: precoController,
                        validator: campoObrigatorio,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Preço',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: categoriaController,
                        validator: campoObrigatorio,
                        decoration: const InputDecoration(
                          labelText: 'Categoria',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton.icon(
                        onPressed: cadastrarProduto,
                        icon: const Icon(Icons.save),
                        label: const Text('Cadastrar Produto'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Produtos Cadastrados',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            FutureBuilder<List<Produto>>(
              future: produtosFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Card(
                    color: Colors.red.shade50,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        'Erro ao carregar produtos. Verifique a URL do MockAPI em api_service.dart.\n\n${snapshot.error}',
                      ),
                    ),
                  );
                }

                final produtos = snapshot.data ?? [];

                if (produtos.isEmpty) {
                  return const Text('Nenhum produto cadastrado.');
                }

                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: produtos.length,
                  itemBuilder: (context, index) {
                    final produto = produtos[index];
                    return Card(
                      child: ListTile(
                        leading: const Icon(Icons.pets),
                        title: Text(produto.nome),
                        subtitle: Text(
                          '${produto.descricao}\nCategoria: ${produto.categoria}',
                        ),
                        trailing: Text('R\$ ${produto.preco}'),
                        isThreeLine: true,
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
