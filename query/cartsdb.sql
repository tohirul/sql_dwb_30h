-- All data from tables in the cartsdb database
/* select * from carts.customers as c;
select * from carts.orders as o;
 */

-- Show data from specific columns
/* select c.id, c.score from carts.customers as c;
select o.order_id, o.sales from carts.orders as o;
 */

 -- Show data using filtering conditions
/*  select * from carts.customers as c where c.score > 500;
 select * from carts.customers as c where c.score < 500;

 select * from carts.customers as c where c.country = 'Germany';
 select * from carts.customers as c where c.country = 'USA';
 */


 -- Show data using sorting
 /* select * from carts.customers as c order by c.score desc;
 select * from carts.customers as c order by c.score asc;

 select * from carts.customers as c order by c.country asc, c.score desc;
 select * from carts.customers as c order by c.country asc, c.score asc; */

 -- Show data grouped by and aggregation
 select c.score from carts.customers as c group by c.country;