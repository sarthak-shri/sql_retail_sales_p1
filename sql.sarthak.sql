-- sql retail salesd analysis
create database sql_project;
use sql_project;
create table retail_sale(
    transaction_id int primary key,
    sale_date date,
    sale_time time,
    customer_id int,
    gender varchar(15),
    age int,
    category varchar(50),
    quantiy int ,
    price_per_unit float,
    cogs float,
    total_sale float
);
select * from retail_sale;
select count(*) from retail_sale;
select*from retail_sale limit 100;
 select*from retail_sale
 where 
        transaction_id is null
        or
        sale_date is null
        or 
        sale_time is null
        or 
        customer_id is null
        or 
        gender is null
        or
        age is null;

-- DELETING
	
    delete from retail_sale
    where
        transaction_id is null
        or
        sale_date is null
        or 
        sale_time is null
        or 
        customer_id is null
        or 
        gender is null
        or
        age is null;
        
-- DATA EXPLORATION 

-- how many sales we have
          select count(*) as total_sale from retail_sale;

-- HOW MANY uniuque  CUSMOTER WE HAVE? 
          select count( distinct customer_id) from retail_sale;
select count( distinct category) from retail_sale;
select  distinct category from retail_sale;


-- DATA ANALYSIS & BUSINESS KEY PROBLEM & ANSWERS
-- MY Analysis $ Findings

-- Q1): Write a sql query to retrieve all columns for salews made on ' 20222_11-05;
			select *
             from retail_sale
			where sale_date = '2022-11-19';

 -- Q2): Write a sql  query to retrirve all transactions where the category is ' cloathing' and the quantity sold is more than 10 in month of nov-2022 ?
                select  
                category, sum(quantiy) 
                from retail_sale
                where category ='clothing'
                and 
                  TO_CHAR( sale_date , 'YYYY-M') = '2022-11'
                and 
                quantity >= 4;
        
-- Q3); write a sql query to calculatwe the total sales (total_sale) for each category.
          select
          category,sum(total-sale) as net_sale,
          count(*) as total_order
          from retail_sale
          group by 1;
          
-- Q4) Write a sql query to find the average age odf custmor who purchased items from the 'beauty' category. ?

select
ROUND(AVG(AGE) ,2) as avg_age 
 from retail_sale
where category ='beauty';
        
-- Q5): Write a sql query to find all transactions where the total_sale is greater than 1000 ?

       select *from retail_sale
       where total_sale >1000;
        
-- Q6) Write a sql query to find the total number of transactions (transaction_id) made by each gender in each category;

           select  category,
           gender, 
           count(*) from retail_sale
           group by category,
           gender
           order by 1;
        
        
-- Q7):  Write a sql query to calculate the average sale for each month . find out best sellimng month in each year ;

          select
          extract(year from sale_date) as year,
          extract(month from sale_date) as month,
          avg(total_sale) as avg_sale,
          rank() over(partition by extract (year from sale_date) order by avg(total_sale) DES)
          from retail_sale
          group by 1,2;
         --  order by 1,3 desc
          
          
-- Q8) Write sql query to find the top 5 customer based on the highest total sales ?
       select 
       customer_id,
       sum(total_sale) as total_sales
       from retail_sale
       group by 1
       order by 2 desc
       limit 5;

-- Q9) Write a sql query to find the number of unqie customers who purchased itms from each category?
       select
       category,
       count( distinct  customer_id) as count_uniqe_customer
       from retail_sale
       group by category;

-- Q`10) Write a sql query to create each shift and number of orders (example moring ,=12, afternoon between 12 & 167 , evening >17
with  hourly_sale
as 
(
	select*,
	case
       when extract(hour from sale_time)<12 then 'Morning'
       when extract(hour from sale_time) between 12 and 17 then 'afternoon'
       else 'evening'
	end as shift
       from retail_sale
	)
select
     shift,
     count(*) as total_orders
     from  hourly_sale
     group by shift
     
	-- end off this project