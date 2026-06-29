# Exemplos com Scroll - Produtos MVVM

Projeto desenvolvido em Flutter para praticar listagem de produtos com rolagem, lazy loading, pesquisa e organização em camadas usando MVVM.

## Demonstração

Assista abaixo uma demonstração do projeto em execução:

[Ver vídeo de demonstração](assets/demo/produtos_mvvm.mp4)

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

* `id`
* `nome`
* `categoria`
* `preco`
* `quantidade`
* `unidade`

### Service

Arquivo:

```text
lib/app/data/service/product_service.dart
```

Responsável por simular o retorno dos produtos em formato JSON.

Também é responsável por converter os dados recebidos em uma lista de objetos `ProdutoModel`.

### ViewModel

Arquivo:

```text
lib/app/view/product_viewmodel.dart
```

Responsável por controlar a regra de apresentação da tela.

Funções principais:

* Carregar os produtos;
* Controlar a lista visível;
* Aplicar filtro por nome ou categoria;
* Limpar a pesquisa;
* Carregar mais produtos usando lazy loading;
* Notificar a tela quando houver alteração nos dados.

### View

Arquivo:

```text
lib/app/view/home_page_exercicio.dart
```

Responsável pela interface visual do exercício.

A tela contém:

* AppBar com título `Produtos`;
* Campo de pesquisa;
* Botão `Limpar`;
* Lista de produtos usando `ListTile`;
* Ícone por categoria;
* Nome do produto;
* Categoria;
* Preço em reais.

## Funcionalidades implementadas

### Listagem de produtos

Os produtos são exibidos usando `ListView.builder`, que é indicado para listas com muitos itens, pois constrói os elementos conforme a necessidade da tela.

### Lazy loading

A lista começa exibindo uma quantidade inicial de produtos.

Quando o usuário rola a tela e chega próximo ao final, novos produtos são carregados automaticamente.

### Pesquisa

A pesquisa filtra produtos pelos campos:

* `nome`
* `categoria`

A busca também trata diferenças de acentuação.

Exemplo:

```text
hortifruti
```

pode encontrar produtos da categoria:

```text
Hortifruti
```

### Botão limpar

O botão `Limpar` remove o texto digitado no campo de pesquisa e restaura a lista original de produtos.

### Preço em formato brasileiro

Os preços são exibidos no formato:

```text
R$ 5,99
```

## Fluxo MVVM aplicado

O projeto segue o seguinte fluxo:

```text
ProductService
        ↓
ProdutoModel
        ↓
ProductViewModel
        ↓
HomePageExercicio
```

Explicação do fluxo:

1. O `ProductService` simula a fonte de dados.
2. O `ProdutoModel` transforma os dados em entidade.
3. O `ProductViewModel` prepara e controla os dados da tela.
4. A `HomePageExercicio` exibe as informações para o usuário.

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

Execute o projeto:

```bash
flutter run
```

Caso precise rodar diretamente no emulador Android:

```bash
flutter run -d emulator-5554 --disable-dds
```

## Branch de desenvolvimento

A implementação foi desenvolvida inicialmente na branch:

```text
feat/produtos-mvvm
```

Depois, as alterações foram enviadas para a branch principal:

```text
main
```

## Status do projeto

Projeto concluído e validado com:

```text
No issues found!
```

## Repositório

```text
https://github.com/mariannaabbate-svg/exemplos_com_scroll
```
