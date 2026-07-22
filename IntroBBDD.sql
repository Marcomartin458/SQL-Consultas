-- 1. Escribe una consulta que recupere los Vuelos (flights) y su identificador que figuren con status On Time.

SELECT 
    flight_id

FROM flights
WHERE status = 'On Time';

-- 2. Escribe una consulta que extraiga todas las columnas de la tabla bookings y refleje todas las reservas que han supuesto una cantidad total mayor a 1.000.000 (Unidades monetarias).

SELECT 
    *

FROM bookings
WHERE total_amount > 1000000;

-- 3. Escribe una consulta que extraiga todas las columnas de los datos de los modelos de aviones disponibles (aircraft_data). Puede que os aparezca en alguna actualización como "aircrafts_data", revisad las tablas y elegid la que corresponda. (En mi la base de datos que descargué se llama "airplanes_data").

SELECT 
    *
FROM airplanes_data;

--4. Con el resultado anterior visualizado previamente, escribe una consulta que extraiga los identificadores de vuelo que han volado con un Boeing 737. (Código Modelo Avión = 733). (el código del avión es el que aparece en la tabla airplanes_data, en este caso es 7M7).

SELECT 
	f.flight_id 
FROM flights as f
INNER JOIN routes r
	ON f.route_no = r.route_no
INNER JOIN airplanes_data as a
	ON r.airplane_code = a.airplane_code
WHERE a.airplane_code= '7M7';

--5. Escribe una consulta que te muestre la información detallada de los tickets que han comprado las personas que se llaman Irina.

SELECT
	*
FROM tickets
WHERE passenger_name LIKE 'Irina %';

--6. Mostrar las ciudades con más de un aeropuerto.

SELECT
	city,
	COUNT(airport_code) AS num_aeropuertos
FROM airports_data
GROUP BY city
HAVING COUNT (airport_code) > 1;

-- 7. Mostrar el número de vuelos por modelo de avión.

SELECT
	a.model,
	COUNT (DISTINCT f.flight_id) as num_vuelos
FROM flights as f
INNER JOIN routes r
	ON f.route_no = r.route_no
INNER JOIN airplanes_data as a
	ON r.airplane_code = a.airplane_code
GROUP BY a.model;


-- 8. Reservas con más de un billete (varios pasajeros).

SELECT
	b.book_ref,
	COUNT(t.ticket_no) as num_billetes
FROM bookings as b
INNER JOIN tickets as t
	ON b.book_ref = t.book_ref
GROUP BY b.book_ref
HAVING COUNT(t.ticket_no) > 1
ORDER BY num_billetes DESC;

-- 9. Vuelos con retraso de salida superior a una hora.

SELECT
	*
FROM flights
WHERE (actual_departure-scheduled_departure)>'1 hour';




