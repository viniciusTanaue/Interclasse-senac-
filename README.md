# Interclasse Senac 2026

Sistema web para organizar os jogos do Interclasse, acompanhar a classificação e administrar as contas e denúncias do evento.

## Tecnologias

- PHP com PDO para o backend
- MySQL ou MariaDB para os dados
- HTML, CSS e JavaScript para a interface

## Estrutura do projeto

```text
.
├── assets/
│   ├── teams/                         # Logos das equipes
│   ├── logo-senac-oficial.webp        # Logo usada pelo site
│   └── regulamento-interclasse-2026.pdf
├── admin.php                          # Administração de usuários, equipes e partidas
├── dashboard.php                      # Página inicial após o login
├── db.php                              # Conexão e funções compartilhadas
├── denuncias.php                       # Registro e moderação de denúncias
├── jogos.php                           # Partidas, resultados e histórico de pontos
├── login.php                           # Autenticação
├── logout.php                          # Encerramento de sessão
├── pontuacao.php                       # Classificação e ajustes de pontos
├── regulamento.php                     # Download do regulamento
├── schema.sql                          # Banco novo / recriação de dados de demonstração
└── migrar_login.sql                    # Atualização de banco existente sem apagar partidas
```

## Requisitos

- PHP 8 ou superior com a extensão `PDO_MySQL`
- MySQL ou MariaDB
- Apache (por exemplo, pelo XAMPP) ou outro servidor compatível com PHP

## Executar localmente com XAMPP

1. Coloque esta pasta em `C:\xampp\htdocs\interclasse`.
2. Inicie Apache e MySQL no painel do XAMPP.
3. Configure a conexão em `db.php`. Por padrão, o projeto usa `localhost`, banco `interclasse_senac`, usuário `root` e senha vazia. Também aceita as variáveis de ambiente `INTERCLASSE_DB_HOST`, `INTERCLASSE_DB_NAME`, `INTERCLASSE_DB_USER`, `INTERCLASSE_DB_PASS` e `INTERCLASSE_DB_PORT`.
4. Prepare o banco seguindo uma das opções abaixo.
5. Acesse `http://localhost/interclasse/`.

### Banco novo

No phpMyAdmin, importe `schema.sql`. Esse script recria as tabelas e carrega os dados de demonstração. Faça backup antes de reimportá-lo, pois os dados existentes serão substituídos.

### Banco existente

Faça backup pelo phpMyAdmin e importe `migrar_login.sql`. A migração atualiza a autenticação e cria as estruturas ausentes sem apagar equipes, partidas ou denúncias.

As senhas incluídas são somente para contas de teste. Troque-as antes de disponibilizar uma instalação fora do ambiente local.

## Acesso pelo servidor embutido do PHP

Com o MySQL em execução e o banco configurado, abra um terminal nesta pasta e rode:

```bash
php -S localhost:8000
```

Depois acesse `http://localhost:8000/`.

> O GitHub armazena o código-fonte, mas não executa PHP nem hospeda o banco MySQL. Para acessar o site, use um servidor PHP/MySQL, como o XAMPP local ou uma hospedagem compatível.
