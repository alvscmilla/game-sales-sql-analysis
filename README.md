# game-sales-sql-analysis
Projeto de análise de dados de jogos e vendas utilizando banco de dados relacional, SQL e MySQL

# 🎮 Análise de Dados de Jogos com SQL

Projeto desenvolvido para praticar **SQL e banco de dados relacionais**, utilizando dados de jogos, plataformas e vendas.

## 💡 Problema

Informações sobre jogos, plataformas e vendas podem estar distribuídas em diferentes fontes, dificultando a organização, consulta e comparação desses dados.

O projeto propõe a criação de um **banco de dados relacional em MySQL** capaz de centralizar essas informações e permitir análises por meio de consultas SQL.

## 📊 Dados e Score

Os dados utilizados no projeto reúnem informações sobre jogos, plataformas e vendas.

Para obter um **score único para cada jogo**, foram considerados os scores disponibilizados pelo **Metacritic** e pelo **OpenCritic**. Quando disponíveis, os dois valores foram utilizados para calcular uma média, criando um score consolidado para ser utilizado nas análises.

## 🗄️ Estrutura do Banco

O banco é composto por quatro tabelas principais:

* **Jogos** — informações dos jogos, incluindo gênero, score e data de lançamento.
* **Plataforma** — plataformas disponíveis.
* **JogoPlataforma** — relacionamento entre jogos e plataformas.
* **Vendas** — registros de vendas por jogo e plataforma.

Os relacionamentos entre essas tabelas permitem consultar informações como vendas por jogo, plataforma ou gênero, além de comparar diferentes características dos jogos.

## 🛠️ Tecnologias

* **MySQL**
* **SQL**
* **MySQL Workbench**

## 🎯 Objetivo

Desenvolver conhecimentos em **modelagem de dados, relacionamentos entre tabelas e consultas SQL**, utilizando dados de jogos para praticar técnicas de organização, agregação e análise de dados.

---

**Projeto acadêmico — Ciência da Computação**
