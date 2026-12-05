




-- QUERY 1: Total number of tickets

SELECT COUNT(*) AS total_tickets
FROM itsm_tickets;


-- QUERY 2: Display sample records

SELECT *
FROM itsm_tickets
LIMIT 10;


-- QUERY 3: Verify table columns and data types

SELECT
    column_name,
    data_type
FROM information_schema.columns
WHERE table_name = 'itsm_tickets'
ORDER BY ordinal_position;




-- QUERY 4: Ticket distribution by status

SELECT
    status,
    COUNT(*) AS total_tickets
FROM itsm_tickets
GROUP BY status
ORDER BY total_tickets DESC;


-- QUERY 5: Ticket distribution by priority

SELECT
    priority,
    COUNT(*) AS total_tickets
FROM itsm_tickets
GROUP BY priority
ORDER BY total_tickets DESC;


-- QUERY 6: Ticket distribution by source

SELECT
    source,
    COUNT(*) AS total_tickets
FROM itsm_tickets
GROUP BY source
ORDER BY total_tickets DESC;


-- QUERY 7: Ticket distribution by topic

SELECT
    topic,
    COUNT(*) AS total_tickets
FROM itsm_tickets
GROUP BY topic
ORDER BY total_tickets DESC;


-- QUERY 8: Ticket distribution by agent group

SELECT
    agent_group,
    COUNT(*) AS total_tickets
FROM itsm_tickets
GROUP BY agent_group
ORDER BY total_tickets DESC;


-- QUERY 9: Ticket distribution by country

SELECT
    country,
    COUNT(*) AS total_tickets
FROM itsm_tickets
GROUP BY country
ORDER BY total_tickets DESC;


-- QUERY 10: Ticket distribution by support level

SELECT
    support_level,
    COUNT(*) AS total_tickets
FROM itsm_tickets
GROUP BY support_level
ORDER BY total_tickets DESC;


-- QUERY 11: Customer satisfaction distribution

SELECT
    survey_results,
    COUNT(*) AS total_tickets
FROM itsm_tickets
GROUP BY survey_results
ORDER BY total_tickets DESC;


-- QUERY 12: Ticket distribution by product group

SELECT
    product_group,
    COUNT(*) AS total_tickets
FROM itsm_tickets
GROUP BY product_group
ORDER BY total_tickets DESC;



-- QUERY 13: Average resolution time in hours

SELECT
    ROUND(
        AVG(EXTRACT(EPOCH FROM (resolution_time - created_time)) / 3600)::numeric,
        2
    ) AS avg_resolution_hours
FROM itsm_tickets
WHERE resolution_time IS NOT NULL;


-- QUERY 14: Average first response time in hours

SELECT
    ROUND(
        AVG(EXTRACT(EPOCH FROM (first_response_time - created_time)) / 3600)::numeric,
        2
    ) AS avg_first_response_hours
FROM itsm_tickets
WHERE first_response_time IS NOT NULL;


-- QUERY 15: Average resolution time by priority

SELECT
    priority,
    COUNT(*) AS total_tickets,
    ROUND(
        AVG(EXTRACT(EPOCH FROM (resolution_time - created_time)) / 3600)::numeric,
        2
    ) AS avg_resolution_hours
FROM itsm_tickets
WHERE resolution_time IS NOT NULL
GROUP BY priority
ORDER BY avg_resolution_hours DESC;


-- QUERY 16: Average resolution time by agent group

SELECT
    agent_group,
    COUNT(*) AS total_tickets,
    ROUND(
        AVG(EXTRACT(EPOCH FROM (resolution_time - created_time)) / 3600)::numeric,
        2
    ) AS avg_resolution_hours
FROM itsm_tickets
WHERE resolution_time IS NOT NULL
GROUP BY agent_group
ORDER BY avg_resolution_hours;


-- QUERY 17: Average resolution time by country

SELECT
    country,
    COUNT(*) AS total_tickets,
    ROUND(
        AVG(EXTRACT(EPOCH FROM (resolution_time - created_time)) / 3600)::numeric,
        2
    ) AS avg_resolution_hours
FROM itsm_tickets
WHERE resolution_time IS NOT NULL
GROUP BY country
ORDER BY avg_resolution_hours DESC;



-- QUERY 18: First response SLA distribution

SELECT
    sla_for_first_response,
    COUNT(*) AS total_tickets
FROM itsm_tickets
GROUP BY sla_for_first_response;


-- QUERY 19: Resolution SLA distribution

SELECT
    sla_for_resolution,
    COUNT(*) AS total_tickets
FROM itsm_tickets
GROUP BY sla_for_resolution;



-- QUERY 20: Monthly ticket trend

SELECT
    TO_CHAR(created_time, 'YYYY-MM') AS ticket_month,
    COUNT(*) AS total_tickets
