INSERT INTO atlanticfc.player_match_stats -- S7
WITH match_player_positions AS ( -- S4
    SELECT -- S3
        p.player_id,
        p.position,
        m.match_id,
        m.match_date,

        ROW_NUMBER() OVER (
            PARTITION BY m.match_id
            ORDER BY p.player_id
        ) AS player_position

    FROM atlanticfc.players p -- PDD Step 1
    CROSS JOIN (
        SELECT match_id, match_date
        FROM atlanticfc.matches
        ORDER BY match_date DESC
        LIMIT 10
    ) m
    WHERE p.player_id <= 14 -- S2
)

SELECT -- S6
    ROW_NUMBER() OVER () AS stat_id,
    player_id,
    match_id,

    -- Minutes played
    CASE
        WHEN player_position <= 11 THEN 90
        WHEN player_position <= 14 THEN CAST(10 + RAND() * 20 AS INT64)
        ELSE 0
    END AS minutes_played,

    -- Goals (position-weighted)
    CASE
        WHEN position = 'Forward' THEN CAST(RAND() * 3 AS INT64)
        WHEN position = 'Midfielder' THEN CAST(RAND() * 2 AS INT64)
        ELSE 0
    END AS goals,

    -- Assists
    CASE
        WHEN position IN ('Forward', 'Midfielder') THEN CAST(RAND() * 2 AS INT64)
        ELSE 0
    END AS assists,

    -- Shots
    CASE
        WHEN position = 'Forward' THEN CAST(RAND() * 5 AS INT64)
        WHEN position = 'Midfielder' THEN CAST(RAND() * 3 AS INT64)
        ELSE CAST(RAND() * 1 AS INT64)
    END AS shots_on_target,

    -- Passes
    CASE
        WHEN position = 'Midfielder' THEN CAST(40 + RAND() * 30 AS INT64)
        WHEN position = 'Defender' THEN CAST(30 + RAND() * 25 AS INT64)
        ELSE CAST(15 + RAND() * 15 AS INT64)
    END AS passes_completed,

    -- Defensive stats
    CASE
        WHEN position = 'Defender' THEN CAST(RAND() * 6 AS INT64)
        ELSE CAST(RAND() * 2 AS INT64)
    END AS tackles,

    CASE
        WHEN position = 'Defender' THEN CAST(RAND() * 5 AS INT64)
        ELSE CAST(RAND() * 2 AS INT64)
    END AS interceptions

FROM match_player_positions; -- S5
