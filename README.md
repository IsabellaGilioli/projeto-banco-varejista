# Banco de Dados de uma Empresa Varejista

Projeto acadêmico da disciplina de Banco de Dados do curso de Análise e Desenvolvimento de Sistemas (FGV). Modela, em MySQL, as vendas de uma rede varejista com lojas físicas e loja virtual.

## O que o banco controla
- Produtos, marcas e fornecedores
- Lojas, com endereço e horário de funcionamento
- Estoque e preço de cada produto por loja
- Clientes do programa de fidelidade, seus pontos e dependentes
- Compras e histórico de vendas

## Regras de negócio
- Um produto pode ter preço diferente em cada loja
- Nem todas as lojas vendem todos os produtos
- Lojas físicas aceitam clientes anônimos
- A loja virtual exige cliente identificado

## Etapas
1. Modelo Entidade-Relacionamento
2. Esquema relacional
3. Inserção de dados de teste
4. Consultas SQL

## Consultas
- Número de lojas por cidade
- Número de pedidos por loja
- Produtos mais vendidos considerando todas as lojas
- Lojas com maior variedade de produtos à venda
## Estrutura
```
├── 01_MODELO_ER/            diagrama E-R e arquivo fonte
├── 02_ESQUEMA_RELACIONAL/   definição das tabelas
├── 03_INSERCAO_DADOS/       dados de teste
├── 04_CONSULTAS/            consultas SQL e resultados
├── 05_BANCO_COMPLETO/       banco completo
└── README.md
```

## Como executar
No MySQL Workbench, execute os scripts nesta ordem:
1. `02_ESQUEMA_RELACIONAL`
2. `03_INSERCAO_DADOS`
3. `04_CONSULTAS`

A pasta `05_BANCO_COMPLETO` é uma alternativa aos passos 1 e 2.