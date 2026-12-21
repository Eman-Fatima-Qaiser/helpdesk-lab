-- Q1: Which devices need repair?
SELECT device_id, device_type, assigned_to FROM devices WHERE status = 'Repair';

-- Q2: How many devices are in each status?
SELECT status, COUNT(*) AS total FROM devices GROUP BY status ORDER BY total DESC;

-- Q3: Which spare devices can be given out?
SELECT device_id, device_type, assigned_to FROM devices WHERE status = 'Spare';
