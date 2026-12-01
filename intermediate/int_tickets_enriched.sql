
-- Intermediate model: Enriched Tickets
-- Combines ticket and account information.
-- Calculates ticket resolution time in hours.

WITH tickets AS (

    SELECT *
    FROM {{ ref('stg_tickets') }}

),

accounts AS (

    SELECT *
    FROM {{ ref('stg_accounts') }}

),

enriched_tickets AS (

    SELECT
        tickets.ticket_id,
        tickets.account_id,

        accounts.company_name,
        accounts.industry,
        accounts.region,

        tickets.opened_at,
        tickets.closed_at,

        tickets.priority,
        tickets.category,
        tickets.status,

        CASE
            WHEN tickets.closed_at IS NOT NULL
            THEN DATEDIFF(
                'second',
                tickets.opened_at,
                tickets.closed_at
            ) / 3600.0
            ELSE NULL
        END AS resolution_hours,

        tickets.updated_at

    FROM tickets

    LEFT JOIN accounts
        ON tickets.account_id = accounts.account_id

)

SELECT *
FROM enriched_tickets
