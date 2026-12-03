USE db_livraria;

SELECT COUNT(*) AS TotalClientes
FROM tbl_cliente;

SELECT SUM(QtdEstoque) AS EstoqueTotal
FROM tbl_livro;

SELECT MIN(PrecoVendaAtual) AS MenorPreco
FROM tbl_livro;

SELECT MAX(ValorTotal) AS MaiorPedido
FROM tbl_pedido;

SELECT AVG(PrecoUnitarioVenda) AS MediaPrecoUnitario
FROM tbl_item_pedido;

SELECT MIN(AnoPublicacao) AS AnoMaisAntigo
FROM tbl_livro;

SELECT e.NomeEmpresa, COUNT(l.ISBN) AS TotalTitulos
FROM tbl_editora e
INNER JOIN tbl_livro l ON e.ID_Editora = l.ID_Editora
GROUP BY e.NomeEmpresa;

SELECT c.NomeCompleto, COUNT(p.ID_Pedido) AS TotalPedidos
FROM tbl_cliente c
INNER JOIN tbl_pedido p ON c.ID_Cliente = p.ID_Cliente
GROUP BY c.NomeCompleto;

SELECT c.NomeCompleto, SUM(p.ValorTotal) AS GastoTotal
FROM tbl_cliente c
INNER JOIN tbl_pedido p ON c.ID_Cliente = p.ID_Cliente
GROUP BY c.NomeCompleto;

SELECT e.NomeEmpresa, SUM(l.QtdEstoque) AS EstoqueTotal
FROM tbl_editora e
INNER JOIN tbl_livro l ON e.ID_Editora = l.ID_Editora
GROUP BY e.NomeEmpresa;

SELECT e.NomeEmpresa, AVG(l.PrecoVendaAtual) AS MediaPreco
FROM tbl_editora e
INNER JOIN tbl_livro l ON e.ID_Editora = l.ID_Editora
WHERE l.AnoPublicacao >= 2020
GROUP BY e.NomeEmpresa;

SELECT c.NomeCompleto, AVG(p.ValorTotal) AS TicketMedio
FROM tbl_cliente c
INNER JOIN tbl_pedido p ON c.ID_Cliente = p.ID_Cliente
GROUP BY c.NomeCompleto
HAVING AVG(p.ValorTotal) > 150;

SELECT a.NomeCompleto, COUNT(la.ISBN) AS TotalLivros
FROM tbl_autor a
INNER JOIN tbl_livro_autor la ON a.ID_Autor = la.ID_Autor
GROUP BY a.NomeCompleto;

SELECT l.Titulo, SUM(i.Quantidade) AS UnidadesVendidas
FROM tbl_livro l
INNER JOIN tbl_item_pedido i ON l.ISBN = i.ISBN
GROUP BY l.Titulo;

SELECT c.NomeCompleto, MAX(p.ValorTotal) AS MaiorPedido
FROM tbl_cliente c
INNER JOIN tbl_pedido p ON c.ID_Cliente = p.ID_Cliente
GROUP BY c.NomeCompleto
HAVING COUNT(p.ID_Pedido) > 2;

SELECT e.NomeEmpresa, SUM(i.Quantidade * i.PrecoUnitarioVenda) AS Faturamento
FROM tbl_editora e
INNER JOIN tbl_livro l ON e.ID_Editora = l.ID_Editora
INNER JOIN tbl_item_pedido i ON l.ISBN = i.ISBN
GROUP BY e.NomeEmpresa;

SELECT a.NomeCompleto, SUM(i.Quantidade * i.PrecoUnitarioVenda) AS TotalArrecadado
FROM tbl_autor a
INNER JOIN tbl_livro_autor la ON a.ID_Autor = la.ID_Autor
INNER JOIN tbl_item_pedido i ON la.ISBN = i.ISBN
GROUP BY a.NomeCompleto
ORDER BY TotalArrecadado DESC;

SELECT c.NomeCompleto, SUM(i.Quantidade) AS TotalExemplares
FROM tbl_cliente c
INNER JOIN tbl_pedido p ON c.ID_Cliente = p.ID_Cliente
INNER JOIN tbl_item_pedido i ON p.ID_Pedido = i.ID_Pedido
GROUP BY c.NomeCompleto;

SELECT a.NomeCompleto, AVG(i.Quantidade * 1.0) AS MediaPorItem
FROM tbl_autor a
INNER JOIN tbl_livro_autor la ON a.ID_Autor = la.ID_Autor
INNER JOIN tbl_item_pedido i ON la.ISBN = i.ISBN
WHERE a.Nacionalidade = 'Brasileira'
GROUP BY a.NomeCompleto
HAVING SUM(i.Quantidade) > 50;

SELECT l.Titulo, MIN(i.PrecoUnitarioVenda) AS MenorPreco, MAX(i.PrecoUnitarioVenda) AS MaiorPreco
FROM tbl_livro l
INNER JOIN tbl_item_pedido i ON l.ISBN = i.ISBN
GROUP BY l.Titulo
HAVING COUNT(i.ID_ItemPedido) >= 3;
