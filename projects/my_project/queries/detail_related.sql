/* detail_related.sql   DETAIL PAGE: the table under the item      (Part 4, Step 8 of the guide)
   Returns many rows that belong to the item on the detail page, shown as
   a table. Its heading is DETAIL_RELATED_TITLE in settings.py.
   Placeholders:  :id   the same id as detail.sql

   The library version: projects/library_example/queries/detail_related.sql
   Write your SQL below this comment. */

-- displays the wear history for the selected garment
select
    wear_date as "Wear Date",
    occasion as "Occasion",
    styling_notes as "Styling Notes"
from wear_history
where garment_id = :id
order by wear_date desc;