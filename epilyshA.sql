
CREATE TABLE IF NOT EXISTS stations 
(
  station_id character varying(50),
  station_name character varying(50),
  country character varying(50),
  elevation_m decimal

);
COPY stations(station_id, station_name, country, elevation_m) 
FROM '/tmp/Stations.csv' DELIMITER ',' CSV HEADER;

CREATE TABLE IF NOT EXISTS daily_temperatures 
(
  
  station_id character varying(50),
  station_name character varying(50),
  country character varying(50),
  elevation_m decimal,
  observation_date DATE,
  tmin_c decimal,
  tmax_c decimal
 
);

COPY daily_temperatures(station_id, observation_date, tmin_c,tmax_c) 
FROM '/tmp/Daily_Temperatures.csv' DELIMITER ',' CSV HEADER;


CREATE TABLE IF NOT EXISTS stationsi 
(
  station_id character varying(50),
  station_name character varying(50),
  country character varying(50),
  elevation_m decimal

);
COPY stationsi(station_id, station_name, country, elevation_m) 
FROM '/tmp/Stations.csv' DELIMITER ',' CSV HEADER;
CREATE INDEX IF NOT EXISTS idx_country on stationsi(country);

CREATE TABLE IF NOT EXISTS daily_temperaturesi 
(
  
  station_id character varying(50),
  station_name character varying(50),
  country character varying(50),
  elevation_m decimal,
  observation_date DATE,
  tmin_c decimal,
  tmax_c decimal
 
);

COPY daily_temperaturesi(station_id, observation_date,tmin_c,tmax_c) 
FROM '/tmp/Daily_Temperatures.csv' DELIMITER ',' CSV HEADER;
CREATE INDEX IF NOT EXISTS idx_country on daily_temperaturesi(country);



SELECT country , count(daily_temperatures) 
FROM stations  s JOIN  daily_temperatures d ON s.station
GROUP BY stations.country;
