-- Find a bike that fits
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.cycles (id TEXT PRIMARY KEY, height BIGINT, parked BIGINT);

INSERT INTO unishop.cycles VALUES ('Blue', 70, 1), ('Red', 74, 0), ('Gold', 78, 1);

SELECT id, height, parked
FROM unishop.cycles
ORDER BY id;

SELECT id
FROM unishop.cycles
WHERE height >= 72
AND height <= 76
AND parked = 1;
