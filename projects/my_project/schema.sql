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

-- creates a table to store thrift store information
create table stores (
    store_id integer primary key,
    store_name text not null,
    location text not null,
    store_type text not null
);

-- creates a table to store clothing and purchase information
create table garments (
    garment_id integer primary key,
    garment_name text not null,
    brand text,
    category text not null,
    color text not null,
    size text,
    condition text not null,
    purchase_price real not null,
    purchase_date text not null,
    store_id integer not null,
    foreign key (store_id) references stores(store_id)
);

-- creates a table to track when and how garments are worn
create table wear_history (
    wear_id integer primary key,
    wear_date text not null,
    occasion text not null,
    styling_notes text,
    garment_id integer not null,
    foreign key (garment_id) references garments(garment_id)
);

-- creates a view that combines garment and store information
create view garment_catalog as
select
    g.garment_id,
    g.garment_name,
    g.brand,
    g.category,
    g.color,
    g.size,
    g.condition,
    g.purchase_price,
    g.purchase_date,
    s.store_name,
    s.location,
    s.store_type
from garments g
inner join stores s
on g.store_id = s.store_id;

-- prevents garments from being added with a negative purchase price
create trigger check_purchase_price
before insert on garments
for each row
when new.purchase_price < 0
begin
    select raise(abort, 'Purchase price cannot be negative');
end;