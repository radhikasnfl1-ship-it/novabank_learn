{{
    config(
        materialized="view",
        tags=["daily"]
    )
}}

SELECT
    region,
    COUNT(*) AS branch_count,
    COUNT(DISTINCT city) AS city_count,
    MIN(opened_date) AS first_opened_date

FROM {{ ref('stg_branches') }}

GROUP BY region