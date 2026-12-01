# 🚗 Locadora de Veículos – Banco de Dados SQL

Projeto de banco de dados relacional para uma **locadora de veículos**, desenvolvido em **PostgreSQL**. O banco organiza **marcas**, **categorias** e **veículos**, aplicando **chaves primárias** e **chaves estrangeiras** para garantir integridade e permitir consultas com `JOIN`.

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-14%2B-blue)
![SQL](https://img.shields.io/badge/SQL-DDL%20%7C%20DML%20%7C%20DQL-lightgrey)

## 📋 Índice
- [Sobre o projeto](#-sobre-o-projeto)
- [Modelo de dados](#-modelo-de-dados)
- [Chave Primária](#-chave-primária)
- [Chave Estrangeira](#-chave-estrangeira)
- [Como os relacionamentos foram usados](#-como-os-relacionamentos-foram-usados)
- [Estrutura do banco](#-estrutura-do-banco)
- [Inserção de dados](#-inserção-de-dados)
- [Consultas SQL](#-consultas-sql)
- [Integridade referencial na prática](#-integridade-referencial-na-prática)
- [Como executar](#-como-executar)
- [Conclusão](#-conclusão)

---

## 🚀 Sobre o projeto

Este projeto implementa o banco de dados de uma locadora de veículos. Cada veículo pertence a **uma marca** (Toyota, Honda, Volkswagen…) e a **uma categoria** (Sedan, SUV, Hatchback). O objetivo é demonstrar, na prática:

- Criação de tabelas com **chaves primárias** e **chaves estrangeiras**;
- Inserção de dados respeitando os relacionamentos;
- Consultas com `JOIN`, filtros, agregações e operações de atualização/exclusão;
- Comportamento da **integridade referencial** ao tentar excluir registros pais.

---

## 🗂️ Modelo de dados

O banco é composto por **três tabelas**:

| Tabela | Função |
|---|---|
| `marcas` | Armazena as fabricantes dos veículos |
| `categorias` | Armazena os tipos de veículo |
| `veiculos` | Armazena os carros, relacionando cada um a uma marca e a uma categoria |

O relacionamento é **1:N** em dois pontos:

- **`marcas` 1:N `veiculos`** — uma marca pode ter vários veículos; cada veículo tem uma única marca.
- **`categorias` 1:N `veiculos`** — uma categoria pode ter vários veículos; cada veículo tem uma única categoria.

```text
marcas (1) ────< (N) veiculos (N) >──── (1) categorias
