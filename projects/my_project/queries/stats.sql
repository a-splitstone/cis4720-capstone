/* stats.sql   HOME PAGE: the numbers across the top      (Part 4, Step 5 of the guide)
   Returns ONE row. Each column becomes one number on the page, and the
   column's alias (the name after AS, in double quotes) is its label.
   Placeholders: none.
   Each number comes from its own small SELECT inside parentheses,
   called a subquery.

   The library version: projects/library_example/queries/stats.sql
   Write your SQL below this comment. */

-- selects the correct tables to find total beer, production batches, 
-- kegs in stock and kegs on tap.

SELECT
   (SELECT COUNT(*) FROM beer)    AS 'Total Beers',
   (SELECT COUNT(*) FROM production_batch)      AS 'Production Batches',
   (SELECT COUNT(*) FROM keg WHERE status is 'In Stock')      AS 'Kegs In Stock',
   (SELECT COUNT(*) FROM keg WHERE status is 'On Tap')     AS 'Kegs On Tap';
