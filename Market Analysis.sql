CREATE TABLE customer_info(
customerID NUMERIC,
productID VARCHAR (50),
PurchaseDate date ,
Quantity NUMERIC,
Revenue NUMERIC
)
INSERT INTO public.customer_info(customerid,productid,purchasedate,quantity,revenue)
VALUES
(1,'A','2023-01-01',5,100.00),
(2,'B','2023-01-02',3,50.00),
(3,'A','2023-01-03',2,30.00),
(4,'C','2023-01-03',1,20.00),
(1,'B','2023-01-04',4,80.00)

SELECT * FROM public.customer_info

--TOTAL REVENUE CALCULATION

SELECT SUM(revenue) AS TotalRevenue FROM public.customer_info

--TOTAL SALES BY PRODUCT

SELECT productid,
sum(quantity) AS TotalQuantity,
sum(revenue) AS TotalRevenue
FROM public.customer_info
GROUP BY productid
ORDER BY productid ASC

--TOP CUSTOMER BY REVENUE

SELECT customerid,
sum(revenue) AS TotalRevenue
FROM public.customer_info
GROUP BY customerid
ORDER BY TotalRevenue DESC
