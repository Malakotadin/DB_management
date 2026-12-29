SELECT distinct s.country , count(d.observation_date) as dob , EXTRACT(YEAR FROM d.observation_date) AS ob_year
FROM stationsi  s JOIN  daily_temperaturesi d ON s.station_id=d.station_id
GROUP BY s.country ,d.observation_date
order by dob ;
