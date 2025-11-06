CREATE TABLE email (
id NUMERIC,
namee VARCHAR(50),
email VARCHAR(50),
phone NUMERIC
)

INSERT INTO public.email (id,namee,email,phone)
VALUES
(1,'Rahul','rahul@exmple.com',9839473902),
(2,'Rohit','rohit@example.com',9883782971),
(3,'Suresh','rahul@exmple.com',7654321098),
(4,'Manish','manish@example.com',8927394619),
(5,'Amit','amit@example.com',9399303840),
(6,'Rahul','rahul@exmple.com',9737466147)

SELECT * FROM public.email

DELETE FROM email
WHERE id NOT IN 
(SELECT min(id) FROM email 
GROUP BY email)
