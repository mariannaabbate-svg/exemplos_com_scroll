import 'package:flutter/foundation.dart';

import '../data/produto_model.dart';
import '../data/service/product_service.dart';

class ProductViewModel extends ChangeNotifier {
  final ProductService _productService = ProductService();

  final int _quantidadePorPagina = 10;

  List<ProdutoModel> _todosProdutos = [];
  List<ProdutoModel> _produtosFiltrados = [];
  List<ProdutoModel> _produtosVisiveis = [];

  int _quantidadeAtual = 0;
  String _textoPesquisa = '';

  ProductViewModel() {
    carregarProdutos();
  }

  List<ProdutoModel> get produtos {
    return _produtosVisiveis;
  }

  String get textoPesquisa {
    return _textoPesquisa;
  }

  bool get temMaisProdutos {
    return _produtosVisiveis.length < _produtosFiltrados.length;
  }

  bool get listaVazia {
    return _produtosVisiveis.isEmpty;
  }

  void carregarProdutos() {
    _todosProdutos = _productService.buscarProdutos();
    _produtosFiltrados = List.from(_todosProdutos);
    _quantidadeAtual = 0;
    _produtosVisiveis = [];
    carregarMaisProdutos();
  }

  void carregarMaisProdutos() {
    if (!temMaisProdutos && _quantidadeAtual != 0) {
      return;
    }

    final int novaQuantidade = _quantidadeAtual + _quantidadePorPagina;

    if (novaQuantidade > _produtosFiltrados.length) {
      _quantidadeAtual = _produtosFiltrados.length;
    } else {
      _quantidadeAtual = novaQuantidade;
    }

    _produtosVisiveis = _produtosFiltrados.take(_quantidadeAtual).toList();

    notifyListeners();
  }

  void pesquisarProdutos(String texto) {
    _textoPesquisa = texto;

    final String textoTratado = _normalizarTexto(texto);

    if (textoTratado.isEmpty) {
      _produtosFiltrados = List.from(_todosProdutos);
    } else {
      _produtosFiltrados = _todosProdutos.where((produto) {
        final String nome = _normalizarTexto(produto.nome);
        final String categoria = _normalizarTexto(produto.categoria);

        return nome.contains(textoTratado) || categoria.contains(textoTratado);
      }).toList();
    }

    _quantidadeAtual = 0;
    _produtosVisiveis = [];
    carregarMaisProdutos();
  }

  void limparPesquisa() {
    _textoPesquisa = '';
    _produtosFiltrados = List.from(_todosProdutos);
    _quantidadeAtual = 0;
    _produtosVisiveis = [];
    carregarMaisProdutos();
  }

  String _normalizarTexto(String texto) {
    return texto
        .toLowerCase()
        .trim()
        .replaceAll('á', 'a')
        .replaceAll('à', 'a')
        .replaceAll('ã', 'a')
        .replaceAll('â', 'a')
        .replaceAll('é', 'e')
        .replaceAll('ê', 'e')
        .replaceAll('í', 'i')
        .replaceAll('ó', 'o')
        .replaceAll('ô', 'o')
        .replaceAll('õ', 'o')
        .replaceAll('ú', 'u')
        .replaceAll('ü', 'u')
        .replaceAll('ç', 'c');
  }
}