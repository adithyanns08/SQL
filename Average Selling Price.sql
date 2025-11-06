--Table Creation
DROP TABLE IF EXISTS   public.product
CREATE TABLE Product(ProductId NUMERIC,ProductName VARCHAR(50),SellingPrice NUMERIC)

SELECT*FROM public.product

--Insert Data into Table

INSERT INTO public.product(productid,productname,sellingprice)VALUES
(1,'Product A',100.00),
(2,'Product B',150.00),
(1,'Product A',120.00),
(3,'Product C',200.00),
(2,'Product B',180.00),
(1,'Product A',90.00),
(3,'Product C',210.00)

SELECT*FROM public.produc

--Calculate Avg

SELECT productname,round(avg(sellingprice),6)AS Avg_SellingPrice
FROM public.product
GROUP BY productname
ORDER BY Avg_SellingPrice ASC