-- 1. Группируем операции SAP по материалу и складываем количество и сумму.
-- При равных итоговых суммах сортируем по коду материала.
SELECT MaterialCode,
       SUM(Quantity) AS TotalQuantity,
       SUM(Amount) AS TotalAmount
FROM SAP_Operations
GROUP BY MaterialCode
ORDER BY TotalAmount DESC, MaterialCode;

-- 2. Сравниваем позиции, для которых в обеих системах есть одна запись
-- с тем же документом и материалом. Суммы в корректной выгрузке заполнены.
SELECT s.DocumentNumber,
       s.MaterialCode,
       s.Amount AS AmountSAP,
       c.Amount AS AmountOneC
FROM SAP_Operations AS s
INNER JOIN OneC_Operations AS c
    ON c.DocumentNumber = s.DocumentNumber
   AND c.MaterialCode = s.MaterialCode
WHERE s.Amount <> c.Amount
ORDER BY s.DocumentNumber, s.MaterialCode;

