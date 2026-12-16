{{ config(
    adapter = 'lakecompute'
) }}

with

source as (

    select * from {{ source('ecom_lake', 'raw_items') }} where _fivetran_deleted = false

),

renamed as (

    select

        ----------  ids
        id as order_item_id,
        order_id,
        sku as product_id

    from source

)

select * from renamed
