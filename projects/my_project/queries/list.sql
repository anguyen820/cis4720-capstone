/* list.sql   BROWSE PAGE: every item in a table      (Part 4, Step 6 of the guide)
   Returns many rows. Must include a column named id: the page hides it
   and uses it to link each row to its detail page. Every other column
   is shown, with its alias as the column heading.
   Placeholders: none.

   The library version: projects/library_example/queries/list.sql
   Write your SQL below this comment. */

-- displays all garments with their purchase information and store names
select
    g.garment_id as id,
    g.garment_name as "Garment",
    g.brand as "Brand",
    g.category as "Category",
    g.color as "Color",
    g.purchase_price as "Purchase Price",
    s.store_name as "Store",
    s.location as "Location"
from garments g
inner join stores s
on g.store_id = s.store_id
order by g.garment_name;