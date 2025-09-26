
--Денна агрегована статистика по групах
Drop VIEW v_user_activity

CREATE OR REPLACE VIEW v_daily_agg AS
SELECT
    d.date,
    u.group_id,
    g.group_label,
    COUNT(*) AS total_rows,
    SUM(d.converted) AS conversions,
    ROUND(100.0 * SUM(d.converted) / COUNT(*), 2) AS conversion_rate
FROM daily d
JOIN user_table u ON d.user_id = u.user_id
JOIN group_table g ON u.group_id = g.group_id
GROUP BY d.date, u.group_id, g.group_label
ORDER BY d.date, u.group_id;

SELECT*
FROM v_daily_agg 

--повна інформація про користувачів

CREATE OR REPLACE VIEW v_user_overview AS
SELECT
    u.user_id,
    u.days_on_product,
    d.device_name,
    c.country_code,
    g.group_label
FROM user_table u
JOIN device d ON u.device_id = d.device_id
JOIN country c ON u.country_id = c.country_id
JOIN group_table g ON u.group_id = g.group_id;

SELECT*
FROM v_user_overview 


--конверсії по пристроях

CREATE OR REPLACE VIEW v_conversion_by_device AS
SELECT
    dv.device_name,
    COUNT(*) AS total_rows,
    SUM(d.converted) AS conversions,
    ROUND(100.0 * SUM(d.converted) / COUNT(*), 2) AS conversion_rate
FROM daily d
JOIN user_table u ON d.user_id = u.user_id
JOIN device dv ON u.device_id = dv.device_id
GROUP BY dv.device_name
ORDER BY conversion_rate DESC;


SELECT*
FROM v_conversion_by_device


--конверсії по країнах

CREATE OR REPLACE VIEW v_conversion_by_country AS
SELECT
    c.country_code,
    COUNT(*) AS total_rows,
    SUM(d.converted) AS conversions,
    ROUND(100.0 * SUM(d.converted) / COUNT(*), 2) AS conversion_rate
FROM daily d
JOIN user_table u ON d.user_id = u.user_id
JOIN country c ON u.country_id = c.country_id
GROUP BY c.country_code
ORDER BY conversion_rate DESC;

SELECT*
FROM v_conversion_by_country


--денні конверсії по групах та пристроях

CREATE OR REPLACE VIEW v_group_device_daily AS
SELECT
    d.date,
    g.group_label,
    dv.device_name,
    COUNT(*) AS total_rows,
    SUM(d.converted) AS conversions,
    ROUND(100.0 * SUM(d.converted) / COUNT(*), 2) AS conversion_rate
FROM daily d
JOIN user_table u ON d.user_id = u.user_id
JOIN group_table g ON u.group_id = g.group_id
JOIN device dv ON u.device_id = dv.device_id
GROUP BY d.date, g.group_label, dv.device_name
ORDER BY d.date, g.group_label, dv.device_name;

SELECT*
FROM v_group_device_daily

--денні конверсії по групах та країнах

CREATE OR REPLACE VIEW v_group_country_daily AS
SELECT
    d.date,
    g.group_label,
    c.country_code,
    COUNT(*) AS total_rows,
    SUM(d.converted) AS conversions,
    ROUND(100.0 * SUM(d.converted) / COUNT(*), 2) AS conversion_rate
FROM daily d
JOIN user_table u ON d.user_id = u.user_id
JOIN group_table g ON u.group_id = g.group_id
JOIN country c ON u.country_id = c.country_id
GROUP BY d.date, g.group_label, c.country_code
ORDER BY d.date, g.group_label, c.country_code;

SELECT*
FROM v_group_country_daily

--активність користувачів по днях

CREATE OR REPLACE VIEW v_user_activity AS
SELECT
    u.user_id,
    u.group_id,
    g.group_label,
    COUNT(*) AS total_rows,
    SUM(d.converted) AS total_conversions,
    ROUND(100.0 * SUM(d.converted) / COUNT(*), 2) AS conversion_rate
FROM user_table u
LEFT JOIN daily d ON u.user_id = d.user_id
JOIN group_table g ON u.group_id = g.group_id
GROUP BY u.user_id, u.group_id, g.group_label
ORDER BY total_conversions DESC;

SELECT*
FROM v_user_activity