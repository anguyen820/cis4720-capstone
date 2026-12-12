/* list.sql   BROWSE PAGE: every item in a table      (Part 4, Step 6 of the guide)
   Returns many rows. Must include a column named id: the page hides it
   and uses it to link each row to its detail page. Every other column
   is shown, with its alias as the column heading.
   Placeholders: none.

   The library version: projects/library_example/queries/list.sql
   Write your SQL below this comment. */

-- displays all garments and store information using the catalog view
select
    garment_id as id,
    garment_name as "Garment",
    brand as "Brand",
    category as "Category",
    color as "Color",
    purchase_price as "Purchase Price",
    store_name as "Store",
    location as "Location"
from garment_catalog
order by garment_name;