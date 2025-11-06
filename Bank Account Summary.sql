--BANK ACCOUNT SUMMARY

CREATE  TABLE BankAccountSummary(
AccountNumber NUMERIC,
AccountHolderName VARCHAR(50),
TransactionDate Date,
TransactionType VARCHAR(50),
TransactionAmount NUMERIC
)
SELECT*FROM public.bankaccountsummary

INSERT INTO public.bankaccountsummary(AccountNumber,AccountHolderName,TransactionDate,TransactionType,TransactionAmount) VALUES
(1001,'Ravi Sharma','2023-07-01','Deposit',5000.00),
(1001,'Ravi Sharma','2023-07-05','Withdrawal',1000.00),
(1001,'Ravi Sharma','2023-07-10','Deposit',2000.00),
(1002,'Priya Gupta','2023-07-02','Deposit',3000.00),
(1002,'Priya Gupta','2023-07-08','Withdrawal',500.00),
(1003,'Vikram Patel','2023-07-04','Deposit',10000.00),
(1003,'Vikram Patel','2023-07-09','Withdrawal',2000.00)

SELECT accountnumber,accountholdername,sum(
CASE
WHEN transactiontype='Deposit'THEN transactionamount
WHEN transactiontype='Withdrawal'THEN -transactionamount
ELSE 0
END
)
AS totalbalance FROM public.bankaccountsummary
GROUP BY accountnumber,accountholdername
