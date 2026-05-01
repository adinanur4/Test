create database Test;
#1. Во вкладке "Данные об аудитории" информация 
#о пользователях, посетивших наше приложение в ноябре. Чему равен MAU продукта? 
select*from Danniye;

select
month(date) as activity_month,
count(DISTINCT user_id) as MAU
from danniye
group by month(date)
order by activity_month;

#2. Используя вкладку "Данные об аудитории", посчитайте, чему будет равен DAU 
with daily as (select
date,
count(DISTINCT user_id) as DAU
from danniye
group by date)
select avg(DAU)
from daily;

#3. Используя вкладку "Данные об аудитории", посчитайте, 
#чему будет равен retention первого дня у пользователей, пришедших в продукт 1 ноября 
with d1 as (select distinct user_id
    from danniye
    where date = '2023-11-01'),
d2 as (select distinct user_id
    from danniye
    where date = '2023-11-02')
select
count(d2.user_id) * 1.0 / count(d1.user_id) as d1_retention
from d1
left join d2 using(user_id);

#5.Во вкладке "Данные об аудитории" есть информация о том, сколько объявлений 
#посмотрел каждый пользователь (view_adverts). 
#Посчитайте пользовательскую конверсию в просмотр объявления за ноябрь? (в пользователях) 
with users as
(select user_id,
sum(view_adverts) as view
from danniye
where month(date)=11
group by user_id)

select count(case when view>0 then 1 end)*1.0/count(*)
from users;

#6.Используя информацию из вкладки "Данные об аудитории", 
#посчитайте среднее количество просмотренных объявлений на пользователя в ноябре
select*from danniye;
select
sum(view_adverts)*1.0/count(distinct user_id)
from danniye
where year(date)=2023 and month(date)=11;

#7. Мы провели опрос среди 2000 пользователей. 
#Из них 500 «критики», 1200 «сторонники» и 300 «нейтралы». 
#Посчитайте, чему будет равен NPS 
select ((1200 / 2000) - (500 / 2000))*100.0;
