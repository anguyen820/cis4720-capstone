/* stats.sql   HOME PAGE: the numbers across the top      (Part 4, Step 5 of the guide)
   Returns ONE row. Each column becomes one number on the page, and the
   column's alias (the name after AS, in double quotes) is its label.
   Placeholders: none.
   Each number comes from its own small SELECT inside parentheses,
   called a subquery.

   The library version: projects/library_example/queries/stats.sql
   Write your SQL below this comment. */

-- displays the total garments, total spending, and average purchase price
select
    (select count(*) from garments) as "Total Garments",
    (select round(sum(purchase_price), 2) from garments) as "Total Spending",
    (select round(avg(purchase_price), 2) from garments) as "Average Purchase Price";

