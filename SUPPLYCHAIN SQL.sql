select * 
from global_supply_chain_disruption_v1;
-- create a working table(staging)
create table global_supply_chain_disruption_v1_staging
like global_supply_chain_disruption_v1;
select * 
from global_supply_chain_disruption_v1_staging;
insert global_supply_chain_disruption_v1_staging
select * 
from global_supply_chain_disruption_v1;

-- remove duplicates
select count(*)
from global_supply_chain_disruption_v1_staging;
select count(*) as total_rows,
count(distinct order_id)
from global_supply_chain_disruption_v1_staging;
-- no duplicates found.

-- standardize data
select distinct(origin_city)
from global_supply_chain_disruption_v1_staging;
select distinct(Destination_City)
from global_supply_chain_disruption_v1_staging;
select distinct(route_type)
from global_supply_chain_disruption_v1_staging;
select distinct(Transportation_Mode)
from global_supply_chain_disruption_v1_staging;
select distinct(Product_Category)
from global_supply_chain_disruption_v1_staging;
-- no null values found

-- exploratory data analysis
select *
from global_supply_chain_disruption_v1_staging;
-- most used transportation mode
select count(distinct Order_ID) 
from  global_supply_chain_disruption_v1_staging
where Transportation_Mode = "sea";
select count(distinct Order_ID)  
from  global_supply_chain_disruption_v1_staging
where Transportation_Mode = "air";
-- sea is mostly used

-- total scheduled lead time vs total actual lead time
select sum(scheduled_lead_time_days) as total_scheduled_lead_time_days
from global_supply_chain_disruption_v1_staging;
select sum(scheduled_lead_time_days) as total_scheduled_lead_time_days,
sum(Actual_Lead_Time_Days) as total_actual_lead_time_days
from global_supply_chain_disruption_v1_staging;
-- the actual lead time is lower signifying that most products were shipped earlier or on time. 

-- min, max,avg shipping cost
select *
from global_supply_chain_disruption_v1_staging;
select min(shipping_cost_usd)
from global_supply_chain_disruption_v1_staging;
select max(shipping_cost_usd)
from global_supply_chain_disruption_v1_staging;
select avg(shipping_cost_usd)
from global_supply_chain_disruption_v1_staging;




