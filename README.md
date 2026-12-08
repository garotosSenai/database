# Destiny

## Sobre o Projeto

O Destiny é um projeto de banco de dados desenvolvido em MySQL, com o objetivo de estruturar uma plataforma de relacionamentos e conexões entre usuários.

O banco foi modelado para armazenar informações pessoais, perfis, preferências, interações, conversas e recursos de segurança.

## Tecnologias Utilizadas

- MySQL
- MySQL Workbench
- SQL

## Estrutura do Banco de Dados

O banco de dados é composto pelas seguintes tabelas:

| Tabela | Descrição |
|---|---|
| Usuario | Armazena os dados de cadastro e acesso dos usuários. |
| Perfil | Contém informações pessoais, características e dados do perfil. |
| Hobby | Registra hobbies e interesses. |
| Denuncia | Armazena denúncias realizadas entre usuários. |
| Bloqueio | Registra bloqueios entre usuários. |
| Matches | Armazena conexões entre dois usuários. |
| Mensagem | Registra mensagens enviadas nas conversas. |
| Foto | Armazena os endereços das fotos dos usuários. |
| Preferencia_Genero | Define os gêneros considerados nas preferências. |
| Preferencia_Busca | Armazena critérios de busca e preferências. |
| Interacao | Registra interações entre usuários. |

## Relacionamentos

O banco utiliza chaves primárias e estrangeiras para relacionar as tabelas e manter a integridade dos dados.

Os principais relacionamentos incluem:

- Usuario e Perfil;
- Usuario e Foto;
- Usuario e Denuncia;
- Usuario e Bloqueio;
- Usuario e Matches;
- Matches e Mensagem;
- Usuario e Preferencia_Busca;
- Usuario e Interacao;
- Hobby e Perfil.

## Arquivos do Projeto

- `destiny.sql`: Script de criação do banco de dados e das tabelas.
- `diagrama_destiny.mwb`: Diagrama do modelo do banco desenvolvido no MySQL Workbench.
- `README.md`: Documentação do projeto.

## Como Executar

1. Abra o MySQL Workbench.
2. Conecte-se ao servidor MySQL.
3. Abra o arquivo `destiny.sql`.
4. Execute o script para criar o banco e suas tabelas.
5. Confira a estrutura criada no schema `destiny`.

## Objetivo

O objetivo do projeto é aplicar conceitos de modelagem de banco de dados, criação de tabelas, relacionamentos, chaves primárias e estrangeiras, além da organização e integridade das informações.
