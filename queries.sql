-- 1.1 Select all columns from the products table
SELECT *
FROM products;

-- 1.2 Select only name and phone columns from the shippers table
SELECT name, phone
FROM shippers;

-- 2. Find the average, maximum, and minimum price in the products table
SELECT
    AVG(price) AS avg_price,
    MAX(price) AS max_price,
    MIN(price) AS min_price
FROM products;

-- 3. Select unique values of category_id and price,
-- sort by price in descending order, show only 10 rows
SELECT DISTINCT category_id, price
FROM products
ORDER BY price DESC
LIMIT 10;

-- 4. Find the number of products with price between 20 and 100
SELECT COUNT(*) AS products_count
FROM products
WHERE price BETWEEN 20 AND 100;

-- 5. Find the number of products and average price for each supplier_id
SELECT
    supplier_id,
    COUNT(*) AS products_count,
    AVG(price) AS avg_price
FROM products
GROUP BY supplier_id;