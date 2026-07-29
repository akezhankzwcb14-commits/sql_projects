#Напишите запрос SQL, выводящий одним числом количество уникальных пользователей в этой таблице в период с 2023-11-07 по 2023-11-15

SELECT COUNT(DISTINCT user_id) AS unique_users
FROM users
WHERE date BETWEEN '2023-11-07' AND '2023-11-15';

#Определите пользователя, который за весь период посмотрел наибольшее количество объявлений. 

select user_id, SUM(view_adverts) as max 
from users
GROUP BY user_id
Order by max desc
LIMIT 1;

#Определите день с наибольшим средним количеством просмотренных рекламных объявлений на пользователя, 
#но учитывайте только дни с более чем 500 уникальными пользователями.

SELECT date, avg(view_adverts) as avg_adverts, count(DISTINCT user_id) as users
from users
group by date
having users > 500
order by avg_adverts desc
LIMIT 1;

#Напишите запрос возвращающий LT (продолжительность присутствия пользователя на сайте) по каждому пользователю. Отсортировать LT по убыванию.

SELECT user_id, DATEDIFF(MAX(date), MIN(date)) AS LT
FROM users
GROUP BY user_id
ORDER BY LT DESC;

#Для каждого пользователя подсчитайте среднее количество просмотренной рекламы за день, 
#а затем выясните, у кого самый высокий средний показатель среди тех, кто был активен как минимум в 5 разных дней.

SELECT user_id, ROUND(avg(view_adverts)) as avg_view 
FROM users
group by user_id
HAVING COUNT(DISTINCT date)<=5
order by avg_view DESC
LIMIT 1;




