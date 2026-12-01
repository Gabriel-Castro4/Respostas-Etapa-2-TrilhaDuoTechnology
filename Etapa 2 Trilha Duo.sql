--Tarefa 1: ESTRUTURAÇÃO DO BANCO
CREATE TABLE marcas(
	id SERIAL PRIMARY KEY,
	nome VARCHAR(20) NOT NULL
);
CREATE TABLE categorias(
	id SERIAL PRIMARY KEY,
	descricao VARCHAR(255) NOT NULL
);
CREATE TABLE veiculos(
	id SERIAL PRIMARY KEY,
	modelo VARCHAR(20) NOT NULL,
	ano INT NOT NULL,
	preco_diaria INT NOT NULL,
	id_marca INT NOT NULL,
	id_categoria INT NOT NULL,
	FOREIGN KEY(id_marca)
	REFERENCES marcas (id),
	FOREIGN KEY(id_categoria)
	REFERENCES categorias (id)
);

--Tarefa 2: inserção de dados
INSERT INTO marcas VALUES (DEFAULT, 'Toyota');
INSERT INTO marcas VALUES (DEFAULT, 'Honda');
INSERT INTO marcas VALUES (DEFAULT, 'Volkswagen');

INSERT INTO categorias VALUES (DEFAULT, 'Sedan');
INSERT INTO categorias VALUES (DEFAULT, 'SUV');
INSERT INTO categorias VALUES (DEFAULT, 'Hatchback');

INSERT INTO veiculos VALUES (DEFAULT, 'Corolla', '2020', '150', 1, 1);
INSERT INTO veiculos VALUES (DEFAULT, 'Civic', '2021', '170', 2, 1);
INSERT INTO veiculos VALUES (DEFAULT, 'Gol', '2019', '100', 3, 3);

--Tarefa 3: consultas SQL

--3.1 Listar veículos com marcas e categorias
--SELECIONE
SELECT 
--modelo de veículos
	v.modelo,
--nome de marcas CHAME marca
	m.nome AS marca,
--descrição de categorias CHAME descricao
	c.descricao AS descricao 
--DE tabela veículos (APELIDO v)		
FROM veiculos v
--JUNTE tabela marcas (APELIDO m) EM id de marcas que é igual a chave estrangeira da tabela veículos id_marcas
JOIN marcas m ON v.id_marca = m.id
--JUNTE tabela categorias (APELIDO c) EM id de categorias que é igual a chave estrangeira da tabela veículos id_categoria
JOIN categorias c ON v.id_categoria = c.id;

--3.2 Filtrar por categoria
--Selecione
SELECT 
	--modelo de veículos
	v.modelo,
	--ano de veículos
	v.ano,
	--preço da diária de veículos
	v.preco_diaria,
	--nome de marcas e CHAME DE marca
	m.nome AS marca,
	--descrição de categorias e CHAME DE categoria
	c.descricao AS categorias
--DE tabela veículos (APELIDO v)	
FROM veiculos v
--JUNTE tabela categorias (APELIDO c) com a tabela veiculos EM id de categorias que é igual a chave estrangeira da tabela veículos id_categoria
JOIN categorias c ON c.id = v.id_categoria
--JUNTE tabela marcas (APELIDO m) com a tabela veiculos EM id de marcas que é igual a chave estrangeira da tabela veículos id_marca
JOIN marcas m ON m.id = v.id_marca
--ONDE descrição de categoria da tabela categorias seja igual a 'Sedan'
WHERE c.descricao = 'Sedan';

--3.3 Contar veículos por marca
--SELECIONE nome de marcas CHAME marca, CONTE a quantidade de veículos em cada marca e CHAME de CONTADOR DA tabela veiculos (APELIDO v)
SELECT m.nome AS marca, COUNT(*) AS qtd_veiculos_por_marca FROM veiculos v 
--JUNTE tabela marcas (APELIDO m) com a tabela veiculos EM id de marcas que é igual a chave estrangeira da tabela veículos id_marcas
JOIN marcas m ON m.id = v.id_marca
--AGRUPE pela coluna nome da tabela marcas
GROUP BY m.nome;

--3.4 Atualizar preço
--ATUALIZE veiculos PARA preco_diaria = 160 ONDE modelo  = 'Corolla'
UPDATE veiculos SET preco_diaria = 160 WHERE modelo = 'Corolla';
--Teste
SELECT * FROM veiculos ORDER BY id;

--3.5 Excluir veículo
--DELETE DE veiculos ONDE modelo = 'Gol'
DELETE FROM veiculos WHERE modelo = 'Gol';
--Teste
SELECT * FROM veiculos ORDER BY id;	

--3.6 Receita potencial por categoria (Extra)
--SELECIONE descricao da tabela categorias e CHAME de CATEGORIA, SOME(o preço da diaria) CHAME de receita_potencial_por_categoria da tabela veiculos (APELIDO v) 
SELECT c.descricao AS CATEGORIA, SUM(preco_diaria) AS receita_potencial_por_categoria FROM veiculos v
--JUNTE tabela categorias (APELIDO c) com a tabela veiculos EM id de categorias que é igual a chave estrangeira da tabela veículos id_categoria
JOIN categorias c ON c.id = v.id_categoria
--AGRUPE POR descricao da tabela categorias
GROUP BY c.descricao;

--3.7 Excluir uma marca que tem veículos (Extra)

--Explicação:
--Pelo fato de que a classe veiculos é uma tabela "filha", por possuir chaves que descendem das outras,
--dados incluídos com informações descendentes as outras, ficam "orfãos" e dependem das informações da classe excluída
--Quando criamos FK's, elas impedem dessas chaves ficarem "orfãs".
--caso alguém tente excluir a classe, O banco protege a integridade dos dados e bloqueia a ação.

--AGORA VAMOS PARA AS AÇÕES QUE PRECISAM SER REALIZADAS
--Se queremos exlcuir uma marca, queremos também excluir os carros.

--Nesse caso, podemos fazer primeiro um DELETE de todos os carros com id correspondente a marca que desejamos excluir na tabela marcas

--*Neste caso vamos pegar a marca Honda de exemplo*
--DELETE DO veiculos (APELIDO v) USANDO marcas (APELIDO m) ONDE a coluna id_marcas de veiculos = a coluna id da tabela marcas E nome = 'Honda';
--DELETE FROM veiculos v USING marcas m WHERE v.id_marca = m.id AND nome = 'Honda';
--*Neste comando ele vai exlcuir todos os veículos da tabela veiculos que possuem a marca Honda*

--Após isso, não existem mais dados com chaves dependentes nas tabelas "Filhas", assim podemos fazer um DROP TABLE na tabela marcas, com o seguinte comando:
--DELETE marcas WHERE nome = 'Honda';

--COMANDOS:
--DELETE DO veiculos (APELIDO v) USANDO marcas (APELIDO m) ONDE a coluna id_marcas de veiculos = a coluna id da tabela marcas E nome = 'Honda';
DELETE FROM veiculos v USING marcas m WHERE v.id_marca = m.id AND nome = 'Honda';

--Teste
SELECT * FROM veiculos;
--Teste
SELECT * FROM marcas;

DELETE FROM marcas WHERE nome = 'Honda';
--Teste
SELECT * FROM marcas;
