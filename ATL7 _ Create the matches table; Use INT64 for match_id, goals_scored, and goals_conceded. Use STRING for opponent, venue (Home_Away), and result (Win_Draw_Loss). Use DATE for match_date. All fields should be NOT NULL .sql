CREATE TABLE atlanticfc.matches (
    match_id INT64 NOT NULL,
    opponent STRING NOT NULL,
    match_date DATE NOT NULL,
    venue STRING NOT NULL,           -- Home / Away
    goals_scored INT64 NOT NULL,
    goals_conceded INT64 NOT NULL,
    result STRING NOT NULL            -- Win / Draw / Loss
);
