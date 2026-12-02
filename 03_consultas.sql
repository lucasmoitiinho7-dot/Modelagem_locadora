-- =====================================================================
-- RodaFácil - Consultas de demonstração
-- Execute depois de 01_ddl.sql e 02_dados_exemplo.sql.
-- No SQL Workshop > SQL Commands, rode uma consulta por vez
-- (sem o ponto e vírgula final, se a ferramenta reclamar).
-- =====================================================================

-- 1. Locações em aberto (carro ainda não devolvido)
SELECT l.Id_Loc, c.Nome AS cliente, v.Placa, mo.Nome_Modelo AS modelo,
       l.Data_Hora_Retirada, l.Data_Prev_Dev
  FROM Locacao l
  JOIN Cliente  c  ON c.Id_Cliente = l.Cliente_Id_Cliente
  JOIN Veiculos v  ON v.Id_Vei     = l.Veiculos_Id_Vei
  JOIN Modelo   mo ON mo.Id_Mod    = v.Modelo_Id_Mod
 WHERE l.Data_Real_Dev IS NULL;

-- 2. Faturamento por categoria (somente locações já devolvidas)
SELECT cat.Nome AS categoria, COUNT(*) AS locacoes, SUM(l.Valor_Total) AS faturamento
  FROM Locacao l
  JOIN Veiculos  v   ON v.Id_Vei       = l.Veiculos_Id_Vei
  JOIN Modelo    mo  ON mo.Id_Mod      = v.Modelo_Id_Mod
  JOIN Categoria cat ON cat.Id_Categoria = mo.Categoria_Id_Categoria
 WHERE l.Data_Real_Dev IS NOT NULL
 GROUP BY cat.Nome
 ORDER BY faturamento DESC;

-- 3. Quantidade de veículos por filial (LEFT JOIN mantém filiais sem veículo)
SELECT f.Nome AS filial, COUNT(v.Id_Vei) AS veiculos
  FROM Filial f
  LEFT JOIN Veiculos v ON v.Filial_Id_Filial = f.Id_Filial
 GROUP BY f.Nome
 ORDER BY veiculos DESC;

-- 4. Acessórios mais alugados
SELECT a.Nome AS acessorio,
       SUM(la.Quantidade)                 AS unidades,
       COUNT(DISTINCT la.Locacao_Id_Loc)  AS locacoes
  FROM Acessorios a
  JOIN Loc_Acess la ON la.Acessorios_Id_Acess = a.Id_Acess
 GROUP BY a.Nome
 ORDER BY unidades DESC;

-- 5. Locações devolvidas com atraso e multa cobrada
SELECT l.Id_Loc, c.Nome AS cliente, v.Placa,
       l.Data_Prev_Dev, l.Data_Real_Dev,
       ROUND((l.Data_Real_Dev - l.Data_Prev_Dev) * 24, 1) AS horas_atraso,
       l.Multas_Atraso
  FROM Locacao l
  JOIN Cliente  c ON c.Id_Cliente = l.Cliente_Id_Cliente
  JOIN Veiculos v ON v.Id_Vei     = l.Veiculos_Id_Vei
 WHERE l.Data_Real_Dev > l.Data_Prev_Dev;

-- 6. Locações devolvidas em filial diferente da retirada
--    (usa as duas FKs de Locacao para Filial)
SELECT l.Id_Loc, fr.Nome AS filial_retirada, fd.Nome AS filial_devolucao
  FROM Locacao l
  JOIN Filial fr ON fr.Id_Filial = l.Id_Filial_Retirada
  JOIN Filial fd ON fd.Id_Filial = l.Id_Filial_Devolucao
 WHERE fr.Id_Filial <> fd.Id_Filial;

-- 7. Locações com seus motoristas adicionais (N:N via Motorista_Adc)
SELECT l.Id_Loc, t.Nome AS titular,
       LISTAGG(a.Nome, ', ') WITHIN GROUP (ORDER BY a.Nome) AS motoristas_adicionais
  FROM Locacao l
  JOIN Cliente t         ON t.Id_Cliente = l.Cliente_Id_Cliente
  JOIN Motorista_Adc ma  ON ma.Locacao_Id_Loc = l.Id_Loc
  JOIN Cliente a         ON a.Id_Cliente = ma.Cliente_Id_Cliente
 GROUP BY l.Id_Loc, t.Nome
 ORDER BY l.Id_Loc;

-- 8. Gasto com manutenção por veículo
SELECT v.Placa, mo.Nome_Modelo AS modelo,
       COUNT(mt.Id_Manu)        AS manutencoes,
       NVL(SUM(mt.Valor), 0)    AS total_gasto
  FROM Veiculos v
  JOIN Modelo mo          ON mo.Id_Mod = v.Modelo_Id_Mod
  LEFT JOIN Manutencao mt ON mt.Veiculos_Id_Vei = v.Id_Vei
 GROUP BY v.Placa, mo.Nome_Modelo
 ORDER BY total_gasto DESC;

-- 9. Veículos disponíveis (sem locação em aberto)
SELECT v.Placa, mo.Nome_Modelo AS modelo, f.Nome AS filial
  FROM Veiculos v
  JOIN Modelo mo ON mo.Id_Mod    = v.Modelo_Id_Mod
  JOIN Filial f  ON f.Id_Filial  = v.Filial_Id_Filial
 WHERE NOT EXISTS (SELECT 1 FROM Locacao l
                    WHERE l.Veiculos_Id_Vei = v.Id_Vei
                      AND l.Data_Real_Dev IS NULL);
