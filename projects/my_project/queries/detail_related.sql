/* detail_related.sql   DETAIL PAGE: the table under the item      (Part 4, Step 8 of the guide)
   Returns many rows that belong to the item on the detail page, shown as
   a table. Its heading is DETAIL_RELATED_TITLE in settings.py.
   Placeholders:  :id   the same id as detail.sql

   The library version: projects/library_example/queries/detail_related.sql
   Write your SQL below this comment. */

-- shows the details of the keg id, what size keg, and the status.
SELECT keg.keg_id AS "Keg ID",
       keg.size_gallons AS "Size (Gallons)",
       keg.status AS "Status"
      FROM keg
      WHERE keg.batch_id = :id;