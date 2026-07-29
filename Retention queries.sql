CREATE TABLE sf_events (
    record_date DATE,
    account_id VARCHAR(10),
    user_id VARCHAR(10)
);

SELECT * FROM sf_events;

WITH dec_2020 AS
	(SELECT DISTINCT account_id,
                   user_id
	FROM sf_events
	WHERE MONTH(record_date) = 12
	AND YEAR(record_date) = 2020 ),


max_date AS
	(SELECT user_id,
	MAX(record_date) AS max_date
	FROM sf_events
	GROUP BY user_id)

SELECT account_id,
	SUM(CASE
		WHEN max_date > '2020-12-31' THEN 1.0
		ELSE 0
			END) / COUNT(*) * 100.0 AS retention_dec,
	SUM(CASE
		WHEN max_date > '2020-12-31' THEN 1.0
		ELSE 0
			END) as sum_count,
	COUNT(*) as count_count
	FROM dec_2020
	JOIN max_date ON dec_2020.user_id = max_date.user_id
	GROUP BY account_id;

SELECT * FROM sf_events
WHERE user_id = 'U7';