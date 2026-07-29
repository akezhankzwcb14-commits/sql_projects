#Выведите сколько пользователей добавили книгу 'Coraline', 
#сколько пользователей прослушало больше 10%.

SELECT
  COUNT(*) AS total_added,
  COUNT(CASE 
           WHEN ac.progress > 0 AND (ac.progress / a.duration) > 0.1 
           THEN 1 
        END) AS more_than_10pct
FROM audiobooks a
JOIN audio_cards ac ON ac.audiobook_uuid = a.uuid
WHERE a.title = 'Coraline';

#проверил прогресс всех слушавших

SELECT
  ac.user_id,
 ROUND((ac.progress * 100.0) / a.duration, 1) AS listening_percent
  FROM audiobooks a
JOIN audio_cards ac ON ac.audiobook_uuid = a.uuid
WHERE a.title = 'Coraline';




#По каждой операционной системе и названию книги выведите количество пользователей,
#сумму прослушивания в часах, не учитывая тестовые прослушивания. 
SELECT l.os_name,a.title, COUNT(ac.user_id) as users_count,
ROUND(SUM(ac.progress) / 3600, 1) AS total_hours
FROM listenings l
JOIN audio_cards ac
ON ac.user_id = l.user_id
JOIN audiobooks a
ON a.uuid = ac.audiobook_uuid
WHERE l.is_test = 0
GROUP BY l.os_name, a.title
ORDER BY os_name;


#Найдите книгу, которую слушает больше всего людей. (тех кто закончил, не считал)

SELECT ac.audiobook_uuid, a.title, COUNT(ac.state) as listening_count
FROM AUDIO_CARDS ac
JOIN audiobooks a
ON ac.audiobook_uuid = a.uuid
WHERE ac.state = 'listening'
Group by ac.audiobook_uuid, a.title
ORDER BY listening_count DESC
LIMIT 1;


#Найдите книгу, которую чаще всего дослушивают до конца.

SELECT ac.audiobook_uuid, a.title, COUNT(ac.state) as listening_count
FROM AUDIO_CARDS ac
JOIN audiobooks a
ON ac.audiobook_uuid = a.uuid
WHERE ac.state = 'finished'
Group by ac.audiobook_uuid, a.title
ORDER BY listening_count DESC
LIMIT 1;
