# Write your MySQL query statement below
select round(count(distinct player_id)/(select count(distinct player_id) from Activity),2) AS fraction from Activity where(player_id,DATE_SUB(event_date,INTERVAL 1 DAY))
IN ( SELECT player_id,MIN(event_date) AS first_login FROM Activity group by player_id);