#Вы— аналитик в музыкальном стриминговом сервисе Spotify. Маркетинг хочет понять, насколько выгодно привлекать новых пользователей и каковы средние доходы от разных групп.

#Используйте spotify_db.sql для анализа.
SELECT * from payments;
SELECT * from subscriptions;
SELECT * from users;
 #Задания :

#1. Рассчитайте ARPU.

#Сколько в среднем денег приносит один пользователь (включая и тех, кто ничего не платил)?
#Решил сперва как сам понял, а второе решение как на видео.
#1
SELECT 
    COALESCE(SUM(p.amount), 0) AS total,
    COUNT(DISTINCT u.user_id) AS total_users,
    COALESCE(SUM(p.amount), 0) / COUNT(DISTINCT u.user_id) AS ARPU
FROM
    users AS u
        LEFT JOIN
    payments AS p ON p.user_id = u.user_id;

#2
SELECT 
    SUM(CASE
        WHEN p.amount IS NOT NULL THEN p.amount
        ELSE 0
    END) AS total_revenue,
    COUNT(DISTINCT u.user_id) AS total_active_users,
    SUM(CASE
        WHEN p.amount IS NOT NULL THEN p.amount
        ELSE 0
    END) / COUNT(DISTINCT u.user_id) AS ARPU
FROM
    users u
        LEFT JOIN
    payments p ON u.user_id = p.user_id;
    
#2. Рассчитайте ARPPU.

#Сколько в среднем приносит один платящий пользователь?

SELECT 
    COALESCE(SUM(p.amount), 0) AS total,
    COUNT(DISTINCT u.user_id) AS total_users,
    COALESCE(SUM(p.amount), 0) / COUNT(DISTINCT u.user_id) AS ARPPU
FROM
    users AS u
        JOIN
    payments AS p ON p.user_id = u.user_id;


#3. Найдите долю платящих пользователей.

#Какой процент пользователей совершал хотя бы один платёж?


SELECT 
    COUNT(DISTINCT u.user_id) AS total_users,
    COUNT(DISTINCT p.user_id) AS paying_users,
    COUNT(DISTINCT p.user_id) / COUNT(DISTINCT u.user_id) * 100 AS paying_users_ratio
FROM
    users AS u
        LEFT JOIN
    payments AS p ON p.user_id = u.user_id;


#4. Сравните ARPU и ARPPU.

SELECT 
    COALESCE(SUM(p.amount), 0) AS total,
    COUNT(DISTINCT u.user_id) AS total_users,
    COALESCE(SUM(p.amount), 0) / COUNT(DISTINCT u.user_id) AS ARPU
FROM
    users AS u
        LEFT JOIN
    payments AS p ON p.user_id = u.user_id 

UNION 

SELECT 
    COALESCE(SUM(p.amount), 0) AS total,
    COUNT(DISTINCT u.user_id) AS total_users,
    COALESCE(SUM(p.amount), 0) / COUNT(DISTINCT u.user_id) AS ARPPU
FROM
    users AS u
        JOIN
    payments AS p ON p.user_id = u.user_id


#В чём разница и почему ARPPU всегда выше?(напишите ответ в комментарии)

#ARPPU всегда выше ARPU, поскольку учитывает только совершавших платеж пользователей, в то время как ARPU считает общее среднее по всем
#пользователям. Он нужен для того, чтобы понять, сколько потенциально принесут новые пользователи учитывая то, что не все из них будут
#покупать платную версию подписки. 