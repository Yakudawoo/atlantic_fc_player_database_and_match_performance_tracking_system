WITH ranked_matches AS (
    SELECT
        s.player_id,
        s.goals,
        s.assists,
        m.match_date,
        ROW_NUMBER() OVER (
            PARTITION BY s.player_id
            ORDER BY m.match_date DESC
        ) AS match_rank
    FROM atlanticfc.player_match_stats s
    JOIN atlanticfc.matches m
        ON s.match_id = m.match_id
),

last_5_matches AS (
    SELECT *
    FROM ranked_matches
    WHERE match_rank <= 5
)

SELECT
    p.player_id,
    p.name,
    p.position,
    SUM(l.goals) AS goals_last_5,
    SUM(l.assists) AS assists_last_5
FROM last_5_matches l
JOIN atlanticfc.players p
    ON p.player_id = l.player_id
GROUP BY
    p.player_id,
    p.name,
    p.position
HAVING
    (p.position = 'Forward' AND SUM(l.goals) < 2)
 OR (p.position = 'Midfielder' AND SUM(l.assists) < 1)
ORDER BY p.position, p.name;
