/* report.sql   REPORT PAGE: a summary with GROUP BY      (Part 4, Step 10 of the guide)
   Returns one row per group. If the LAST column is a number, the page
   also draws a bar for it, so put the number you want to compare last.
   Placeholders: none.

   The library version: projects/library_example/queries/report.sql
   Write your SQL below this comment. */
   
-- displays the beer name and the number of kegs that are on tap, empty, and in stock for each beer
SELECT b.beer_name   AS "Beer Name",
   SUM(CASE WHEN k.status = 'On Tap' THEN 1 ELSE 0 END) AS "On Tap",
   SUM(CASE WHEN k.status = 'Empty' THEN 1 ELSE 0 END) AS "Empty",
   SUM(CASE WHEN k.status = 'In Stock' THEN 1 ELSE 0 END) AS "In Stock"
FROM beer b
JOIN production_batch pb ON b.beer_id = pb.beer_id
JOIN keg k ON pb.batch_id = k.batch_id
GROUP BY b.beer_name;
