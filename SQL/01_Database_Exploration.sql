-- Column names of Orders table
 
select COLUMN_NAME from INFORMATION_SCHEMA.COLUMNS where TABLE_NAME='orders' 

--column count
select COUNT(*) column_count from INFORMATION_SCHEMA.COLUMNS where TABLE_NAME='orders' and TABLE_SCHEMA = 'dbo'


-- row count
select COUNT(*) as row_count  from orders

-- Data Quality Check: Delivered Orders with Missing Approval Date
select  * from orders o where o.order_approved_at is null and o.order_status='delivered'
