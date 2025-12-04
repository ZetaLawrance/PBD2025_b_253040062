-- Ngambil 10 baris paling atas pada query
SELECT TOP 10 
    ProductID,                        -- Nampilin ID produknya
    SUM(LineTotal) AS TotalPendapatan -- Ngitung total uang yang masuk dari produk itu
FROM Sales.SalesOrderDetail           -- Ngambil datanya dari tabel detail penjualan
WHERE OrderQty >= 2                   -- Cuma hitung transaksi yang belinya minimal 2
GROUP BY ProductID                    -- Ngumpulin datanya per ProductID
HAVING SUM(LineTotal) > 50000         -- Mastiin cuma produk yang totalnya lewat 50 ribu yang lolos
ORDER BY TotalPendapatan DESC;        -- Urutin dari yang pendapatannya paling tinggi
