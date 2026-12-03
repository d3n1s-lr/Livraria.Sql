USE db_livraria;

-- 1
SELECT COUNT(*) AS TotalClientes
FROM tbl_cliente;

-- 2
SELECT SUM(QtdEstoque) AS EstoqueTotal
FROM tbl_livro;

-- 3
SELECT MIN(PrecoVendaAtual) AS MenorPreco
FROM tbl_livro;

-- 4
SELECT MAX(ValorTotal) AS MaiorPedido
FROM tbl_pedido;

-- 5
SELECT AVG(PrecoUnitarioVenda) AS MediaPrecoUnitario
FROM tbl_item_pedido;

-- 6
SELECT MIN(AnoPublicacao) AS AnoMaisAntigo
FROM tbl_livro;

-- 7
SELECT e.NomeEmpresa, COUNT(l.ISBN) AS TotalTitulos
FROM tbl_editora e
INNER JOIN tbl_livro l ON e.ID_Editora = l.ID_Editora
GROUP BY e.NomeEmpresa;

-- 8
SELECT c.NomeCompleto, COUNT(p.ID_Pedido) AS TotalPedidos
FROM tbl_cliente c
INNER JOIN tbl_pedido p ON c.ID_Cliente = p.ID_Cliente
GROUP BY c.NomeCompleto;

-- 9
SELECT c.NomeCompleto, SUM(p.ValorTotal) AS GastoTotal
FROM tbl_cliente c
INNER JOIN tbl_pedido p ON c.ID_Cliente = p.ID_Cliente
GROUP BY c.NomeCompleto;

-- 10
SELECT e.NomeEmpresa, SUM(l.QtdEstoque) AS EstoqueTotal
FROM tbl_editora e
INNER JOIN tbl_livro l ON e.ID_Editora = l.ID_Editora
GROUP BY e.NomeEmpresa;

-- 11
SELECT e.NomeEmpresa, AVG(l.PrecoVendaAtual) AS MediaPreco
FROM tbl_editora e
INNER JOIN tbl_livro l ON e.ID_Editora = l.ID_Editora
WHERE l.AnoPublicacao >= 2020
GROUP BY e.NomeEmpresa;

-- 12
SELECT c.NomeCompleto, AVG(p.ValorTotal) AS TicketMedio
FROM tbl_cliente c
INNER JOIN tbl_pedido p ON c.ID_Cliente = p.ID_Cliente
GROUP BY c.NomeCompleto
HAVING AVG(p.ValorTotal) > 150;

-- 13
SELECT a.NomeCompleto, COUNT(la.ISBN) AS TotalLivros
FROM tbl_autor a
INNER JOIN tbl_livro_autor la ON a.ID_Autor = la.ID_Autor
GROUP BY a.NomeCompleto;

-- 14
SELECT l.Titulo, SUM(i.Quantidade) AS UnidadesVendidas
FROM tbl_livro l
INNER JOIN tbl_item_pedido i ON l.ISBN = i.ISBN
GROUP BY l.Titulo;

-- 15
SELECT c.NomeCompleto, MAX(p.ValorTotal) AS MaiorPedido
FROM tbl_cliente c
INNER JOIN tbl_pedido p ON c.ID_Cliente = p.ID_Cliente
GROUP BY c.NomeCompleto
HAVING COUNT(p.ID_Pedido) > 2;

-- 16
SELECT e.NomeEmpresa, SUM(i.Quantidade * i.PrecoUnitarioVenda) AS Faturamento
FROM tbl_editora e
INNER JOIN tbl_livro l ON e.ID_Editora = l.ID_Editora
INNER JOIN tbl_item_pedido i ON l.ISBN = i.ISBN
GROUP BY e.NomeEmpresa;

-- 17
SELECT a.NomeCompleto, SUM(i.Quantidade * i.PrecoUnitarioVenda) AS TotalArrecadado
FROM tbl_autor a
INNER JOIN tbl_livro_autor la ON a.ID_Autor = la.ID_Autor
INNER JOIN tbl_item_pedido i ON la.ISBN = i.ISBN
GROUP BY a.NomeCompleto
ORDER BY TotalArrecadado DESC;

-- 18
SELECT c.NomeCompleto, SUM(i.Quantidade) AS TotalExemplares
FROM tbl_cliente c
INNER JOIN tbl_pedido p ON c.ID_Cliente = p.ID_Cliente
INNER JOIN tbl_item_pedido i ON p.ID_Pedido = i.ID_Pedido
GROUP BY c.NomeCompleto;

-- 19
SELECT a.NomeCompleto, AVG(i.Quantidade * 1.0) AS MediaPorItem
FROM tbl_autor a
INNER JOIN tbl_livro_autor la ON a.ID_Autor = la.ID_Autor
INNER JOIN tbl_item_pedido i ON la.ISBN = i.ISBN
WHERE a.Nacionalidade = 'Brasileira'
GROUP BY a.NomeCompleto
HAVING SUM(i.Quantidade) > 50;

-- 20
SELECT l.Titulo, MIN(i.PrecoUnitarioVenda) AS MenorPreco, MAX(i.PrecoUnitarioVenda) AS MaiorPreco
FROM tbl_livro l
INNER JOIN tbl_item_pedido i ON l.ISBN = i.ISBN
GROUP BY l.Titulo
HAVING COUNT(i.ID_ItemPedido) >= 3;