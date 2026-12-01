

-- Staging model: Users
-- Cleans and standardizes raw user records.

WITH source AS (

    SELECT *
    FROM {{ source('clouddesk', 'USERS') }}

),

renamed_and_cleaned AS (

    SELECT
        user_id::NUMBER AS user_id,

        account_id::NUMBER AS account_id,

        LOWER(TRIM(email)) AS email,

        LOWER(TRIM(role)) AS role,

        created_at AS created_at,

        last_login AS last_login,

        updated_at AS updated_at

    FROM source

)

SELECT *
FROM renamed_and_cleaned
