# Exemplos com Scroll - Produtos MVVM

Projeto desenvolvido em Flutter para praticar listagem de produtos com rolagem, lazy loading, pesquisa e organização em camadas usando MVVM.

## Objetivo do exercício

O projeto atende aos seguintes requisitos:

* Transformar dados em entidade;
* Passar dados pelas camadas usando MVVM;
* Mostrar produtos na tela usando `ListTile`;
* Exibir nome, preço em formato brasileiro e categoria;
* Usar lazy loading;
* Adicionar barra de pesquisa;
* Filtrar produtos por nome ou categoria;
* Adicionar botão de limpar pesquisa;
* Resetar a lista ao limpar o filtro.

## Tecnologias utilizadas

* Flutter
* Dart
* Material Design
* MVVM
* ListView.builder
* ScrollController
* ChangeNotifier
* TextEditingController

## Estrutura principal

```text
lib
├── app
│   ├── data
│   │   ├── produto_model.dart
│   │   └── service
│   │       └── product_service.dart
│   └── view
│       ├── home_page_exercicio.dart
│       └── product_viewmodel.dart
├── exemplos_de_scroll
│   ├── home_page_infinite_scroll.dart
│   └── home_page_slivers.dart
└── main.dart
```

## Camadas do projeto

### Model

Arquivo:

```text
lib/app/data/produto_model.dart
```

Responsável por representar a entidade `ProdutoModel`.

A entidade possui os atributos:

* id
* nome
* categoria
* preco
* quantidade
* unidade

### Service

Arquivo:

```text
lib/app/data/service/product_service.dart
```

Responsável por simular o retorno dos produtos em formato JSON e converter os dados para uma lista de objetos `ProdutoModel`.

### ViewModel

Arquivo:

```text
lib/app/view/product_viewmodel.dart
```

Responsável por controlar a regra de apresentação da tela:

* carregar os produtos;
* controlar a lista visível;
* aplicar filtro por nome ou categoria;
* limpar pesquisa;
* carregar mais produtos com lazy loading.

### View

Arquivo:

```text
lib/app/view/home_page_exercicio.dart
```

Responsável pela interface visual do exercício.

A tela contém:

* AppBar com título Produtos;
* campo de pesquisa;
* botão Limpar;
* lista de produtos com `ListTile`;
* ícone por categoria;
* nome do produto;
* categoria;
* preço em reais.

## Funcionalidades implementadas

### Listagem de produtos

Os produtos são exibidos usando `ListView.builder`, garantindo melhor performance para listas maiores.

### Lazy loading

A lista começa carregando uma quantidade inicial de produtos. Conforme o usuário rola a tela, novos produtos são adicionados à lista visível.

### Pesquisa

A pesquisa filtra produtos pelos campos:

* nome
* categoria

A busca também trata diferenças de acentuação, permitindo pesquisar por exemplo:

```text
hortifruti
```

mesmo que o dado original venha como:

```text
Hortifrúti
```

### Botão limpar

O botão `Limpar` remove o texto digitado no campo de pesquisa e restaura a lista original de produtos.

## Como executar o projeto

Clone o repositório:

```bash
git clone https://github.com/mariannaabbate-svg/exemplos_com_scroll.git
```

Entre na pasta do projeto:

```bash
cd exemplos_com_scroll
```

Instale as dependências:

```bash
flutter pub get
```

Analise o projeto:

```bash
flutter analyze
```

Execute no emulador:

```bash
flutter run
```

Caso precise rodar diretamente no emulador Android:

```bash
flutter run -d emulator-5554 --disable-dds
```

## Branch de desenvolvimento

A implementação foi feita na branch:

```text
feat/produtos-mvvm
```

## Status

Projeto concluído com:

```text
No issues found!
```
