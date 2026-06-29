class ProdutoModel {
  final int id;
  final String nome;
  final String categoria;
  final double preco;
  final int quantidade;
  final String unidade;

  ProdutoModel({
    required this.id,
    required this.nome,
    required this.categoria,
    required this.preco,
    required this.quantidade,
    required this.unidade,
  });

  factory ProdutoModel.fromMap(Map<String, dynamic> map) {
    return ProdutoModel(
      id: map['id'],
      nome: map['nome'],
      categoria: (map['categoria'] as String).replaceAll('ú', 'u'),
      preco: (map['preco'] as num).toDouble(),
      quantidade: map['quantidade'],
      unidade: map['unidade'],
    );
  }
}