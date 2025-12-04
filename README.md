## 🎬 Sistema de Banco de Dados para Locadora de Filmes
Trabalho Final — Disciplina de Banco de Dados

Curso: Desenvolvimento de Sistemas

Alunos: Bruno Sartori e Symon Cazarotto

## 📌 Descrição Geral do Projeto

Este projeto consiste no desenvolvimento de um banco de dados relacional para uma locadora de filmes, contemplando cadastro de clientes, filmes, diretores, gêneros e os registros de aluguel.
O objetivo é demonstrar a construção de tabelas, modelagem de relacionamentos, inserção de dados reais e execução de consultas SQL avançadas utilizando joins, group by, count, filtros, agrupamentos condicionais, entre outras funcionalidades.

## 🏛️ Estrutura do Banco de Dados

O banco foi modelado com 6 entidades principais:

## 1. genero

Armazena os gêneros dos filmes.
Atributos principais:

id (PK)

nome

## 2. filme

Contém os filmes cadastrados. Cada filme pertence a um gênero.
Atributos:

id (PK)

titulo

ano

id_genero (FK → genero)

## 3. diretor

Lista dos diretores cadastrados.
Atributos:

id (PK)

nome

nacionalidade

## 4. filme_diretor

Tabela de relacionamento N:N entre filmes e diretores.
Atributos:

id

id_filme (FK)

id_diretor (FK)

## 5. cliente

Armazena os dados dos clientes da locadora.
Atributos:

id (PK)

nome

email

telefone

## 6. aluguel

Registros de aluguel de filmes pelos clientes.
Atributos:

id (PK)

id_filme (FK)

id_cliente (FK)

data_retirada

data_devolucao

valor

status (Devolvido / Alugado / Atrasado)

## 🔗 Modelo Relacional (Visão Geral)

1 gênero → N filmes

1 diretor → N filmes (via tabela intermediária)

1 cliente → N aluguéis

1 filme → N aluguéis

Representação simplificada:
```
genero (1) ---- (N) filme
filme (N) ---- (N) diretor  [via filme_diretor]
cliente (1) ---- (N) aluguel
filme (1) ---- (N) aluguel
```

## 🧪 Conjunto de Dados

O banco foi preenchido com:

📌 5 gêneros

📌 5 filmes

📌 5 diretores

📌 relações 1:1 entre filmes e diretores para simplificação

📌 clientes com dados reais de teste

📌 alugueis múltiplos com datas variadas

📌 Diferentes status para testar filtros (Devolvido, Atrasado, Alugado)


## 📊 Consultas SQL Desenvolvidas

A seguir está a descrição das 8 consultas obrigatórias produzidas no trabalho.

## 1️⃣ Listar filmes que estão atualmente alugados

Busca filmes onde o status é "Alugado", retornando cliente, filme e status.

## 2️⃣ Quantidade de filmes dirigidos por cada diretor

Mostra o nome do diretor e a quantidade de filmes associados a ele, ordenando do maior para o menor.

## 3️⃣ Histórico de filmes alugados por um cliente específico

Filtro pelo id do cliente, retornando título, cliente, datas e status.

## 4️⃣ Filmes mais alugados após uma data específica

Conta quantas vezes cada filme foi alugado a partir de 01/09/2024.

## 5️⃣ Clientes que alugaram mais de 5 filmes

Filtra clientes com mais de 5 aluguéis no período especificado.

## 6️⃣ Diretores com mais de 3 filmes devolvidos

Agrupa por diretor e conta quantos filmes sob sua direção foram devolvidos.

## 7️⃣ Filmes com mais de um diretor

Exibe filmes que possuem dois ou mais diretores cadastrados.

## 8️⃣ Clientes com filmes alugados no momento

Retorna somente clientes que possuem aluguel ativo (status = 'Alugado').

## 🧾 Observações Importantes

O banco de dados utiliza chaves estrangeiras, garantindo integridade referencial.

As consultas demonstram uso de:

INNER JOIN

LEFT JOIN

GROUP BY

HAVING

ORDER BY

Filtros por data e status

Dados foram adicionados para permitir testes completos e realistas.

## 🎯 Conclusão

Este trabalho demonstra domínio de:

✔️ Modelagem relacional

✔️ Criação de tabelas com relacionamentos

✔️ Manipulação e inserção de dados

✔️ Consultas SQL intermediárias e avançadas

✔️ Aplicação de integridade referencial
