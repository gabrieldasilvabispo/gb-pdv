# GB-PDV

Sistema de ponto de venda (PDV) e controle de estoque desenvolvido em Java Swing com banco de dados MySQL. Projeto feito em aula no curso Técnico em Informática do Senac Tatuapé.

## Funcionalidades

- Cadastro, busca, edição e exclusão (CRUD) de **fornecedores**, **produtos** e **clientes**
- Busca de produto pelo **código de barras** (tecla Enter no campo) ou pela **descrição**
- Dashboard na tela principal com total de produtos, produtos com estoque baixo e produtos sem estoque
- Relatório de produtos em **PDF**
- Validação dos campos na digitação (tamanho máximo e tipo de dado)

## Telas

| Tela principal | Clientes | Fornecedores |
|---|---|---|
| ![Tela principal](docs/Main.png) | ![Clientes](docs/frmCliente.png) | ![Fornecedores](docs/frmFornecedor.png) |

| Produtos |
|---|
| ![Produtos](docs/frmProduto.png) |

## Tecnologias

- Java 17 com Swing
- [FlatLaf 3.7.2](https://www.formdev.com/flatlaf/) (tema visual)
- MySQL 8.4 com MySQL Connector/J 8.4.0 (JDBC)
- OpenPDF 2.2.5 (relatório em PDF)

## Arquitetura

O projeto segue o padrão MVC:

| Pacote | Conteúdo |
|---|---|
| `model` | Classes `Fornecedor`, `Produto` e `Cliente` |
| `controller` | Classes que executam o SQL com `PreparedStatement` |
| `view` | Telas Swing: `Main`, `frmFonecedor`, `frmProduto`, `frmCliente` e `Sobre` |
| `database` | Classe `Database`, que abre a conexão com o MySQL |
| `utils` | Classe `Validador`, que limita os campos na digitação |

## Estrutura do repositório

```
gb-pdv/
├── lib/          bibliotecas (.jar)
├── src/          código-fonte e ícones (src/img)
├── sql/          script do banco de dados
└── .gitignore
```

## Requisitos

- JDK 17 ou superior
- MySQL 8.4
- Eclipse IDE (ou outra IDE Java)

## Banco de dados

1. Abra `sql/script_gbpdv.sql` no MySQL Workbench.
2. Execute o script inteiro (`Ctrl + Shift + Enter`).
3. Confirme que o banco `gbpdv` foi criado, com as tabelas `fornecedores`, `produtos` e `clientes`.

## Como executar

1. Clone o repositório:
   ```
   git clone https://github.com/gabrieldasilvabispo/gb-pdv.git
   ```
2. No Eclipse, importe o projeto: *File → Import → General → Existing Projects into Workspace* e selecione a pasta `gb-pdv`.
3. Adicione os `.jar` da pasta `lib/` ao Build Path: botão direito em cada `.jar` → *Build Path* → *Add to Build Path*.
4. Confira a conexão em `src/database/Database.java`. Os valores padrão são de laboratório (URL `jdbc:mysql://localhost/gbpdv`, usuário `root`, senha vazia, como no XAMPP). Ajuste se o seu MySQL for diferente.
5. Execute `src/view/Main.java` (`Ctrl + F11`).

## Pendências

- Nas operações de **editar** e **excluir** de produtos, fornecedores e clientes, a tela mostra sucesso mesmo quando o banco recusa a alteração (por exemplo, código de barras já cadastrado). Esses métodos ainda devolvem `void`.
- O botão **Limpar** de produtos não apaga o ID carregado.
- A busca por nome de fornecedor e de cliente traz apenas o primeiro resultado.
- Usuário e senha do banco estão no código. Isso é aceitável apenas em ambiente de estudo.

## Autor

Gabriel Bispo, aluno do curso Técnico em Informática, Senac Tatuapé.

## Licença

Este projeto está sob a licença MIT. Veja o arquivo [LICENSE](LICENSE).
