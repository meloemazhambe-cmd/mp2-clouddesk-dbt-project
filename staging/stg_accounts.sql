

-- Staging model: Accounts
-- Cleans and standardizes raw account records.

WITH source AS (

    SELECT *
    FROM {{ source('clouddesk', 'ACCOUNTS') }}

),

renamed_and_cleaned AS (

    SELECT
        account_id::NUMBER AS account_id,

        TRIM(company_name) AS company_name,

        NULLIF(TRIM(industry), '') AS industry,

        UPPER(TRIM(region)) AS region,

        signup_date AS signup_date,

        updated_at AS updated_at

    FROM source

)

SELECT *
FROM renamed_and_cleaned
