INSERT INTO atlanticfc.matches -- Step 4
SELECT -- Step 3
  ROW_NUMBER() OVER () AS match_id,
  /*

  match_id         |       week_offset
  -----------------|--------------------
  1                |       1
  38               |       38


  */
  -- Opponent cycling (19 teams, played twice)
  CASE MOD(week_offset, 19)
    WHEN 0 THEN 'Manchester City'
    WHEN 1 THEN 'Liverpool'
    WHEN 2 THEN 'Chelsea'
    WHEN 3 THEN 'Arsenal'
    WHEN 4 THEN 'Tottenham'
    WHEN 5 THEN 'Newcastle'
    WHEN 6 THEN 'Brighton'
    WHEN 7 THEN 'Aston Villa'
    WHEN 8 THEN 'West Ham'
    WHEN 9 THEN 'Crystal Palace'
    WHEN 10 THEN 'Wolves'
    WHEN 11 THEN 'Everton'
    WHEN 12 THEN 'Brentford'
    WHEN 13 THEN 'Fulham'
    WHEN 14 THEN 'Bournemouth'
    WHEN 15 THEN 'Nottingham Forest'
    WHEN 16 THEN 'Luton Town'
    WHEN 17 THEN 'Burnley'
    ELSE 'Sheffield United'
    END AS opponent,

  -- One match per week in the past
  -- entre aujourd'hui et 38semaines passées
  DATE_SUB(CURRENT_DATE(), INTERVAL week_offset WEEK) AS match_date,

  -- Alternate Home / Away
  CASE
    WHEN MOD(week_offset, 2) = 0 THEN 'Home'
    ELSE 'Away'
    END AS venue,

  -- Random but realistic scores
  goals_scored,
  goals_conceded,

  -- Result derived from scores
  CASE
    WHEN goals_scored > goals_conceded THEN 'Win'
    WHEN goals_scored < goals_conceded THEN 'Loss'
    ELSE 'Draw'
    END AS result
FROM -- tout part de cette CTE week_offset
  (
    SELECT -- S2
      week_offset, -- c'est ici que je boucle sur chque ligne
      CAST(RAND() * 5 AS INT64) AS goals_scored,
      /*
        RAND() * 5
        --> RAND() de 0 à 1
        max de 5 buts
        puis je cast en entier INT64
    */
      CAST(RAND() * 4 AS INT64) AS goals_conceded
    FROM UNNEST(GENERATE_ARRAY(1, 38)) AS week_offset  -- S1
    /*
        UNNEST -> génère moi une liste en mémoire week_offset que tu transformeras en lignes SQL
    */
  );
