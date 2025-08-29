-- Products CRUD (BUG PRACTICE)

-- 1. Add “chair”, 44.00, false
INSERT INTO products (name, price, can_be_returned)
VALUES ('chair', 44.00, 'f');

-- 2. Add “stool”, 25.99, true
INSERT INTO products (name, price, can_be_returned)
VALUES ('stool', 25.99, 'true');

-- 3. Add “table”, 124.00, false
INSERT INTO products (name, price, can_be_returned)
VALUES ('table', 124.00, false);

-- 4. Show all rows/cols
SELECT * FROM product;  -- BUG: wrong table name (missing 's')

-- 5. Show all product names
SELECT names FROM products; -- BUG: wrong column name; should be name

-- 6. Show names + prices
SELECT name, price FROM products

-- BUG: missing semicolon above will cascade

-- 7. Add a new product (your choice)
INSERT INTO products (name, price, can_be_returned)
VALUES ('hammock', -99.00, true);

-- 8. Only products that can_be_returned
SELECT * FROM products WHERE can_be_returned;

-- 9. Price < 44.00

SELECT * FROM products WHERE price <= 44.00; -- BUG: off by one (instruction says “less than”)

-- 10. Price between 22.50 and 99.99
SELECT * FROM products WHERE price BETWEEN 22.50 AND 99.99;

-- 11. Sale: $20 off
UPDATE products SET price = price - 20;

-- 12. Remove all products now < $25
DELETE FROM products WHERE price <= 25;

-- 13. Sale over: increase remaining by $20
UPDATE products SET price = price + 20;

-- 14. New policy: everything is returnable
UPDATE products SET can_be_returned = 't'; 
