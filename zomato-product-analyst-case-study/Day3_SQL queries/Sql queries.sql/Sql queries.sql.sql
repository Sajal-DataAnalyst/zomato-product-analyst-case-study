SELECT *from zomato;

SELECT COUNT(*) AS total_rows FROM zomato;

select 
sum((avg_delivery_time is null)::int) as missing_delivery,
sum((rating is null)::int) as missing_rating
from zomato;

SELECT user_id, COUNT(*) AS cnt
FROM zomato
GROUP BY user_id
HAVING COUNT(*) > 1;

SELECT count(distinct user_id) as total_users from zomato;


SELECT
  SUM(CASE WHEN repeat_user_flag = 1 THEN 1 ELSE 0 END) AS repeat_users,
  SUM(CASE WHEN repeat_user_flag = 0 THEN 1 ELSE 0 END) AS new_users,
  ROUND(100.0 * SUM(CASE WHEN repeat_user_flag = 1 THEN 1 ELSE 0 END) / COUNT(*),2) AS repeat_pct
FROM zomato;



SELECT ROUND(AVG(order_count)::numeric,2) AS avg_order_frequency FROM zomato;


SELECT ROUND(AVG(cancellation_flag)::numeric * 100, 2) AS cancellation_percentage FROM zomato;


SELECT 
  CASE 
    WHEN avg_delivery_time <= 20 THEN '0-20'
    WHEN avg_delivery_time <= 30 THEN '21-30'
    WHEN avg_delivery_time <= 40 THEN '31-40'
    ELSE '40+'
  END AS bucket,
  COUNT(*) AS users
FROM zomato
GROUP BY bucket
ORDER BY bucket;




SELECT location, SUM(order_count) AS total_orders
FROM zomato
GROUP BY location
ORDER BY total_orders DESC
LIMIT 5;




SELECT ROUND(avg_delivery_time) AS delivery_time_rounded, 
       ROUND(AVG(rating)::numeric,2) AS avg_rating,
       COUNT(*) AS n
FROM zomato
WHERE rating IS NOT NULL
GROUP BY ROUND(avg_delivery_time)
ORDER BY delivery_time_rounded;





