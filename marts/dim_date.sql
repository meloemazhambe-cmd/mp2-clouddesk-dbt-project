
-- Dimension table: Date
-- Grain: One row per calendar date on which a ticket was opened.
-- Supports date-based business reporting.

{{ config(
    materialized = 'table'
) }}

WITH ticket_dates AS (

    SELECT DISTINCT
        TO_DATE(opened_at) AS date_day
    FROM {{ ref('stg_tickets') }}
    WHERE opened_at IS NOT NULL

),

final AS (

    SELECT
        date_day,

        DAY(date_day) AS day_number,

        MONTH(date_day) AS month_number,

        MONTHNAME(date_day) AS month_name,

        QUARTER(date_day) AS quarter_number,

        YEAR(date_day) AS year_number,

        DAYOFWEEKISO(date_day) AS day_of_week,

        DAYNAME(date_day) AS day_name,

        CASE
            WHEN DAYOFWEEKISO(date_day) IN (6, 7)
            THEN TRUE
            ELSE FALSE
        END AS is_weekend

    FROM ticket_dates

)

SELECT *
FROM final
