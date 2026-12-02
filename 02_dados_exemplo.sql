-- =====================================================================
-- RodaFácil - Dados de exemplo (TODOS FICTÍCIOS)
-- Pré-requisito: 01_ddl.sql executado em um schema limpo (0 errors).
-- Ordem: tabelas "pai" primeiro, depois as "filhas".
-- Os IDs são gerados pelas sequences/triggers; as FKs são resolvidas
-- por subconsulta, então o script funciona em qualquer banco limpo.
-- Execute no SQL Workshop > SQL Scripts (aceita vários comandos).
-- =====================================================================

-- ---------- Tabelas independentes ----------
INSERT INTO Filial (Nome, Endereco, Cidade, Telefone) VALUES ('RodaFacil Centro',     'Rua das Flores, 100',    'Uberaba',    '3433331111');
INSERT INTO Filial (Nome, Endereco, Cidade, Telefone) VALUES ('RodaFacil Shopping',   'Av. Leopoldino, 2000',   'Uberaba',    '3433332222');
INSERT INTO Filial (Nome, Endereco, Cidade, Telefone) VALUES ('RodaFacil Uberlandia', 'Av. Rondon Pacheco, 500', 'Uberlandia', '3432334444');

INSERT INTO Marca (Marca) VALUES ('Chevrolet');
INSERT INTO Marca (Marca) VALUES ('Hyundai');
INSERT INTO Marca (Marca) VALUES ('Toyota');
INSERT INTO Marca (Marca) VALUES ('Fiat');

INSERT INTO Categoria (Nome, Valor_Diaria) VALUES ('Economico',     120.00);
INSERT INTO Categoria (Nome, Valor_Diaria) VALUES ('Intermediario', 180.00);
INSERT INTO Categoria (Nome, Valor_Diaria) VALUES ('SUV',           280.00);
INSERT INTO Categoria (Nome, Valor_Diaria) VALUES ('Executivo',     400.00);

INSERT INTO Acessorios (Nome, Valor_Diario) VALUES ('GPS',                15.00);
INSERT INTO Acessorios (Nome, Valor_Diario) VALUES ('Cadeirinha Infantil', 20.00);
INSERT INTO Acessorios (Nome, Valor_Diario) VALUES ('Bagageiro',          12.50);

INSERT INTO Oficina (Nome, Cnpj, Telefone) VALUES ('AutoCenter Uberaba', '10000000000101', '3433335555');
INSERT INTO Oficina (Nome, Cnpj, Telefone) VALUES ('Mecanica Rapida',   '20000000000102', '3433336666');

INSERT INTO Cliente (Nome, Cpf, Data_Nascimento, Email, Telefone, Numero_CNH, Validade_Cnh)
VALUES ('Maria Souza',     '10000000001', DATE '1990-05-10', 'maria.souza@exemplo.com',    '34999990001', '20000000001', DATE '2030-01-01');
INSERT INTO Cliente (Nome, Cpf, Data_Nascimento, Email, Telefone, Numero_CNH, Validade_Cnh)
VALUES ('Joao Pereira',    '10000000002', DATE '1985-03-22', 'joao.pereira@exemplo.com',   '34999990002', '20000000002', DATE '2029-08-15');
INSERT INTO Cliente (Nome, Cpf, Data_Nascimento, Email, Telefone, Numero_CNH, Validade_Cnh)
VALUES ('Ana Lima',        '10000000003', DATE '1992-11-30', 'ana.lima@exemplo.com',       '34999990003', '20000000003', DATE '2031-02-20');
INSERT INTO Cliente (Nome, Cpf, Data_Nascimento, Email, Telefone, Numero_CNH, Validade_Cnh)
VALUES ('Carlos Mendes',   '10000000004', DATE '1978-07-04', 'carlos.mendes@exemplo.com',  '34999990004', '20000000004', DATE '2028-12-10');
INSERT INTO Cliente (Nome, Cpf, Data_Nascimento, Email, Telefone, Numero_CNH, Validade_Cnh)
VALUES ('Fernanda Rocha',  '10000000005', DATE '1995-01-18', 'fernanda.rocha@exemplo.com', '34999990005', '20000000005', DATE '2032-06-30');

