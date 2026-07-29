#Напишите запрос, который вернёт список уникальных категорий товаров (GOODS_TYPE). Какое количество уникальных категорий товаров вернёт запрос?
#ответ: 4 
select COUNT(distinct goods_type)
from t_tab1; 

#Напишите запрос, который вернет суммарное количество и суммарную стоимость проданных мобильных телефонов.
# Какое суммарное количество и суммарную стоимость вернул запрос?
#Ответ:  5 шт и 640000 

SELECT SUM(amount) as mobilephones_total, SUM(quantity) as mobilephones_count
from t_tab1
where goods_type = 'Mobile_phone'
group by goods_type;



#Напишите запрос, который вернёт список сотрудников с заработной платой > 100000. Какое кол-во сотрудников вернул запрос? 
#ответ: 3 сотрудника
SELECT name, salary, COUNT(*) OVER() AS total_rows
from t_tab2
where salary > 100000;


#Напишите запрос, который вернёт минимальный и максимальный возраст сотрудников, а также минимальную и максимальную заработную плату.
SELECT 
MIN(age) as min_age, MAX(age) as max_age, 
MIN(salary) as min_salary, MAX(salary) as max_salary
from t_tab2;

#Напишите запрос, который вернёт среднее количество проданных клавиатур и принтеров.
SELECT round(avg(quantity),1) as avg_qty
from t_tab1
where goods_type = 'PRINTER' + 'KEYBOARD'; 

#Напишите запрос, который вернёт имя сотрудника и суммарную стоимость проданных им товаров.
SELECT seller_name, SUM(amount) as sum_amount
from t_tab1
group by seller_name;

#Напишите запрос, который вернёт имя сотрудника, тип товара, кол-во товара, стоимость товара, заработную плату и возраст сотрудника MIKE

SELECT seller_name, goods_type, quantity, amount, salary, age
from t_tab1 t1
join t_tab2 t2
on t1.seller_name = t2.name
where t2.name = 'MIKE';

#Напишите запрос, который вернёт имя и возраст сотрудника, который ничего не продал. Сколько таких сотрудников? 
#Ответ: таких нету

SELECT seller_name, age,sum(amount) as amount
from t_tab1 t1
join t_tab2 t2
on t1.seller_name = t2.name 
where amount = 0 or NULL
group by seller_name, age;



#Напишите запрос, который вернёт имя сотрудника и его заработную плату с возрастом меньше 26 лет? Какое количество строк вернул запрос?
#ответ: 3 строки

SELECT name,salary, count(*) over() as total_rows
from t_tab2
where age < 26;



#Сколько строк вернёт следующий запрос:
# 0 строк

SELECT * FROM T_TAB1 t
JOIN T_TAB2 t2 ON t2.name = t.seller_name
WHERE t2.name = 'RITA';



