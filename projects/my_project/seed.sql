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

-- inserts sample thrift stores and their locations
insert into stores (store_id, store_name, location, store_type)
values
    (1, 'Goodwill', 'Stockton, CA', 'Thrift Store'),
    (2, 'Salvation Army', 'Stockton, CA', 'Thrift Store'),
    (3, 'Goodwill', 'Lodi, CA', 'Thrift Store'),
    (4, 'Platos Closet', 'Modesto, CA', 'Resale Store'),
    (5, 'Crossroads Trading', 'Sacramento, CA', 'Resale Store'),
    (6, 'Buffalo Exchange', 'Berkeley, CA', 'Resale Store'),
    (7, 'Second Chance Vintage', 'Stockton, CA', 'Vintage Store'),
    (8, 'The Rewear Collective', 'Sacramento, CA', 'Vintage Store'),
    (9, 'Community Thrift', 'San Francisco, CA', 'Thrift Store'),
    (10, 'Hidden Treasures', 'Turlock, CA', 'Thrift Store');

-- inserts sample garments and their purchase information
insert into garments (garment_id, garment_name, brand, category, color, size, condition, purchase_price, purchase_date, store_id)
values
    (1, 'Blue Jeans', 'Levi''s', 'Bottoms', 'Blue', '32x32', 'Good', 15.00, '2023-10-01', 1),
    (2, 'Red Dress', 'H&M', 'Dresses', 'Red', 'Large', 'Like New', 25.00, '2023-10-02', 2),
    (3, 'Black Jacket', 'Zara', 'Jackets', 'Black', 'Medium', 'Good', 40.00, '2023-10-03', 3),
    (4, 'White Shirt', 'Uniqlo', 'Tops', 'White', 'Small', 'Good', 12.00, '2023-10-04', 4),
    (5, 'Green Pants', 'Nike', 'Bottoms', 'Green', 'Large', 'Like New', 35.00, '2023-10-05', 5),
    (6, 'Yellow Sweater', 'Mango', 'Sweaters', 'Yellow', 'Medium', 'Good', 28.00, '2023-10-06', 6),
    (7, 'Pink Skirt', 'Forever 21', 'Skirts', 'Pink', 'Small', 'Like New', 22.00, '2023-10-07', 7),
    (8, 'Gray Hoodie', 'Adidas', 'Hoodies', 'Gray', 'Large', 'Good', 30.00, '2023-10-08', 8),
    (9, 'Brown Boots', 'Dr. Martens', 'Footwear', 'Brown', '9', 'Like New', 60.00, '2023-10-09', 9),
    (10, 'Black Hat', 'New Era', 'Accessories', 'Black', 'One Size', 'Good', 18.00, '2023-10-10', 10);

    -- inserts sample wear history for the wardrobe collection
insert into wear_history (wear_id, wear_date, occasion, styling_notes, garment_id)
values
    (1, '2023-10-15', 'Casual Outing', 'Paired with a white shirt', 1),
    (2, '2023-10-20', 'Dinner', 'Styled with black heels', 2),
    (3, '2023-10-22', 'School', 'Layered over a basic shirt', 3),
    (4, '2023-10-25', 'Work', 'Paired with black pants', 4),
    (5, '2023-11-01', 'Shopping', 'Styled with white sneakers', 5),
    (6, '2023-11-05', 'Coffee Date', 'Paired with blue jeans', 6),
    (7, '2023-11-10', 'Birthday Party', 'Styled with a white top', 7),
    (8, '2023-11-15', 'School', 'Paired with casual pants', 8),
    (9, '2023-11-20', 'Dinner', 'Styled with a black jacket', 9),
    (10, '2023-11-25', 'Casual Outing', null, 10);