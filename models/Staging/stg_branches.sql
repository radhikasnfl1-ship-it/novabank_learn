select 
    branch_id,
    branch_name,
    city,
    state,
    region,
    ifsc_code,
    opened_date
from {{source('core_banking', 'branches_raw')}}
qualify row_number() over(
    partition by branch_id
    order by _src_file desc, _src_row desc
) =1