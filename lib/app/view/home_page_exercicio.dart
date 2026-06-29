import 'package:flutter/material.dart';

import 'product_viewmodel.dart';

class HomePageExercicio extends StatefulWidget {
  const HomePageExercicio({super.key});

  @override
  State<HomePageExercicio> createState() => _HomePageExercicioState();
}

class _HomePageExercicioState extends State<HomePageExercicio> {
  final ProductViewModel viewModel = ProductViewModel();
  final TextEditingController pesquisaController = TextEditingController();
  final ScrollController scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    scrollController.addListener(() {
      if (!scrollController.hasClients) {
        return;
      }

      final bool chegouPertoDoFinal =
          scrollController.position.pixels >=
          scrollController.position.maxScrollExtent - 80;

      if (chegouPertoDoFinal && viewModel.temMaisProdutos) {
        viewModel.carregarMaisProdutos();
      }
    });
  }

  @override
  void dispose() {
    pesquisaController.dispose();
    scrollController.dispose();
    viewModel.dispose();
    super.dispose();
  }

  IconData _buscarIconePorCategoria(String categoria) {
    if (categoria == 'Hortifruti') {
      return Icons.eco;
    }

    if (categoria == 'Mercearia') {
      return Icons.shopping_basket;
    }

    if (categoria == 'Laticínios') {
      return Icons.local_drink;
    }

    if (categoria == 'Açougue') {
      return Icons.restaurant;
    }

    if (categoria == 'Bebidas') {
      return Icons.local_bar;
    }

    if (categoria == 'Higiene') {
      return Icons.spa;
    }

    if (categoria == 'Limpeza') {
      return Icons.cleaning_services;
    }

    return Icons.shopping_cart;
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: viewModel,
      builder: (context, child) {
        return Scaffold(
          backgroundColor: const Color(0xFFF4F7F9),
          appBar: AppBar(
            backgroundColor: const Color(0xFF0D47A1),
            foregroundColor: Colors.white,
            elevation: 0,
            centerTitle: true,
            title: const Text(
              'Produtos',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          body: Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
            child: Column(
              children: [
                SizedBox(
                  height: 46,
                  child: TextField(
                    controller: pesquisaController,
                    style: const TextStyle(
                      fontSize: 14,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Pesquisar por nome ou categoria',
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      prefixIcon: const Icon(
                        Icons.search,
                        size: 22,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(2),
                        borderSide: const BorderSide(
                          color: Color(0xFF6A4C93),
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(2),
                        borderSide: const BorderSide(
                          color: Color(0xFF6A4C93),
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(2),
                        borderSide: const BorderSide(
                          color: Color(0xFF6A4C93),
                          width: 1.5,
                        ),
                      ),
                    ),
                    onChanged: (texto) {
                      viewModel.pesquisarProdutos(texto);
                      setState(() {});
                    },
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  height: 42,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0D47A1),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    onPressed: () {
                      pesquisaController.clear();
                      viewModel.limparPesquisa();
                      setState(() {});
                    },
                    child: const Text(
                      'Limpar',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: viewModel.listaVazia
                      ? const Center(
                          child: Text(
                            'Nenhum produto encontrado.',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.black54,
                            ),
                          ),
                        )
                      : ListView.builder(
                          controller: scrollController,
                          keyboardDismissBehavior:
                              ScrollViewKeyboardDismissBehavior.onDrag,
                          itemCount: viewModel.produtos.length,
                          itemBuilder: (context, index) {
                            final produto = viewModel.produtos[index];

                            return Card(
                              elevation: 1,
                              color: const Color(0xFFF9FAFB),
                              margin: const EdgeInsets.symmetric(
                                vertical: 4,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: ListTile(
                                dense: true,
                                minVerticalPadding: 8,
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                leading: CircleAvatar(
                                  radius: 22,
                                  backgroundColor: const Color(0xFFE3F2FD),
                                  child: Icon(
                                    _buscarIconePorCategoria(produto.categoria),
                                    color: const Color(0xFF0D47A1),
                                    size: 24,
                                  ),
                                ),
                                title: Text(
                                  produto.nome,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                subtitle: Text(
                                  produto.categoria,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: Colors.black54,
                                  ),
                                ),
                                trailing: Text(
                                  'R\$ ${produto.preco.toStringAsFixed(2).replaceAll('.', ',')}',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Color(0xFF2EAD4F),
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}