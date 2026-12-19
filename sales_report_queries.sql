-- ------------------------------------------------------------------------------
-- CartGrid: End-of-Month Executive Sales Report
-- Analyst: Aya Esmail, Junior Database Analyst
-- ------------------------------------------------------------------------------

-- ------------------------------------------------------------------------------
-- QUERY 1: Executive Sales Report (multi-table INNER JOIN + aggregation)
-- Completed orders for 'Tech%' products, total spend per customer > $50.
-- Result is exported to report_export.csv
-- ------------------------------------------------------------------------------
select  C.first_name, C.last_name, SUM(P.price) AS total_sales
from customers C
inner join orders O
on O.customer_id=C.id
inner join products P
on O.product_id =P.id
where O.status ='Completed' AND P.category like 'Tech%'
GROUP BY C.first_name, C.last_name
Having SUM(P.price)> 50
  ORDER BY total_sales DESC;

-- ------------------------------------------------------------------------------
-- QUERY 2: Data Quality Check - orphan orders
-- LEFT JOIN keeps every order; where no customer matches, C.id is NULL.
-- ------------------------------------------------------------------------------
  select
    O.id AS order_id,
    O.customer_id,
    O.product_id,
    O.status,
    O.order_date
from orders O
left join customers C ON O.customer_id = C.id
WHERE C.id IS NULL;
