CREATE DATABASE IF NOT EXISTS sorveteria;
USE sorveteria;

-- 1. CLIENTES
CREATE TABLE IF NOT EXISTS clientes (
  id INTEGER PRIMARY KEY,
  nome VARCHAR(250) NOT NULL,
  telefone VARCHAR(20),
  email VARCHAR(110),
  criado_em VARCHAR(255) NOT NULL
);

-- 2. SABORES
CREATE TABLE IF NOT EXISTS sabores (
  id INTEGER PRIMARY KEY,
  nome VARCHAR(255) NOT NULL,
  preco INT NOT NULL,
  em_estoque INTEGER NOT NULL
);

-- 3. PEDIDOS
CREATE TABLE IF NOT EXISTS pedidos (
  id INTEGER PRIMARY KEY,
  cliente_id INTEGER NOT NULL,
  data_pedido VARCHAR(15) NOT NULL,
  total REAL NOT NULL,
  forma_pagamento VARCHAR(50) NOT NULL,
  FOREIGN KEY (cliente_id) REFERENCES clientes(id)
);

-- 4. ITENS DO PEDIDO
CREATE TABLE IF NOT EXISTS itens_pedido (
  id INTEGER PRIMARY KEY,
  pedido_id INTEGER NOT NULL,
  sabor_id INTEGER NOT NULL,
  quantidade INTEGER NOT NULL,
  preco_unitario REAL NOT NULL,
  FOREIGN KEY (pedido_id) REFERENCES pedidos(id),
  FOREIGN KEY (sabor_id) REFERENCES sabores(id)
);
