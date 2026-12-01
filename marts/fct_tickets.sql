
-- Fact table: Tickets
-- Grain: One row per support ticket.
-- Stores ticket details and resolution metrics.

{{ config(
    materialized = 'table'
) }}

WITH enriched_tickets AS (

    SELECT *
    FROM {{ ref('int_tickets_enriched') }}

),

final AS (

    SELECT
        ticket_id,
        account_id,

        company_name,
        industry,
        region,

        opened_at,
        closed_at,

        priority,
        category,
        status,

        resolution_hours,

        CASE
            WHEN closed_at IS NULL THEN 'Open'
            ELSE 'Closed'
        END AS ticket_resolution_status,

        updated_at

    FROM enriched_tickets

)

SELECT *
FROM final
