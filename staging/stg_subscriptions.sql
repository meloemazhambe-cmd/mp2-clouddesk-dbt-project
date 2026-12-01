
-- Staging model: Subscriptions
-- Cleans and standardizes raw subscription records.

WITH source AS (

    SELECT *
    FROM {{ source('clouddesk', 'SUBSCRIPTIONS') }}

),

renamed_and_cleaned AS (

    SELECT
        subscription_id::NUMBER AS subscription_id,

        account_id::NUMBER AS account_id,

        INITCAP(TRIM(plan)) AS plan,

        seats::NUMBER AS seats,

        mrr::NUMBER(12,2) AS mrr,

        LOWER(TRIM(status)) AS status,

        started_at AS started_at,

        updated_at AS updated_at

    FROM source

)

SELECT *
FROM renamed_and_cleaned
