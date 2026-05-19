SELECT
    name,
    position,
    weekly_salary_euros,
    weekly_salary_euros * 52 AS annual_salary_euros
FROM atlanticfc.players
WHERE weekly_salary_euros IS NOT NULL
ORDER BY annual_salary_euros DESC;
