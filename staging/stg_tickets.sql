

-- Staging model: Tickets
-- Cleans and standardizes raw support ticket records.

WITH source AS (

    SELECT *
    FROM {{ source('clouddesk', 'TICKETS') }}

),

renamed_and_cleaned AS (

    SELECT
        ticket_id::NUMBER AS ticket_id,

        account_id::NUMBER AS account_id,

        opened_at AS opened_at,

        closed_at AS closed_at,

        UPPER(TRIM(priority)) AS priority,

        INITCAP(TRIM(category)) AS category,

        LOWER(TRIM(status)) AS status,

        updated_at AS updated_at

    FROM source

)

SELECT *
FROM renamed_and_cleaned
