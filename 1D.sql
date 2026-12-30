create view demo5 as SELECT distinct s.country , d.tmax_c as maxi , EXTRACT(YEAR FROM d.observation_date) as hronos  , d.tmin_c as mini , d.elevation_m as height
FROM stationsi  s JOIN  daily_temperaturesi d ON s.station_id=d.station_id
where   d.tmin_c >10 and s.country = 'Greece' and EXTRACT(YEAR FROM d.observation_date) < 20230 and d.tmax_c <10000 and d.elevation_m >2 
GROUP BY s.country ,d.observation_date ,d.tmin_c , d.tmax_c ,d.elevation_m
 ;

select count(*) from demo5

-- δεν εχω πιστει οτι δουλευει ομως
