/* ==========================================================================
   seed.sql   YOUR SAMPLE ROWS                     (Part 4, Step 4 of the guide)
   The app runs this right after schema.sql, every time it starts. This is
   the data your site shows, so make it realistic.

   Requirements
     * At least 10 rows in every table.
     * Parent rows first: a row must exist before a foreign key points at it.
     * Text and dates go in single quotes: 'Ana Lopez', '2026-03-15'.
       Numbers and NULL do not.
     * A name with an apostrophe doubles it: 'O''Brien'.

   One INSERT can add many rows, separated by commas:
       INSERT INTO authors (author_id, name) VALUES
           (1, 'Jane Austen'),
           (2, 'Mary Shelley');

   Look at projects/library_example/seed.sql for a finished example.
   Write your INSERT statements below this line.
   ========================================================================== */

-- inserts the names of beers, style, and abv

INSERT INTO beer (beer_id, beer_name, style, abv) VALUES
(1, 'Hibiscus & Tahitian Lime', 'Seltzer', 5.0),
(2, 'Wheat the Heck', 'Wheat Ale', 5.1),
(3, 'Son of a Batch', 'IPA', 7.0),
(4, 'Wild Strawberry Seltzer', 'Seltzer', 11.0),
(5, 'Blood Orange', 'Fruit IPA', 6.6),
(6, '5 Points Pale', 'Pale Ale', 5.5),
(7, 'Ida-Hoe-Seven', 'West Coast IPA', 7.1),
(8, 'Impala Lager', 'Vienna Lager', 5.1),
(9, 'Modesto Pils', 'Pilsner', 5.0),
(10, 'Come to the Dark Syd', 'American Porter', 5.5);


-- Add sample brewing and kegging dates for ten batches.
INSERT INTO production_batch (batch_id, beer_id, brew_date, kegged_date) VALUES
(1, 1, '2026-08-04', '2026-08-18'),
(2, 2, '2026-08-11', '2026-08-28'),
(3, 3, '2026-09-02', '2026-09-18'),
(4, 4, '2026-09-09', '2026-09-24'),
(5, 5, '2026-09-24', '2026-10-12'),
(6, 6, '2026-10-01', '2026-10-17'),
(7, 7, '2026-10-13', '2026-10-29'),
(8, 8, '2026-09-12', '2026-10-24'),
(9, 9, '2026-09-22', '2026-11-02'),
(10, 10, '2026-10-28', '2026-11-17');

-- Add sample kegs with their production batch, size, and current status.
INSERT INTO keg (keg_id, batch_id, size_gallons, status) VALUES
(1, 1, 15.5, 'Empty'),
(2, 1, 5.16, 'Empty'),
(3, 2, 15.5, 'Empty'),
(4, 2, 5.16, 'Empty'),
(5, 3, 15.5, 'Empty'),
(6, 3, 5.16, 'Empty'),
(7, 4, 15.5, 'Empty'),
(8, 4, 5.16, 'In Stock'),
(9, 5, 15.5, 'On Tap'),
(10, 5, 5.16, 'In Stock'),
(11, 6, 15.5, 'On Tap'),
(12, 6, 5.16, 'In Stock'),
(13, 7, 15.5, 'On Tap'),
(14, 7, 5.16, 'In Stock'),
(15, 8, 15.5, 'Empty'),
(16, 8, 5.16, 'In Stock'),
(17, 9, 15.5, 'On Tap'),
(18, 9, 5.16, 'In Stock'),
(19, 10, 15.5, 'On Tap'),
(20, 10, 5.16, 'In Stock');