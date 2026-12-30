Drop view if exists search ;
create view search as SELECT distinct s.station_id ,  d.tmax_c , count(d.observation_date) as numb
FROM stationsi  s JOIN  daily_temperaturesi d ON s.station_id=d.station_id
where   EXTRACT(YEAR FROM d.observation_date) < 2026 and EXTRACT(YEAR FROM d.observation_date) > 2022 and d.tmax_c >30
GROUP BY d.observation_date ,s.station_id ,d.tmax_c
 ;

select station_id , max(numb) 
from search
group by station_id
fetch first 1 row only;


--εστω οτι αυτό πληρεί και το πεμπτο sql query αντε ναδουμε τι πετυχαμε
