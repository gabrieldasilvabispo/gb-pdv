# GB-PDV

Sistema de ponto de venda (PDV) e controle de estoque desenvolvido em Java Swing com banco de dados MySQL. Projeto acadêmico do curso Técnico em Informática, Senac Tatuapé.

## Funcionalidades

- Cadastro, busca, edição e exclusão de **fornecedores**, **produtos** e **clientes** (CRUD).
- Busca de produto pelo **código de barras** (tecla Enter no campo) ou pela **descrição**.
- Dashboard na tela principal com total de produtos, produtos com estoque baixo e produtos sem estoque.
- Relatório de produtos em **PDF**.
- Validação dos campos na digitação (tamanho máximo e tipo de dado).

## Telas

| Tela principal | Clientes | Fornecedores |
|---|---|---|
| ![Main](docs/Main.png) | ![Clientes](docs/frmCliente.png) | ![Fornecedores](docs/frmFornecedor.png) |

## Tecnologias

- Java (Swing), com o tema visual FlatLaf
- MySQL 8.4, acessado por JDBC (Connector/J 8.4.0)
- OpenPDF, para o relatório em PDF

## Arquitetura

O projeto segue o padrão MVC:

| Pacote | Conteúdo |
|---|---|
| `model` | Classes `Fornecedor`, `Produto` e `Cliente` |
| `controller` | Classes que executam o SQL com `PreparedStatement` |
| `view` | Telas Swing (`Main`, `frmFonecedor`, `frmProduto`, `frmCliente`, `Sobre`) |
| `database` | Classe `Database`, que abre a conexão com o MySQL |
| `utils` | Classe `Validador`, que limita os campos na digitação |

## Requisitos

- JDK [CONFIRMAR: versão] ou superior. O código usa text blocks, então o mínimo é Java 15.
- MySQL 8.4
- Eclipse IDE (ou outra IDE Java)
- Bibliotecas na pasta `lib/`:
  - `mysql-connector-j-8.4.0.jar`
  - `[CONFIRMAR: nome do flatlaf.jar]`
  - `[CONFIRMAR: nome do openpdf.jar]`

## Banco de dados

1. Abra `sql/script_gbpdv.sql` no MySQL Workbench.
2. Execute o script inteiro (`Ctrl + Shift + Enter`).
3. Confirme que as tabelas `fornecedores`, `produtos` e `clientes` foram criadas no banco `gbpdv`.

## Como executar

1. Clone o repositório:
