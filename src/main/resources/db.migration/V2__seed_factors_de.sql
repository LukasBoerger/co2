INSERT INTO emission_factor(country, category, unit, factor_kg_per_unit, source, valid_from)
VALUES ('DE', 'ELECTRICITY', 'kWh', 0.366, 'UBA 2024', '2025-01-01'),
       ('DE', 'TRAVEL_AUTO', 'km', 0.180, 'UBA', '2025-01-01'),
       ('DE', 'TRAVEL_TRAIN', 'km', 0.040, 'UBA', '2025-01-01'),
       ('DE', 'TRAVEL_PLANE_SHORT', 'km', 0.250, 'UBA', '2025-01-01'),
       ('DE', 'TRAVEL_PLANE_MED', 'km', 0.200, 'UBA', '2025-01-01'),
       ('DE', 'TRAVEL_PLANE_LONG', 'km', 0.150, 'UBA', '2025-01-01'),
       ('DE', 'FLEET_PETROL', 'L', 2.31, 'UBA', '2025-01-01'),
       ('DE', 'FLEET_DIESEL', 'L', 2.65, 'UBA', '2025-01-01'),
       ('DE', 'CLOUD_AWS', 'EUR', 0.30, 'Heuristik', '2025-01-01');
