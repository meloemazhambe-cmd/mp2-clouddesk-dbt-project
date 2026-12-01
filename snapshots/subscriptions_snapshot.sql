
{% snapshot subscriptions_snapshot %}

{{
    config(
        unique_key='subscription_id',
        strategy='check',
        check_cols=['plan', 'seats', 'mrr']
    )
}}

SELECT
    subscription_id,
    account_id,
    plan,
    seats,
    mrr,
    status,
    started_at,
    updated_at

FROM {{ ref('stg_subscriptions') }}

{% endsnapshot %}
