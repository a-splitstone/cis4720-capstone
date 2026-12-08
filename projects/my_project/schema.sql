/* ==========================================================================
   schema.sql   YOUR TABLES                        (Part 4, Step 3 of the guide)
   The app runs this file first, every time it starts.

   Requirements
     * At least 3 tables, in third normal form.
     * Every table has a primary key:      some_id INTEGER PRIMARY KEY
     * At least 2 foreign keys linking the tables:
           FOREIGN KEY (author_id) REFERENCES authors(author_id)
     * Parent tables first. A table can only point at a table created
       above it.
     * CIS 4720 also: at least one CREATE VIEW and one CREATE TRIGGER,
       added at the bottom of this file in Part 4, Step 12.

   SQLite notes, if you are used to MySQL
     * INTEGER PRIMARY KEY numbers the rows for you. No AUTO_INCREMENT.
     * Use TEXT for words and dates (dates as 'YYYY-MM-DD'), INTEGER for
       whole numbers, REAL for decimals.
     * End every statement with a semicolon.

   Look at projects/library_example/schema.sql for a finished example.
   Write your CREATE TABLE statements below this line.
   ========================================================================== */

-- creates a table for beer with the beer_id using integer primary key to
-- act as the auto_increment.
CREATE TABLE IF NOT EXISTS beer( 
  beer_id INTEGER PRIMARY KEY,
  beer_name TEXT NOT NULL,
  style TEXT,
  abv REAL
);

-- creates a production table that references the beer_id PK
CREATE TABLE IF NOT EXISTS production_batch(
  batch_id  INTEGER PRIMARY KEY,
  beer_id INTEGER NOT NULL,
  brew_date TEXT,
  kegged_date TEXT,
  FOREIGN KEY(beer_id) REFERENCES beer(beer_id)
);

-- creates a keg table to keep track of the keg status
CREATE TABLE IF NOT EXISTS keg(
  keg_id  INTEGER PRIMARY KEY,
  batch_id  INTEGER NOT NULL,
  size_gallons  REAL,
  status  TEXT,
  FOREIGN KEY (batch_id)  REFERENCES production_batch(batch_id)
);

-- summarizes keg inventory for each beer
CREATE VIEW beer_inventory AS
SELECT b.beer_name   AS "Beer Name",
   SUM(CASE WHEN k.status = 'On Tap' THEN 1 ELSE 0 END) AS "On Tap",
   SUM(CASE WHEN k.status = 'Empty' THEN 1 ELSE 0 END) AS "Empty",
   SUM(CASE WHEN k.status = 'In Stock' THEN 1 ELSE 0 END) AS "In Stock"
FROM beer b
JOIN production_batch pb ON b.beer_id = pb.beer_id
JOIN keg k ON pb.batch_id = k.batch_id
GROUP BY b.beer_name;

-- creates a trigger to validate the status of the keg before inserting a new row
CREATE TRIGGER validate_keg_status
BEFORE INSERT ON keg
FOR EACH ROW
WHEN NEW.status NOT IN ('In Stock', 'On Tap', 'Empty')
BEGIN
    SELECT RAISE(ABORT, "Status not allowed");
END;