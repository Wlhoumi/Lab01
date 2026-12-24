INSERT INTO trams (tram_no,depot_no,model,build_year,overhaul_date,total_seats,seated_seats,tram_length,bogie_count,section_count) VALUES
(1, 1, '71-931', 2011, NULL, 105, 31, 21, 3, 3),
(2, 2, 'AB-AB', 2012, NULL, 110, 32, 22, 3, 2),
(3, 3, 'LM-LM', 2013, NULL, 115, 33, 23, 2, 1),
(4, 1, '71-623', 2014, NULL, 120, 34, 24, 2, 1),
(5, 2, 'X-X', 2015, NULL, 125, 35, 25, 4, 3),
(6, 3, '71-931', 2016, NULL, 130, 36, 26, 3, 3),
(7, 1, 'AB-AB', 2017, NULL, 135, 37, 27, 3, 2),
(8, 2, 'LM-LM', 2018, NULL, 140, 38, 28, 2, 1),
(9, 3, '71-623', 2019, NULL, 145, 39, 29, 2, 1),
(10, 1, 'X-X', 2020, NULL, 150, 40, 30, 4, 3);

INSERT INTO track_occupancy (depot_no,track_no,arrival_time,departure_time,tram_no,additional_info) VALUES
(1, 1, CURRENT_DATE - INTERVAL '1 day' + INTERVAL '08:00', CURRENT_DATE - INTERVAL '1 day' + INTERVAL '18:00', 1, 'Учебная запись'),
(2, 2, CURRENT_DATE - INTERVAL '1 day' + INTERVAL '08:00', NULL, 2, 'Учебная запись'),
(3, 3, CURRENT_DATE - INTERVAL '1 day' + INTERVAL '08:00', CURRENT_DATE - INTERVAL '1 day' + INTERVAL '18:00', 3, 'Учебная запись'),
(1, 4, CURRENT_DATE - INTERVAL '1 day' + INTERVAL '08:00', CURRENT_DATE - INTERVAL '1 day' + INTERVAL '18:00', 4, 'Учебная запись'),
(2, 5, CURRENT_DATE - INTERVAL '1 day' + INTERVAL '08:00', CURRENT_DATE - INTERVAL '1 day' + INTERVAL '18:00', 5, 'Учебная запись'),
(3, 6, CURRENT_DATE - INTERVAL '1 day' + INTERVAL '08:00', CURRENT_DATE - INTERVAL '1 day' + INTERVAL '18:00', 6, 'Учебная запись'),
(1, 7, CURRENT_DATE - INTERVAL '1 day' + INTERVAL '08:00', NULL, 7, 'Учебная запись'),
(2, 8, CURRENT_DATE - INTERVAL '1 day' + INTERVAL '08:00', CURRENT_DATE - INTERVAL '1 day' + INTERVAL '18:00', 8, 'Учебная запись'),
(3, 9, CURRENT_DATE - INTERVAL '10 days' + INTERVAL '08:00', CURRENT_DATE - INTERVAL '10 days' + INTERVAL '18:00', 9, 'Учебная запись'),
(1, 10, CURRENT_DATE - INTERVAL '10 days' + INTERVAL '08:00', CURRENT_DATE - INTERVAL '10 days' + INTERVAL '18:00', 10, 'Учебная запись'),
(1, 11, CURRENT_DATE - INTERVAL '10 days' + INTERVAL '08:00', CURRENT_DATE - INTERVAL '10 days' + INTERVAL '18:00', 1, 'Учебная запись'),
(2, 12, CURRENT_DATE - INTERVAL '10 days' + INTERVAL '08:00', CURRENT_DATE - INTERVAL '10 days' + INTERVAL '18:00', 2, 'Учебная запись');
SELECT setval(pg_get_serial_sequence('trams', 'tram_no'), (SELECT MAX(tram_no) FROM trams));
