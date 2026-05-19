CREATE TABLE atlanticfc.player_match_stats (
    stat_id INT64 NOT NULL,
    player_id INT64 NOT NULL,
    match_id INT64 NOT NULL,
    minutes_played INT64 NOT NULL,
    goals INT64 NOT NULL,
    assists INT64 NOT NULL,
    shots_on_target INT64 NOT NULL,
    passes_completed INT64 NOT NULL,
    tackles INT64 NOT NULL,
    interceptions INT64 NOT NULL
);
