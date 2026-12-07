
USE projeto_varejista;

-- 1. INSERIR FORNECEDORES
INSERT INTO fornecedor (id_fornecedor, nome, endereco)
VALUES
('FORNE1001', 'Empresa de Atacado MG', 'Rua Minas Gerais 100'),
('FORNE1002', 'Empresa de Atacado ES', 'Rua Espirito Santo 200'),
('FORNE1003', 'Empresa de Atacado TM', 'Rua Treze de Maio 300'),
('FORNE1004', 'Empresa de Atacado FL', 'Rua das Flores 400'),
('FORNE1005', 'Empresa de Atacado SM', 'Rua Santa Maria 500'),
('FORNE1006', 'Empresa de Atacado BV', 'Rua Boa Vista 600');


-- 2. INSERIR MARCAS
INSERT INTO marca (id_marca, nome, id_fornecedor)
VALUES
('MARCA1001', 'Coca Cola', 'FORNE1001'),
('MARCA1002', 'Pepsi', 'FORNE1002'),
('MARCA1003', 'Antartica', 'FORNE1003'),
('MARCA1004', 'Brahma', 'FORNE1004'),
('MARCA1005', 'Skol', 'FORNE1005'),
('MARCA1006', 'Heineken', 'FORNE1006');


-- 3. INSERIR PRODUTOS
INSERT INTO produto (id_produto, codigo, lote, nome)
VALUES
('PROD1001', 'CODPROD1001', 'LOTE1001', 'refrigerante coca cola'),
('PROD1002', 'CODPROD1002', 'LOTE1002', 'refrigerante pepsi'),
('PROD1003', 'CODPROD1003', 'LOTE1003', 'cerveja antartica'),
('PROD1004', 'CODPROD1004', 'LOTE1004', 'cerveja brahma'),
('PROD1005', 'CODPROD1005', 'LOTE1005', 'cerveja skol'),
('PROD1006', 'CODPROD1006', 'LOTE1006', 'cerveja heineken');


-- 4. RELACIONAR PRODUTOS E MARCAS
INSERT INTO produto_marca (id_produto, id_marca)
VALUES
('PROD1001', 'MARCA1001'),
('PROD1002', 'MARCA1002'),
('PROD1003', 'MARCA1003'),
('PROD1004', 'MARCA1004'),
('PROD1005', 'MARCA1005'),
('PROD1006', 'MARCA1006');


-- 5. INSERIR LOJAS FISICAS
INSERT INTO loja (id_loja, nome, endereco, horario_atendimento)
VALUES
('LOJA1001', 'Loja Centro 1', 'Rua Presidente Vargas 100', '8.00am-10.00pm'),
('LOJA1002', 'Loja Centro 2', 'Rua Rio Branco 100', '8.00am-10.00pm'),
('LOJA1003', 'Loja Zona Sul 1', 'Avenida Atlantica 100', '8.00am-10.00pm'),
('LOJA1004', 'Loja Zona Sul 2', 'Avenida Nossa Senhora de Copacabana 100', '8.00am-10.00pm'),
('LOJA1005', 'Loja Zona Norte 1', 'Avenida Brasil 100', '8.00am-10.00pm'),
('LOJA1006', 'Loja Zona Norte 2', 'Estrada do Galeao 100', '8.00am-10.00pm');


-- 6. INSERIR CLIENTES
INSERT INTO cliente (
    id_cliente, nome, cpf, celular, endereco, tipo_cliente
)
VALUES
('CLI1001', 'Miguel', '12345671000', '(21)1234-1000', 'Rua santa luzia 343', 'frequente'),
('CLI1002', 'Helena', '12345671001', '(21)1234-1001', 'Rua sao jorge 341', 'frequente'),
('CLI1003', 'Arthur', '12345671002', '(21)1234-1002', 'Rua dezenove 333', 'frequente'),
('CLI1004', 'Alice', '12345671003', '(21)1234-1003', 'Rua castro alves 331', 'frequente'),
('CLI1005', 'Heitor', '12345671004', '(21)1234-1004', 'Rua duque de caxias 329', 'frequente'),
('CLI1006', 'Laura', '12345671005', '(21)1234-1005', 'Rua rui barbosa 320', 'frequente');


-- 7. INSERIR LOJA VIRTUAL
INSERT INTO loja (
    id_loja, nome, horario_atendimento, tipo_loja
)
VALUES (
    'LOJA1007', 'Loja Virtual', 'Online', 'virtual'
);


-- 8. INSERIR PEDIDOS
INSERT INTO pedido (id_pedido, data, tipo_pedido, id_loja, id_cliente)
VALUES
('PEDIDO1001', '2021-06-18', 'fisica', 'LOJA1001', 'CLI1001'),
('PEDIDO1002', '2021-06-18', 'fisica', 'LOJA1002', 'CLI1002'),
('PEDIDO1003', '2021-06-18', 'fisica', 'LOJA1003', 'CLI1003'),
('PEDIDO1004', '2021-06-18', 'virtual', 'LOJA1007', 'CLI1004'),
('PEDIDO1005', '2021-06-18', 'virtual', 'LOJA1007', 'CLI1005'),
('PEDIDO1006', '2021-06-18', 'virtual', 'LOJA1007', 'CLI1006');


-- 9. INSERIR ESTOQUE
INSERT INTO estoque (
    id_loja, id_produto, quantidade, preco, estoque_minimo
)
VALUES
('LOJA1001', 'PROD1001', 50, 7.50, 10),
('LOJA1002', 'PROD1002', 40, 7.00, 10),
('LOJA1003', 'PROD1003', 30, 5.50, 5),
('LOJA1004', 'PROD1004', 60, 4.80, 10),
('LOJA1005', 'PROD1005', 45, 4.90, 10),
('LOJA1006', 'PROD1006', 25, 8.50, 5);


-- 10. INSERIR DEPENDENTES
INSERT INTO dependente (id_cliente, nome, parentesco)
VALUES
('CLI1001', 'Sofia', 'Filha'),
('CLI1002', 'Lucas', 'Filho'),
('CLI1003', 'Mariana', 'Esposa'),
('CLI1004', 'Pedro', 'Filho'),
('CLI1005', 'Julia', 'Filha');


-- 11. INSERIR ITENS DOS PEDIDOS
INSERT INTO item_pedido (
    id_pedido, id_produto, quantidade, preco_unitario
)
VALUES
('PEDIDO1001', 'PROD1001', 2, 7.50),
('PEDIDO1002', 'PROD1002', 3, 7.00),
('PEDIDO1003', 'PROD1003', 2, 5.50),
('PEDIDO1004', 'PROD1004', 4, 4.80),
('PEDIDO1005', 'PROD1005', 3, 4.90),
('PEDIDO1006', 'PROD1006', 2, 8.50);


-- 12. ATUALIZAR CIDADES DAS LOJAS FISICAS
UPDATE loja
SET cidade = 'Rio de Janeiro'
WHERE tipo_loja = 'fisica';
