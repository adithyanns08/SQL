CREATE TABLE Customers (
c_id NUMERIC,
C_name VARCHAR(50)
)
INSERT INTO public.customers(c_id,c_name)
VALUES
(1,'Joe'),
(2,'Henry'),
(3,'Sam'),
(4,'Max')

SELECT * FROM public.customers

CREATE TABLE orders(
id NUMERIC,
customerid NUMERIC
)
INSERT INTO public.orders(id,customerid)
VALUES
(2,1),
(1,3)

SELECT * FROM public.orders

SELECT c_name AS customers FROM public.customers
LEFT JOIN   public.orders ON c_id= customerid 
WHERE customerid IS NULL; 
