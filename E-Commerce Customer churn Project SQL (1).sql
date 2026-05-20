use ecomm;
select avg(WarehouseToHome)
from customer_churn;

select 
    ifnull(WarehouseToHome,
          (select avg(WarehouseToHome)
from customer_churn)) as WarehouseToHome 
from customer_churn;
	
select avg(HourSpendOnApp)
from customer_churn;

select 
    ifnull(HourSpendOnApp,
          (select avg(HourSpendOnApp)
from customer_churn)) as HourSpendOnApp 
from customer_churn;

select avg(OrderAmountHikeFromlastYear)
from customer_churn;

select 
    ifnull(OrderAmountHikeFromlastYear,
          (select avg(OrderAmountHikeFromlastYear)
from customer_churn)) as OrderAmountHikeFromlastYear 
from customer_churn;

select avg(DaySinceLastOrder)
from customer_churn;

select 
    ifnull(DaySinceLastOrder,
          (select avg(DaySinceLastOrder)
from customer_churn)) as DaySinceLastOrder 
from customer_churn;

use ecomm;
select Tenure
from customer_churn
group by Tenure
order by count(*) desc
limit 1;

select CouponUsed
from customer_churn
group by CouponUsed
order by count(*) desc
limit 1;

select OrderCount
from customer_churn
group by OrderCount
order by count(*) desc
limit 1;

select * from customer_churn where WarehouseToHome > 100;
set SQL_SAFE_UPDATES = 0;
delete from customer_churn where WarehouseToHome > 100;


update customer_churn
set preferredLoginDevice = 'Mobile Phone' where PreferredLoginDevice = 'Phone';
update customer_churn
set preferedOrderCat = 'Mobile Phone' where preferedOrderCat = 'Mobile';

select distinct preferredPaymentMode from customer_churn;
set SQL_SAFE_UPDATES = 0;
update customer_churn 
set PreferredPaymentMode = case when preferredPaymentMode = 'COD' then 'Cash on Delivery' when preferredPaymentMode = 'CC' then 'Credit Card' else preferredpaymentMode end where PreferredPaymentMode in ('COD','CC');


alter table customer_churn change PreferedOrderCat preferredOrderCat varchar(300);
alter table customer_churn change HourSpendOnApp HoursSpentOnApp varchar(300);

alter table customer_churn add column ComplaintReceived varchar(50), add column ChurnStatus varchar(50);
update customer_churn set ComplaintReceived = case when complain = 1 then 'Yes' else 'No' end;
update customer_churn set ChurnStatus = case when churn = 1 then 'Churned' else 'Active' end;
alter table customer_churn drop column Churn, drop column Complain;

select churnstatus, count(*) as customer_count from customer_churn group by ChurnStatus;
select avg(Tenure) as avg_tenure, sum(CashbackAmount) as total_cashback from customer_churn where ChurnStatus = 'Churned';
select (sum(case when ChurnStatus = 'Churned' and ComplaintReceived = 'Yes' then 1 else 0 end) * 100.0 / sum(case when ChurnStatus = 'Churned' then 1 else 0 end)) as complaint_percentage from customer_churn;
select CityTier, count(*) as churned_customers from customer_churn where ChurnStatus = 'Churned' and PreferredOrderCat = 'Laptop & Accessory' group by CityTier order by churned_customers desc limit 1;
select PreferredPaymentMode, count(*) as usage_count from customer_churn where ChurnStatus = 'Active' group by PreferredPaymentMode order by usage_count desc limit 1;
select sum(OrderAmountHikeFromlastYear) as total_hike from customer_churn where MaritalStatus = 'Single' and PreferredOrderCat = 'Mobile Phone';
select avg(NumberOfDeviceRegistered) as avg_devices from customer_churn where PreferredPaymentMode = 'UPI';
select CityTier, count(*) as customer_count from customer_churn group by CityTier order by customer_count desc limit 1;
select gender, sum(CouponUsed) as total_coupons_used from customer_churn group by Gender order by total_coupons_used desc limit 1;
select PreferredOrderCat, count(*) as customer_count, max(HoursSpentOnApp) as max_hours_spent from customer_churn group by PreferredOrderCat;
select sum(OrderCount) as total_order_count from customer_churn where PreferredPaymentMode = 'Credit Card' and SatisfactionScore = (select max(SatisfactionScore) from customer_churn );
select avg(SatisfactionScore) as avg_satisfaction_score from customer_churn where ComplaintReceived = 'Yes';
select PreferredOrderCat, count(*) as customer_count from customer_churn where CouponUsed > 5 group by PreferredOrderCat order by customer_count desc;
select PreferredOrderCat, avg(CashbackAmount) as avg_cashback from customer_churn group by preferredOrderCat order by avg_cashback desc limit 3;
select PreferredPaymentMode, avg(Tenure) as avg_tenure, sum(OrderCount) as total_orders from customer_churn group by PreferredPaymentMode having avg(Tenure) = 10 and sum(OrderCount) > 500;
select case when WarehouseToHome <= 5 then 'Very Close Distance' when WarehouseToHome <= 10 then 'Close Distance' when WarehouseToHome <= 15 then 'Moderate Distance' else 'Far Distance' end as DistanceCategory, ChurnStatus, count(*) as customer_count from customer_churn group by DistanceCategory, ChurnStatus order by DistanceCategory;
select * from customer_churn where MaritalStatus = 'Married' and CityTier = 1 and OrderCount > (select avg(OrderCount) from customer_churn);
create table customer_returns (
		ReturnID int,
        CustomerID int,
        ReturnDate date,
        RefundAmount int
        );
insert into  customer_returns values 
(1001, 50022,'2023-01-01', 2130),
(1002, 50316, '2023-01-23', 2000),
(1003, 51099, '2023-02-14', 2290),
(1004, 52321, '2023-03-08', 2510),
(1005, 52928, '2023-03-20', 3000),
(1006, 53749, '2023-04-17', 1740),
(1007, 54206, '2023-04-21', 3250),
(1008, 54838, '2023-04-30', 1990);

select cr.ReturnID,
       cr.CustomerID,
       cr.ReturnDate,
       cr.RefundAmount,
       c.*
from customer_returns cr join customer_churn c on cr.CustomerID = c. CustomerID where c.ChurnStatus = 'Churned' and c.ComplaintReceived = 'Yes';       