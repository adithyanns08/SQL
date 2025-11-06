--TABLE CREATION

CREATE TABLE AdsDetails (
adid NUMERIC,
Viewss NUMERIC,
clicks NUMERIC,
costt NUMERIC
)
--INSERT VALUE

INSERT INTO public.adsdetails(adid,viewss,clicks,costt)
VALUES
(1,1000,50,20.5),
(2,800,30,15.2),
(3,1200,80,25.7),
(4,600,20,10.9),
(5,1500,120,40.3)

SELECT * FROM public.adsdetails

--CALCULATION

SELECT adid,
round((clicks * 1.0/ viewss)* 100,1) AS CTR,
viewss,
clicks,
costt
FROM adsdetails
ORDER BY CTR DESC;
