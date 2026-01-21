select * from retail_sales
where 
     transaction_id is null
     or
     sale_date is null
     or 
     sale_time is null
     or
     gender is null;
     
	select count(*) as total_sale from retail_sales; 
	select count(distinct customer_id) as total_sale from retail_sales;
    select distinct category from retail_sales;
    #1
    select *
    from retail_sales
    where sale_date = '2022-11-02';
    #2
    select *
    from retail_sales
    where category = 'clothing' 
    and
	date_format (sale_date, '%y-%m') = '2022-11'
    AND
    quantity>= 4;
    #3
    select
    category,
           sum(total_sale) as net_sales,
	       count(*) as total_orders
    from retail_sales
    group by 1; 
    #4
    select 
   round(avg(age), 2) as average_age
    from retail_sales
    where category = 'beauty';
    #5
    select * from retail_sales
    where total_sale >1000;
    #6
    select 
    category,
    gender,
   count(*) as total_trans
   from retail_sales
   group by
   category,
   gender
   order by 1;
   #7
   select 
    year(sale_date),
    month(sale_date),
    avg(total_sale) as avg_sale
   from retail_sales
   group by 1,2 
   order by 1, 3 desc;
   #8
   select 
   customer_id,
   sum(total_sale) as total_sales
   from retail_sales
   group by 1 
   order by 2 desc
   limit 5;
   #9
   select 
   category,
   count(distinct customer_id) as uniq_cust
   from retail_sales
   group by 1;
   #10
   
   with hourly_sale
   as 
   (
   select *,
    case 
    when hour(sale_time)<12 then 'morning shift'
	when hour(sale_time)between 12 and 17 then 'afternoon shift'
    else 'evening shift'
end as shift
    from retail_sales
 )
 select 
   shift,
   count(*) as total_orders
   from hourly_sale
   group by shift
#end of project
	       
    
    
     
     