/* detail.sql   DETAIL PAGE: one item, everything about it      (Part 4, Step 7 of the guide)
   Returns ONE row (or none, if the id does not exist). The first column
   after id becomes the page heading; every other column is listed below
   it with its alias as the label.
   Placeholders:  :id   the id of the row that was clicked

   The library version: projects/library_example/queries/detail.sql
   Write your SQL below this comment. */

-- displays the selected production batch with its beer name, style, ABV, and brweing/kegging dates
SELECT pb.batch_id  AS id,
       b.beer_name   AS "Beer Name",
       b.style  AS "Style",
       b.abv   AS "ABV%",
       pb.brew_date  AS "Brew Date",
       pb.kegged_date   AS "Kegged Date"
       FROM beer b
       JOIN production_batch pb ON b.beer_id = pb.beer_id
       WHERE pb.batch_id = :id;
