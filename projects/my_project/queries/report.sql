/* report.sql   REPORT PAGE: a summary with GROUP BY      (Part 4, Step 10 of the guide)
   Returns one row per group. If the LAST column is a number, the page
   also draws a bar for it, so put the number you want to compare last.
   Placeholders: none.

   The library version: projects/library_example/queries/report.sql
   Write your SQL below this comment. */

-- summarizes garment purchases and spending by store
select
    s.store_name as "Store",
    s.location as "Location",
    count(g.garment_id) as "Garments Purchased",
    round(avg(g.purchase_price), 2) as "Average Price",
    round(sum(g.purchase_price), 2) as "Total Spending"
from stores s
inner join garments g
on s.store_id = g.store_id
group by s.store_id, s.store_name, s.location
order by sum(g.purchase_price) desc;