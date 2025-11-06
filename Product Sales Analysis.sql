CREATE TABLE Products (
product_id NUMERIC,
ProductName VARCHAR(50),
Price NUMERIC
)
INSERT INTO public.products (product_id,productname,price)
VALUES
 (1,'Apple',2.50),
 (2,'Banana',1.50),
 (3,'Orange',3.00),
 (4,'Mango',2.00)
 
  SELECT * FROM public.products
  
   CREATE TABLE Orders (
 OrderID NUMERIC,
 ProductID NUMERIC,
 Quantity NUMERIC,
 Sales NUMERIC
 )
   INSERT INTO public.orders (orderid,productid,quantity,sales)
 VALUES
 (1,1,10,25.00),
 (2,1,5,12.50),
 (3,2,8,12.00),
 (4,3,12,36.00),
 (5,4,6,12.00)
 
  CREATE TABLE Orders (
 OrderID NUMERIC,
 ProductID NUMERIC,
 Quantity NUMERIC,
 Sales NUMERIC
 )
 SELECT productname,
 sum(quantity * price) AS TotalRevenue
 FROM public.products
 JOIN public.orders ON product_id= productid
 GROUP BY productname
 ORDER BY totalrevenue DESC ;



