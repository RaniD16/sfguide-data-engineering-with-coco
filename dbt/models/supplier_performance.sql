select
    s.s_suppkey as supplier_key,
    s.s_name as supplier_name,
    count(distinct l.l_orderkey) as total_orders,
    sum(l.l_extendedprice * (1 - l.l_discount)) as total_revenue,
    avg(l.l_discount) as average_discount
from {{ source('tpch', 'supplier') }} s
left join {{ source('tpch', 'lineitem') }} l
    on s.s_suppkey = l.l_suppkey
group by s.s_suppkey, s.s_name
