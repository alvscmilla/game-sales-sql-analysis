# 🎮 Análise de Dados de Jogos de 2025 com SQL

Projeto desenvolvido para praticar SQL e modelagem de banco de dados utilizando informações relacionadas a jogos, plataformas e vendas.

O projeto aborda a criação e consulta de um banco de dados relacional, permitindo analisar diferentes aspectos dos jogos, como plataformas disponíveis, gêneros, scores e quantidade de vendas.

## 💡 Problema

Dados sobre jogos podem envolver diferentes informações, como características dos títulos, plataformas disponíveis e registros de vendas. Quando essas informações não estão devidamente estruturadas e relacionadas, torna-se mais difícil realizar consultas e extrair informações relevantes.

Este projeto propõe uma estrutura de **banco de dados relacional em MySQL** para organizar essas informações e facilitar sua análise, demonstrando como a **modelagem de dados e consultas SQL podem transformar dados estruturados em informações úteis para análise e tomada de decisão**.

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


