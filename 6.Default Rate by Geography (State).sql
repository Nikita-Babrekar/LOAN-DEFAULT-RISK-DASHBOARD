USE bank;

SELECT
  addr_state AS state,
  COUNT(*) AS total_loans,
  ROUND(AVG(is_default) * 100, 2) AS default_rate_pct
FROM vw_loan_risk_base
WHERE addr_state IS NOT NULL AND TRIM(addr_state) <> ''
GROUP BY addr_state
HAVING COUNT(*) >= 500
ORDER BY default_rate_pct DESC;