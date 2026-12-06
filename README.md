# Petshop São Francisco — Sistema de Gerenciamento

Projeto acadêmico desenvolvido em Java para a disciplina de Programação Orientada a Objetos (POO). O sistema permite gerenciar tutores e animais de estimação, armazenando os dados em MySQL e consultando endereços por meio da API ViaCEP.

> Aplicação de terminal, com foco em CRUD, relacionamento entre entidades, JDBC, consumo de API e organização em camadas.

## 1. Funcionalidades

### 1.1. Gerenciamento de tutores
- Cadastrar tutor (nome, CPF, telefone, e-mail e CEP).
- Listar tutores.
- Buscar tutor por ID internamente para edição.
- Atualizar dados do tutor.
- Excluir tutor, respeitando a integridade referencial.

### 1.2. Gerenciamento de animais
- Cadastrar animal (nome, espécie, raça, idade, peso e tutor responsável).
- Listar animais.
- Buscar animal por ID para edição.
- Atualizar dados do animal.
- Excluir animal.

### 1.3. Relacionamento
Um tutor pode possuir vários animais. Cada animal está associado a um tutor por meio da coluna `tutor_id`, que é uma chave estrangeira para `tutores.id`. O banco impede a exclusão de um tutor enquanto existirem animais associados.

### 1.4. API externa
A aplicação consulta a API pública ViaCEP. O usuário informa um CEP e o programa apresenta logradouro, bairro, cidade e UF. A consulta não exige chave de API.

Endpoint: `https://viacep.com.br/ws/{cep}/json/`

Documentação: https://viacep.com.br/

## 2. Tecnologias
| Tecnologia | Finalidade |
|---|---|
| Java 21 | Linguagem da aplicação |
| MySQL | Banco de dados relacional |
| JDBC | Comunicação com MySQL |
| Maven | Gerenciamento de dependências |
| MySQL Connector/J 9.3.0 | Driver JDBC |
| Gson 2.13.1 | Leitura do JSON da API |
| dotenv-java 3.2.0 | Leitura de variáveis do `.env` |
| Java HttpClient | Requisições HTTP |
| ViaCEP | Consulta de CEP |
| Git e GitHub | Versionamento |

## 3. Pré-requisitos
- JDK 21 instalado.
- MySQL Server instalado e em execução.
- Maven instalado (ou suporte Maven da IDE).
- Visual Studio Code com Extension Pack for Java, ou IntelliJ IDEA com suporte a Maven.
- Internet para consultar o ViaCEP.

Verifique no terminal:
```bash
java -version
mvn -version
```

## 4. Instalação e execução

### 4.1. Banco de dados
Abra o MySQL Workbench ou outro cliente MySQL e execute todo o conteúdo de `database.sql`.

O script cria o banco `petshop_sao_francisco` e as tabelas `tutores` e `animais`.

Para conferir:
```sql
USE petshop_sao_francisco;
SHOW TABLES;
```

### 4.2. Variáveis de ambiente
Na raiz do projeto, faça uma cópia de `.env.example` com o nome `.env`.

Windows (CMD):
```bat
copy .env.example .env
```

PowerShell:
```powershell
Copy-Item .env.example .env
```

Linux/macOS:
```bash
cp .env.example .env
```

Edite o arquivo `.env` conforme a configuração local do MySQL:
```env
DB_URL=jdbc:mysql://localhost:3306/petshop_sao_francisco?useSSL=false&serverTimezone=UTC
DB_USER=root
DB_PASSWORD=
```
Se seu usuário MySQL possuir senha, informe-a em `DB_PASSWORD`. O arquivo `.env` é ignorado pelo Git e não deve ser publicado.

### 4.3. Compilar
Na pasta raiz:
```bash
mvn clean compile
```

### 4.4. Executar
```bash
mvn exec:java
```

Também é possível abrir o projeto em uma IDE, aguardar o Maven carregar as dependências e executar `br.edu.poo.m0040.Main`.

**Importante:** o diretório de trabalho deve ser a raiz do projeto para que o arquivo `.env` seja localizado.

### 4.5. Abrir no Visual Studio Code ou IntelliJ IDEA

**Visual Studio Code**
1. Instale o JDK 21.
2. Instale a extensão **Extension Pack for Java** (o VS Code também pode sugeri-la ao abrir o projeto).
3. No VS Code, use **File > Open Folder** e selecione a pasta `Petshop-Sao-Francisco` — a pasta que contém `pom.xml`.
4. Aguarde o carregamento do Maven e das dependências. Abra `src/main/java/br/edu/poo/m0040/Main.java` e execute pelo botão **Run** ou use `mvn exec:java` no terminal integrado.

