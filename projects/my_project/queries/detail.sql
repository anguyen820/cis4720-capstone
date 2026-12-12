/* detail.sql   DETAIL PAGE: one item, everything about it      (Part 4, Step 7 of the guide)
   Returns ONE row (or none, if the id does not exist). The first column
   after id becomes the page heading; every other column is listed below
   it with its alias as the label.
   Placeholders:  :id   the id of the row that was clicked

   The library version: projects/library_example/queries/detail.sql
   Write your SQL below this comment. */

-- displays detailed information about the selected garment
select
    g.garment_id as id,
    g.garment_name as "Garment",
    g.brand as "Brand",
    g.category as "Category",
    g.color as "Color",
    g.size as "Size",
    g.condition as "Condition",
    g.purchase_price as "Purchase Price",
    g.purchase_date as "Purchase Date",
    s.store_name as "Store",
    s.location as "Location",
    s.store_type as "Store Type"
from garments g
inner join stores s
on g.store_id = s.store_id
where g.garment_id = :id;