-- ---------- Modelo (depende de Marca e Categoria) ----------
INSERT INTO Modelo (Nome_Modelo, Marca_Id_Marc, Categoria_Id_Categoria)
SELECT 'Onix', m.Id_Marc, c.Id_Categoria FROM Marca m, Categoria c WHERE m.Marca = 'Chevrolet' AND c.Nome = 'Economico';
INSERT INTO Modelo (Nome_Modelo, Marca_Id_Marc, Categoria_Id_Categoria)
SELECT 'Tracker', m.Id_Marc, c.Id_Categoria FROM Marca m, Categoria c WHERE m.Marca = 'Chevrolet' AND c.Nome = 'SUV';
INSERT INTO Modelo (Nome_Modelo, Marca_Id_Marc, Categoria_Id_Categoria)
SELECT 'HB20', m.Id_Marc, c.Id_Categoria FROM Marca m, Categoria c WHERE m.Marca = 'Hyundai' AND c.Nome = 'Economico';
INSERT INTO Modelo (Nome_Modelo, Marca_Id_Marc, Categoria_Id_Categoria)
SELECT 'Creta', m.Id_Marc, c.Id_Categoria FROM Marca m, Categoria c WHERE m.Marca = 'Hyundai' AND c.Nome = 'SUV';
INSERT INTO Modelo (Nome_Modelo, Marca_Id_Marc, Categoria_Id_Categoria)
SELECT 'Corolla', m.Id_Marc, c.Id_Categoria FROM Marca m, Categoria c WHERE m.Marca = 'Toyota' AND c.Nome = 'Executivo';
INSERT INTO Modelo (Nome_Modelo, Marca_Id_Marc, Categoria_Id_Categoria)
SELECT 'Mobi', m.Id_Marc, c.Id_Categoria FROM Marca m, Categoria c WHERE m.Marca = 'Fiat' AND c.Nome = 'Economico';

-- ---------- Veiculos (dependem de Modelo e Filial) ----------
INSERT INTO Veiculos (Placa, Chassi, Cor, Ano_Fabricacao, Km_Atual, Modelo_Id_Mod, Filial_Id_Filial)
SELECT 'ABC1D23', '9BWZZZ377VT004251', 'Branco', 2022, 15450, mo.Id_Mod, f.Id_Filial
  FROM Modelo mo, Filial f WHERE mo.Nome_Modelo = 'Onix' AND f.Nome = 'RodaFacil Centro';
INSERT INTO Veiculos (Placa, Chassi, Cor, Ano_Fabricacao, Km_Atual, Modelo_Id_Mod, Filial_Id_Filial)
SELECT 'DEF2G34', '9BGKS48U0ZG123456', 'Prata', 2023, 8600, mo.Id_Mod, f.Id_Filial
  FROM Modelo mo, Filial f WHERE mo.Nome_Modelo = 'HB20' AND f.Nome = 'RodaFacil Shopping';
INSERT INTO Veiculos (Placa, Chassi, Cor, Ano_Fabricacao, Km_Atual, Modelo_Id_Mod, Filial_Id_Filial)
SELECT 'HIJ3K45', '93HFA1600MZ200001', 'Preto', 2023, 12900, mo.Id_Mod, f.Id_Filial
  FROM Modelo mo, Filial f WHERE mo.Nome_Modelo = 'Tracker' AND f.Nome = 'RodaFacil Shopping';
INSERT INTO Veiculos (Placa, Chassi, Cor, Ano_Fabricacao, Km_Atual, Modelo_Id_Mod, Filial_Id_Filial)
SELECT 'KLM4N56', '9BHBG51CAKP300002', 'Cinza', 2024, 5000, mo.Id_Mod, f.Id_Filial
  FROM Modelo mo, Filial f WHERE mo.Nome_Modelo = 'Corolla' AND f.Nome = 'RodaFacil Uberlandia';
INSERT INTO Veiculos (Placa, Chassi, Cor, Ano_Fabricacao, Km_Atual, Modelo_Id_Mod, Filial_Id_Filial)
SELECT 'NOP5Q67', '8AWZZZ5ZXLM400003', 'Branco', 2022, 30600, mo.Id_Mod, f.Id_Filial
  FROM Modelo mo, Filial f WHERE mo.Nome_Modelo = 'Creta' AND f.Nome = 'RodaFacil Centro';
INSERT INTO Veiculos (Placa, Chassi, Cor, Ano_Fabricacao, Km_Atual, Modelo_Id_Mod, Filial_Id_Filial)
SELECT 'RST6U78', '9BD195A5XNM500004', 'Vermelho', 2024, 2000, mo.Id_Mod, f.Id_Filial
  FROM Modelo mo, Filial f WHERE mo.Nome_Modelo = 'Mobi' AND f.Nome = 'RodaFacil Centro';

-- ---------- Manutencoes (dependem de Veiculos e Oficina) ----------
INSERT INTO Manutencao (Data, Tipo, Descricao, Valor, Veiculos_Id_Vei, Oficina_Id_Ofic)
SELECT DATE '2026-09-10', 'PREVENTIVA', 'Troca de oleo e filtros', 350.00, v.Id_Vei, o.Id_Ofic
  FROM Veiculos v, Oficina o WHERE v.Placa = 'ABC1D23' AND o.Nome = 'AutoCenter Uberaba';
