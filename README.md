# Atividade04_MySQL
Atividade 04 - Sistema de gerenciamento do acervo da Biblioteca Universitária Nacional
# 📚 Sistema de Biblioteca — Modelo Lógico & Scripts SQL

Este repositório contém o **modelo lógico completo**, scripts SQL de criação, povoamento, consultas, operações de atualização e remoção, além de um **script unificado** para importação no SQLDBM.

---

## 🧱 Modelo Conceitual e Lógico

O banco de dados representa um sistema de biblioteca incluindo:

- Usuários  
- Funcionários  
- Obras  
- Exemplares  
- Autores  
- Editoras  
- Reservas  
- Empréstimos  
- Multas  

Com relacionamentos 1:N, N:N e regras normalizadas até **3FN**.

---

# ▶️ Como Executar os Scripts

## 1️⃣ Criar o banco e executar as tabelas

No MySQL/MariaDB:

```sql
SOURCE sql/01_create_tables.sql;