**IntelliJ IDEA**
1. Selecione **Open** e escolha o arquivo `pom.xml` ou a pasta `Petshop-Sao-Francisco`.
2. Confirme a abertura/importação como projeto Maven e aguarde o download das dependências.
3. Verifique se o Project SDK está configurado como JDK 21.
4. Abra `src/main/java/br/edu/poo/m0040/Main.java` e clique no ícone verde **Run** ao lado do método `main`.

O projeto usa Maven e Java padrão, portanto o mesmo código-fonte funciona nas duas IDEs. Não é necessário manter configurações específicas do IntelliJ no GitHub; o arquivo `pom.xml` descreve o projeto e suas dependências.

## 5. Utilização

Menu principal:
```text
========================================
          PETSHOP SÃO FRANCISCO
       Cuidando de quem você ama!
========================================
1 - Gerenciar tutores
2 - Gerenciar animais
3 - Consultar CEP (ViaCEP)
0 - Sair
```

Os menus de tutores e animais disponibilizam as quatro operações CRUD. Cadastre primeiro um tutor para depois associar animais a ele.

## 6. Estrutura do projeto
```text
Petshop-Sao-Francisco/
├── src/main/java/br/edu/poo/m0040/
│   ├── config/
│   │   └── Conexao.java
│   ├── dao/
│   │   ├── TutorDAO.java
│   │   └── AnimalDAO.java
│   ├── model/
│   │   ├── Tutor.java
│   │   └── Animal.java
│   ├── service/
│   │   └── ViaCepService.java
│   ├── util/
│   │   └── Entrada.java
│   ├── view/
│   │   └── Menu.java
│   └── Main.java
├── database.sql
├── .env.example
├── .gitignore
├── pom.xml
└── README.md
```

### Responsabilidades
- `model`: classes que representam as entidades e seus atributos.
- `dao`: comandos SQL e operações de persistência (CRUD).
- `config`: configuração e abertura da conexão JDBC.
- `service`: integração com serviço externo ViaCEP.
- `util`: leitura e validação de entradas.
- `view`: menus e interação com o usuário.
- `Main`: ponto de entrada da aplicação.

## 7. Modelo de dados

```text
TUTORES (1) ----------- (N) ANIMAIS

tutores
- id (PK)
- nome
- cpf (UNIQUE)
- telefone
- email
- cep

animais
- id (PK)
- nome
- especie
- raca
- idade
- peso
- tutor_id (FK -> tutores.id)
```

## 8. Validações e cuidados
- Nome, CPF, telefone, nome do animal e espécie são obrigatórios.
- CPF deve conter 11 números (com ou sem pontuação).
- Idade não pode ser negativa.
- Peso, quando informado, deve ser maior que zero.
- O animal só pode ser cadastrado para um tutor existente.
- O banco impede CPF duplicado e exclusão de tutor com animais associados.
- `PreparedStatement` é utilizado nas operações SQL parametrizadas.
- Conexões, comandos e resultados são fechados com `try-with-resources`.
- Credenciais ficam no `.env`, que não deve ser versionado.

## 9. Conceitos de POO aplicados
- **Abstração:** `Tutor` e `Animal` representam elementos do domínio do petshop.
- **Encapsulamento:** atributos privados acessados por getters e setters.
- **Associação:** um animal mantém o identificador do tutor responsável.
- **Modularização:** código separado em pacotes por responsabilidade.
- **Tratamento de exceções:** erros de banco e de comunicação HTTP são tratados para evitar encerramento inesperado durante as operações.

## 10. Requisitos acadêmicos
| Requisito | Implementação |
|---|---|
| CRUD de duas entidades | `TutorDAO` e `AnimalDAO` |
| Duas entidades relacionadas | Tutor 1:N Animal |
| MySQL | `database.sql` e JDBC |
| Menu para entrada de dados | Classe `Menu` com `Scanner` |
| Consumo de API externa | ViaCEP |
| Arquivo `.env` | Configurações de conexão |
| `.env.example` | Modelo de configuração |
| Maven | `pom.xml` |
| README | Este documento |
| Versionamento | Git/GitHub (realizar commits no repositório do aluno) |

## 11. Observações
- O projeto não utiliza Docker.
- É necessário executar `database.sql` antes de iniciar a aplicação.
- A consulta ao ViaCEP depende de conexão com a internet; os CRUDs locais não dependem da API.
- O projeto foi preparado para Java 21 e Connector/J 9.3.0.
- Número final da matrícula: 0040
