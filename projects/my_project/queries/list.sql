/* list.sql   BROWSE PAGE: every item in a table      (Part 4, Step 6 of the guide)
   Returns many rows. Must include a column named id: the page hides it
   and uses it to link each row to its detail page. Every other column
   is shown, with its alias as the column heading.
   Placeholders: none.

   The library version: projects/library_example/queries/list.sql
   Write your SQL below this comment. */

-- selects the id, beer name, style, brew and kegged date and joins
-- the beer and production_batch tables
SELECT pb.batch_id AS id,
       b.beer_name AS "Beer Name",
       b.style AS "Beer Style",
       pb.brew_date AS "Brew Date",
       pb.kegged_date AS "Kegged Date"
       FROM production_batch pb
       JOIN beer b ON pb.beer_id = b.beer_id
       ORDER BY b.beer_name;  