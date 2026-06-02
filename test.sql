-- This function uses a window function to find the % of share between Brnaded and Own Label 

select 
	b.brand_type, 
	sum(s.sales_value) as brand_sales,
	round(sum(s.sales_value) * 100 / sum(sum(s.sales_value)) over (), 2) as share_pct
from fact_sales s 
join dim_sku b 
	on s.sku_id = b.sku_id
group by b.brand_type;