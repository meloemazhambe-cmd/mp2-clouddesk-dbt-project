
-- Custom data quality test:
-- A ticket cannot be closed before it was opened.
--
-- The test returns any tickets that violate this rule.
-- An empty result means the test passes.

SELECT
    ticket_id,
    account_id,
    opened_at,
    closed_at

FROM {{ ref('fct_tickets') }}

WHERE
    opened_at IS NOT NULL
    AND closed_at IS NOT NULL
    AND closed_at < opened_at
