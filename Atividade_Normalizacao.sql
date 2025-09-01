DROP DATABASE IF EXISTS Atividade_Normalização;
CREATE DATABASE Atividade_Normalização;
USE Atividade_Normalização;
START TRANSACTION;
CREATE TABLE Cidade (
 Id_cidade INT PRIMARY KEY,
 Nome_cidade VARCHAR(100) NOT NULL
 );
 CREATE  TABLE fornecedor (
  ID_fornecedor INT PRIMARY KEY,
  Nome_fornecedor VARCHAR(120) NOT NULL,
  Id_cidade INT NOT NULL,
  CONSTRAINT fk_fornecedor_cidade
    FOREIGN KEY(Id_cidade REFERENCES cidade(Id_cidade)
	);
	CREATE TABLE produto(
	Id_produto INT PRIMARY KEY,
	Nome_produto VARCHAR(120) NOT NULL
	);
	CREATE TABLE encomenda(
	Id_encomenda INT PRIMARY KEY,
	DATE Not NULL,
	Id_fornecedor INT Not NULL,
	Id_produto INT Not NULL,
	quantidade INT Not NULL CHECK(quantidade > 0),
	CONSTRAINT fk_encomenda_fornecedor
	  FOREIGN(ID_fornecedor) REFERENCES fornecedor(ID_fornecedor),
	  CONSTRAINT fk_encomenda_produto
	  FOREIGN(Id_produto) REFERENCES produto(Id_produto)
	  );
	  INSERT INTO Cidade(Id_cidade , Nome_cidade) VALUES 
	  (1,'Mogi das Cruzes') ,
	  (2, 'São Paulo') ,
	  (3, 'guarulhos') ,
	  (4, 'jundiai') ,
	  (5, 'jacarei') ,
	  (6,'são jose dos campos'),
	  (7,'barueri'),
	  (8, 'suzano'),
	  (9,'diadema'),
	  (10,'cotia'),
	  (11,'santos'),
	  (12,'praia grande'),
	  (13,'taubaté'),
	  (14,'osasco'),
	  (15,'campinas');
	  INSERT INTO Fornedor(ID_fornecedor , Nome_fornecedor,Id_cidade) VALUES 
	  (1,'Mogi Peças',1) ,
	  (2, 'São Paulo',2) ,
	  (3, 'guarulhos',3) ,
	  (4, 'jundiai',4) ,
	  (5, 'jacarei',5) ,
	  (6,'são jose dos campos',6),
	  (7,'barueri',7),
	  (8, 'suzano',8),
	  (9,'diadema',9),
	  (10,'cotia',10),
	  (11,'santos',11),
	  (12,'praia grande',12),
	  (13,'taubaté',13),
	  (14,'osasco',14),
	  (15,'campinas',15);
	  INSERT INTO produto(Id_produto , Nome_produto,) VALUES 
	  (1,'Caneta') ,
	  (2, 'lapis') ,
	  (3, 'borracha') ,
	  (4, 'pneu') ,
	  (5, 'tinta') ,
	  (6,'celular'),
	  (7,'tablet'),
	  (8, 'notbook'),
	  (9,'carregador'),
	  (10,'garrafa'),
	  (11,'cobertor'),
	  (12,'travesseiro'),
	  (13,'apagador'),
	  (14,'livro'),
	  (15,'teclado');
	  INSERT INTO encomenda(Id_encomenda,data,ID_fornecedor,Id_produto,quantidade) VALUES 
	  (1,'2020-01-01', 1,1,1),
	  (2,'2020-01-02', 2,2,2),
	  (3,'2020-01-03', 3,3,3),
	  (4,'2020-01-04', 4,4,4),
	  (5,'2020-01-05', 5,5,5),
	  (6,'2020-01-06', 6,6,6),
	  (7,'2020-01-07', 7,7,7),
	  (8,'2020-01-08', 8,8,8),
	  (9,'2020-01-09', 9,9,9),
	  (10,'2020-01-10', 10,10,10),
	  (11,'2020-01-11', 11,11,11),
	  (12,'2020-01-12', 12,12,12),
	  (13,'2020-01-13', 13,13,13),
	  (14'2020-01-14', 14,14,14),
	  (15,'2020-01-015', 15,15,15),
	  
	  --- =================================================================
	  
	  CREATE VIEW vw_encomendas_detalhes AS SELECT
	    e.Id_encomenda,
		e.data,
		f.Nome_fornecedor,
		c.Nome_cidade AS cidade_fornecedor,
		p.Nome_produto,
		e.quantidade
		FROM encomenda e
		join fornecedor f on f.ID_fornecedor = e.ID_fornecedor
		join Cidade c on c. Id_cidade = f Id_cidade
		join produto p on p. Id_produto = e. Id_produto
		
		).
		
		
		