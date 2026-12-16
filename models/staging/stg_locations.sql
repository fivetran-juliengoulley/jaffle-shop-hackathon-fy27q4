{{ config(
    adapter = 'lakecompute'
) }}

with

source as (

    select * from {{ source('ecom_lake', 'raw_stores') }} where _fivetran_deleted = false

),

renamed as (

    select

        ----------  ids
        id as location_id,

        ---------- text
        name as location_name,

        ---------- numerics
        tax_rate,

        ---------- timestamps
        {{ dbt.date_trunc('day', 'opened_at') }} as opened_date

    from source

)

select * from renamed