INSERT INTO Manutencao (Data, Tipo, Descricao, Valor, Veiculos_Id_Vei, Oficina_Id_Ofic)
SELECT DATE '2026-10-05', 'CORRETIVA', 'Troca de pastilhas de freio', 520.00, v.Id_Vei, o.Id_Ofic
  FROM Veiculos v, Oficina o WHERE v.Placa = 'DEF2G34' AND o.Nome = 'Mecanica Rapida';
INSERT INTO Manutencao (Data, Tipo, Descricao, Valor, Veiculos_Id_Vei, Oficina_Id_Ofic)
SELECT DATE '2026-10-20', 'PREVENTIVA', 'Revisao de 10 mil km', 780.00, v.Id_Vei, o.Id_Ofic
  FROM Veiculos v, Oficina o WHERE v.Placa = 'HIJ3K45' AND o.Nome = 'AutoCenter Uberaba';

-- ---------- Locacoes, acessorios e motoristas adicionais ----------
-- Bloco PL/SQL: RETURNING INTO guarda o ID gerado pela sequence,
-- para ligar Loc_Acess e Motorista_Adc à locação recém-criada.
DECLARE
  v_loc Locacao.Id_Loc%TYPE;
BEGIN
  -- L1: Maria / Onix. Devolvida com 1h30 de atraso (multa). Retirada e devolução na mesma filial.
  INSERT INTO Locacao (Data_Hora_Retirada, Data_Prev_Dev, Data_Real_Dev, Km_Retirada, Km_Devolucao,
                       Valor_Total, Valor_Total_Acessorios, Multas_Atraso,
                       Cliente_Id_Cliente, Veiculos_Id_Vei, Id_Filial_Retirada, Id_Filial_Devolucao, Valor_Diaria)
  VALUES (TO_DATE('2026-11-01 09:00','YYYY-MM-DD HH24:MI'), TO_DATE('2026-11-04 09:00','YYYY-MM-DD HH24:MI'),
          TO_DATE('2026-11-04 10:30','YYYY-MM-DD HH24:MI'), 15000, 15450,
          555.00, 165.00, 30.00,
          (SELECT Id_Cliente FROM Cliente WHERE Cpf = '10000000001'),
          (SELECT Id_Vei FROM Veiculos WHERE Placa = 'ABC1D23'),
          (SELECT Id_Filial FROM Filial WHERE Nome = 'RodaFacil Centro'),
          (SELECT Id_Filial FROM Filial WHERE Nome = 'RodaFacil Centro'), 120.00)
  RETURNING Id_Loc INTO v_loc;
  INSERT INTO Loc_Acess (Locacao_Id_Loc, Acessorios_Id_Acess, Quantidade, Valor_Diario)
    SELECT v_loc, Id_Acess, 1, 15.00 FROM Acessorios WHERE Nome = 'GPS';
  INSERT INTO Loc_Acess (Locacao_Id_Loc, Acessorios_Id_Acess, Quantidade, Valor_Diario)
    SELECT v_loc, Id_Acess, 2, 20.00 FROM Acessorios WHERE Nome = 'Cadeirinha Infantil';
  INSERT INTO Motorista_Adc (Locacao_Id_Loc, Cliente_Id_Cliente)
    SELECT v_loc, Id_Cliente FROM Cliente WHERE Cpf = '10000000003';

  -- L2: Joao / HB20. Retirada no Centro, devolvida no Shopping (filiais diferentes).
  INSERT INTO Locacao (Data_Hora_Retirada, Data_Prev_Dev, Data_Real_Dev, Km_Retirada, Km_Devolucao,
                       Valor_Total, Valor_Total_Acessorios, Multas_Atraso,
                       Cliente_Id_Cliente, Veiculos_Id_Vei, Id_Filial_Retirada, Id_Filial_Devolucao, Valor_Diaria)
  VALUES (TO_DATE('2026-11-05 14:00','YYYY-MM-DD HH24:MI'), TO_DATE('2026-11-08 14:00','YYYY-MM-DD HH24:MI'),
          TO_DATE('2026-11-08 13:00','YYYY-MM-DD HH24:MI'), 8000, 8600,
          405.00, 45.00, 0.00,
          (SELECT Id_Cliente FROM Cliente WHERE Cpf = '10000000002'),
          (SELECT Id_Vei FROM Veiculos WHERE Placa = 'DEF2G34'),
          (SELECT Id_Filial FROM Filial WHERE Nome = 'RodaFacil Centro'),
          (SELECT Id_Filial FROM Filial WHERE Nome = 'RodaFacil Shopping'), 120.00)
  RETURNING Id_Loc INTO v_loc;
  INSERT INTO Loc_Acess (Locacao_Id_Loc, Acessorios_Id_Acess, Quantidade, Valor_Diario)
    SELECT v_loc, Id_Acess, 1, 15.00 FROM Acessorios WHERE Nome = 'GPS';

  -- L3: Ana / Tracker (SUV). Devolvida no prazo.
  INSERT INTO Locacao (Data_Hora_Retirada, Data_Prev_Dev, Data_Real_Dev, Km_Retirada, Km_Devolucao,
                       Valor_Total, Valor_Total_Acessorios, Multas_Atraso,
                       Cliente_Id_Cliente, Veiculos_Id_Vei, Id_Filial_Retirada, Id_Filial_Devolucao, Valor_Diaria)
  VALUES (TO_DATE('2026-11-10 10:00','YYYY-MM-DD HH24:MI'), TO_DATE('2026-11-15 10:00','YYYY-MM-DD HH24:MI'),
          TO_DATE('2026-11-15 09:30','YYYY-MM-DD HH24:MI'), 12000, 12900,
          1462.50, 62.50, 0.00,
          (SELECT Id_Cliente FROM Cliente WHERE Cpf = '10000000003'),
          (SELECT Id_Vei FROM Veiculos WHERE Placa = 'HIJ3K45'),
          (SELECT Id_Filial FROM Filial WHERE Nome = 'RodaFacil Shopping'),
          (SELECT Id_Filial FROM Filial WHERE Nome = 'RodaFacil Shopping'), 280.00)
  RETURNING Id_Loc INTO v_loc;
  INSERT INTO Loc_Acess (Locacao_Id_Loc, Acessorios_Id_Acess, Quantidade, Valor_Diario)
    SELECT v_loc, Id_Acess, 1, 12.50 FROM Acessorios WHERE Nome = 'Bagageiro';
  INSERT INTO Motorista_Adc (Locacao_Id_Loc, Cliente_Id_Cliente)
    SELECT v_loc, Id_Cliente FROM Cliente WHERE Cpf = '10000000004';

  -- L4: Carlos / Corolla. LOCAÇÃO EM ABERTO: sem devolução, valores finais e filial de devolução nulos.
  INSERT INTO Locacao (Data_Hora_Retirada, Data_Prev_Dev, Km_Retirada,
                       Cliente_Id_Cliente, Veiculos_Id_Vei, Id_Filial_Retirada, Valor_Diaria)
  VALUES (TO_DATE('2026-11-29 09:00','YYYY-MM-DD HH24:MI'), TO_DATE('2026-12-03 09:00','YYYY-MM-DD HH24:MI'), 5000,
          (SELECT Id_Cliente FROM Cliente WHERE Cpf = '10000000004'),
          (SELECT Id_Vei FROM Veiculos WHERE Placa = 'KLM4N56'),
          (SELECT Id_Filial FROM Filial WHERE Nome = 'RodaFacil Uberlandia'), 400.00)
  RETURNING Id_Loc INTO v_loc;
  INSERT INTO Motorista_Adc (Locacao_Id_Loc, Cliente_Id_Cliente)
    SELECT v_loc, Id_Cliente FROM Cliente WHERE Cpf = '10000000005';

  -- L5: Fernanda / Creta (SUV). Devolvida com 1 dia de atraso, em outra filial.
  INSERT INTO Locacao (Data_Hora_Retirada, Data_Prev_Dev, Data_Real_Dev, Km_Retirada, Km_Devolucao,
                       Valor_Total, Valor_Total_Acessorios, Multas_Atraso,
                       Cliente_Id_Cliente, Veiculos_Id_Vei, Id_Filial_Retirada, Id_Filial_Devolucao, Valor_Diaria)
  VALUES (TO_DATE('2026-11-18 11:00','YYYY-MM-DD HH24:MI'), TO_DATE('2026-11-20 11:00','YYYY-MM-DD HH24:MI'),
          TO_DATE('2026-11-21 11:00','YYYY-MM-DD HH24:MI'), 30000, 30600,
          740.00, 40.00, 140.00,
          (SELECT Id_Cliente FROM Cliente WHERE Cpf = '10000000005'),
          (SELECT Id_Vei FROM Veiculos WHERE Placa = 'NOP5Q67'),
          (SELECT Id_Filial FROM Filial WHERE Nome = 'RodaFacil Shopping'),
          (SELECT Id_Filial FROM Filial WHERE Nome = 'RodaFacil Centro'), 280.00)
  RETURNING Id_Loc INTO v_loc;
  INSERT INTO Loc_Acess (Locacao_Id_Loc, Acessorios_Id_Acess, Quantidade, Valor_Diario)
    SELECT v_loc, Id_Acess, 1, 20.00 FROM Acessorios WHERE Nome = 'Cadeirinha Infantil';
END;
/

COMMIT;