FROM itsm_tickets
GROUP BY TO_CHAR(created_time, 'YYYY-MM')
ORDER BY ticket_month;


-- QUERY 21: Daily ticket trend

SELECT
    DATE(created_time) AS ticket_date,
    COUNT(*) AS total_tickets
FROM itsm_tickets
GROUP BY DATE(created_time)
ORDER BY ticket_date;


-- QUERY 22: Top 10 busiest ticket days

SELECT
    DATE(created_time) AS ticket_date,
    COUNT(*) AS total_tickets
FROM itsm_tickets
GROUP BY DATE(created_time)
ORDER BY total_tickets DESC
LIMIT 10;


-- QUERY 23: Top agents by ticket workload

SELECT
    agent_name,
    COUNT(*) AS total_tickets
FROM itsm_tickets
GROUP BY agent_name
ORDER BY total_tickets DESC
LIMIT 10;


-- QUERY 24: Agents with the lowest average resolution time

SELECT
    agent_name,
    COUNT(*) AS total_tickets,
    ROUND(
        AVG(EXTRACT(EPOCH FROM (resolution_time - created_time)) / 3600)::numeric,
        2
    ) AS avg_resolution_hours
FROM itsm_tickets
WHERE resolution_time IS NOT NULL
GROUP BY agent_name
HAVING COUNT(*) >= 100
ORDER BY avg_resolution_hours
LIMIT 10;


-- QUERY 25: Customer satisfaction by agent

SELECT
    agent_name,
    COUNT(*) AS total_tickets,
    COUNT(*) FILTER (
        WHERE survey_results = 'Satisfied'
    ) AS satisfied_tickets,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE survey_results = 'Satisfied'
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS satisfaction_percentage
FROM itsm_tickets
GROUP BY agent_name
ORDER BY satisfaction_percentage DESC
LIMIT 10;




-- QUERY 26: Check missing resolution timestamps

SELECT
    COUNT(*) FILTER (
        WHERE resolution_time IS NULL
    ) AS missing_resolution_records
FROM itsm_tickets;


-- QUERY 27: Identify active and pending tickets

SELECT
    status,
    COUNT(*) AS total_tickets
FROM itsm_tickets
WHERE status IN ('New', 'Open', 'In Progress')
GROUP BY status
ORDER BY total_tickets DESC;




-- QUERY 28: Average resolution time by topic

SELECT
    topic,
    COUNT(*) AS total_tickets,
    ROUND(
        AVG(EXTRACT(EPOCH FROM (resolution_time - created_time)) / 3600)::numeric,
        2
    ) AS avg_resolution_hours
FROM itsm_tickets
WHERE resolution_time IS NOT NULL
GROUP BY topic
ORDER BY avg_resolution_hours DESC;


-- QUERY 29: Customer satisfaction by priority

SELECT
    priority,
    COUNT(*) AS total_tickets,
    COUNT(*) FILTER (
        WHERE survey_results = 'Satisfied'
    ) AS satisfied_tickets,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE survey_results = 'Satisfied'
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS satisfaction_percentage
FROM itsm_tickets
GROUP BY priority
ORDER BY satisfaction_percentage DESC;




-- QUERY 30: Overall ticket summary

SELECT
    COUNT(*) AS total_tickets,

    COUNT(*) FILTER (
        WHERE status IN ('New', 'Open', 'In Progress')
    ) AS active_tickets,

    COUNT(*) FILTER (
        WHERE status IN ('Resolved', 'Closed')
    ) AS completed_tickets,

    ROUND(
        AVG(EXTRACT(EPOCH FROM (resolution_time - created_time)) / 3600)::numeric,
        2
    ) AS avg_resolution_hours,

    ROUND(
        AVG(EXTRACT(EPOCH FROM (first_response_time - created_time)) / 3600)::numeric,
        2
    ) AS avg_first_response_hours

FROM itsm_tickets;


-- QUERY 31: Ticket status percentage

SELECT
    status,
    COUNT(*) AS total_tickets,
    ROUND(
        100.0 * COUNT(*) / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM itsm_tickets
GROUP BY status
ORDER BY total_tickets DESC;


-- QUERY 32: Overall customer satisfaction summary

SELECT
    COUNT(*) AS total_tickets,

    COUNT(*) FILTER (
        WHERE survey_results = 'Satisfied'
    ) AS satisfied_tickets,

    COUNT(*) FILTER (
        WHERE survey_results = 'Neutral'
    ) AS neutral_tickets,

    COUNT(*) FILTER (
        WHERE survey_results = 'Dissatisfied'
    ) AS dissatisfied_tickets,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE survey_results = 'Satisfied'
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS satisfaction_percentage

FROM itsm_tickets;


