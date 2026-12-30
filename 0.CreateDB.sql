CREATE DATABASE bank;
USE bank;
SELECT loan_status, COUNT(*) AS total
FROM loans
GROUP BY loan_status;