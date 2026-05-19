ALTER TABLE atlanticfc.players
ADD COLUMN weekly_salary_euros INT64,
ADD COLUMN agent_commission_pct FLOAT64;

INSERT INTO atlanticfc.players 
(player_id, name, date_of_birth, nationality, position, jersey_number,
 contract_start, contract_end, weekly_salary_euros, agent_commission_pct)
VALUES
(11, 'Miguel Torres', '1999-07-18', 'Spanish', 'Defender', 2,
 '2024-07-01', '2028-06-30', 65000, 8.5);
