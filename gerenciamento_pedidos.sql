-- ========================================
-- SISTEMA DE GERENCIAMENTO DE PEDIDOS
-- Script de Criação de Tabelas
-- ========================================

-- Tabela: Categoria
-- Armazena as categorias dos produtos
CREATE TABLE Categoria (
    id_categoria INTEGER PRIMARY KEY AUTO_INCREMENT,
    descricao_categoria VARCHAR(100) NOT NULL
);

-- Tabela: UF
-- Armazena os estados (Unidades Federativas)
CREATE TABLE UF (
    id_uf INTEGER PRIMARY KEY AUTO_INCREMENT,
    sigla CHAR(2) NOT NULL UNIQUE,
    descricao_uf VARCHAR(50) NOT NULL
);

-- Tabela: Cidade
-- Armazena as cidades vinculadas aos estados
CREATE TABLE Cidade (
    id_cidade INTEGER PRIMARY KEY AUTO_INCREMENT,
    id_uf INTEGER NOT NULL,
    descricao_cidade VARCHAR(100) NOT NULL,
    CONSTRAINT fk_cidade_uf FOREIGN KEY (id_uf) 
        REFERENCES UF(id_uf)
);

-- Tabela: Produtos
-- Armazena os produtos disponíveis na loja
CREATE TABLE Produtos (
    id_produto INTEGER PRIMARY KEY AUTO_INCREMENT,
    descricao_produto VARCHAR(200) NOT NULL,
    id_categoria INTEGER NOT NULL,
    preco_unitario DECIMAL(10, 2) NOT NULL,
    quantidade_estoque INTEGER NOT NULL DEFAULT 0,
    observacoes_produto TEXT,
    CONSTRAINT fk_produtos_categoria FOREIGN KEY (id_categoria) 
        REFERENCES Categoria(id_categoria)
);

-- Tabela: Clientes
-- Armazena os dados dos clientes
CREATE TABLE Clientes (
    id_cliente INTEGER PRIMARY KEY AUTO_INCREMENT,
    nome_completo VARCHAR(150) NOT NULL,
    cpf_cnpj VARCHAR(18) NOT NULL UNIQUE,
    telefone VARCHAR(20),
    email VARCHAR(100),
    endereco VARCHAR(200),
    id_uf INTEGER NOT NULL,
    id_cidade INTEGER NOT NULL,
    cep VARCHAR(10),
    CONSTRAINT fk_clientes_uf FOREIGN KEY (id_uf) 
        REFERENCES UF(id_uf),
    CONSTRAINT fk_clientes_cidade FOREIGN KEY (id_cidade) 
        REFERENCES Cidade(id_cidade)
);

-- Tabela: Pedidos
-- Armazena os pedidos realizados pelos clientes
CREATE TABLE Pedidos (
    id_pedido INTEGER PRIMARY KEY AUTO_INCREMENT,
    id_cliente INTEGER NOT NULL,
    data_pedido DATE NOT NULL,
    total_pedido DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    CONSTRAINT fk_pedidos_cliente FOREIGN KEY (id_cliente) 
        REFERENCES Clientes(id_cliente)
);

-- Tabela: Pedidos_Produtos
-- Tabela associativa (relacionamento N:N entre Pedidos e Produtos)
-- Armazena os itens de cada pedido
CREATE TABLE Pedidos_Produtos (
    id INTEGER PRIMARY KEY AUTO_INCREMENT,
    id_pedido INTEGER NOT NULL,
    id_produto INTEGER NOT NULL,
    referencia VARCHAR(50),
    descricao VARCHAR(200),
    quantidade INTEGER NOT NULL,
    valor_unitario DECIMAL(10, 2) NOT NULL,
    valor_total DECIMAL(10, 2) NOT NULL,
    CONSTRAINT fk_pedidos_produtos_pedido FOREIGN KEY (id_pedido) 
        REFERENCES Pedidos(id_pedido),
    CONSTRAINT fk_pedidos_produtos_produto FOREIGN KEY (id_produto) 
        REFERENCES Produtos(id_produto)
);

-- ========================================
-- COMENTÁRIOS SOBRE A ESTRUTURA
-- ========================================

/*
RELACIONAMENTOS:
1. UF (1) → (N) Cidade
2. Categoria (1) → (N) Produtos
3. UF (1) → (N) Clientes
4. Cidade (1) → (N) Clientes
5. Clientes (1) → (N) Pedidos
6. Pedidos (N) → (N) Produtos (através de Pedidos_Produtos)

TIPOS DE DADOS UTILIZADOS:
- INTEGER: Para IDs e quantidades
- VARCHAR: Para textos de tamanho variável
- CHAR: Para siglas de tamanho fixo
- DECIMAL(10,2): Para valores monetários
- DATE: Para datas
- TEXT: Para observações longas

CONSTRAINTS:
- PRIMARY KEY: Chave primária única de cada tabela
- FOREIGN KEY: Chaves estrangeiras para manter integridade referencial
- NOT NULL: Campos obrigatórios
- UNIQUE: Campos que não podem ter valores duplicados
- DEFAULT: Valores padrão para campos
*/