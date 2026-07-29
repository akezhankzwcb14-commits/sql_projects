#Вы— аналитик музыкального стриминг-сервиса Spotify. 
#Ваша задача — проанализировать пользовательскую активность и удержание клиентов.
#Используйте spotify_db.sql для анализа.
#Задания:

#1. Напишите SQL-запрос, который покажет количество DAU (уникальных пользователей в день).

SELECT  DISTINCT COUNT(user_id) as count, DATE(payment_date) as day
		from payments
        group by DATE(payment_date)
        order by day ASC;



#2. Сгруппируйте пользователей по неделям и рассчитай WAU.

SELECT  DISTINCT COUNT(user_id) as count,WEEK(payment_date) as week
		from payments
        group by WEEK(payment_date)
        order by week ASC;

#3. Сделайте аналогичный запрос для MAU.

SELECT  DISTINCT COUNT(user_id) as count,MONTH(payment_date) as month
		from payments
        group by MONTH(payment_date)
        order by month ASC;

#4. Найдите процент удержанных пользователей (Retention Rate).

with mindate as (SELECT user_id, MIN(payment_date) as mindate
		from payments
        group by user_id)

, maxdate as (SELECT user_id, MAX(payment_date) as maxdate
		from payments
        group by user_id)
        
SELECT SUM(CASE
				WHEN max.maxdate > min.mindate
				THEN 1 ELSE 0 END) / COUNT(*) * 100 AS retantion_rate,
		SUM(CASE
				WHEN max.maxdate > min.mindate
				THEN 1 ELSE 0 END) AS retained_users,
				COUNT(*) AS total_users
			from mindate as min
            join maxdate as max on min.user_id = max.user_id;

#5. Найдите процент потерянных пользователей (Churn Rate).


with mindate as (SELECT user_id, MIN(payment_date) as mindate
		from payments
        group by user_id)

, maxdate as (SELECT user_id, MAX(payment_date) as maxdate
		from payments
        group by user_id)
        
        
	SELECT SUM(CASE
				WHEN max.maxdate = min.mindate
				THEN 1 ELSE 0 END) / COUNT(*) * 100 AS churn_rate,
		SUM(CASE
				WHEN max.maxdate = min.mindate
				THEN 1 ELSE 0 END) AS left_users,
				COUNT(*) AS total_users
			from mindate as min
            join maxdate as max on min.user_id = max.user_id;
        

