
-- Dimension table: Accounts
-- Grain: One row per account.
-- Provides descriptive information about CloudDesk customers.

{{ config(
    materialized = 'table'
) }}

WITH accounts AS (

    SELECT *
    FROM {{ ref('stg_accounts') }}

),

final AS (

    SELECT
        account_id,
        company_name,
        industry,
        region,
        signup_date,
        updated_at,

        YEAR(signup_date) AS signup_year,

        MONTH(signup_date) AS signup_month

    FROM accounts

)

SELECT *
FROM final
