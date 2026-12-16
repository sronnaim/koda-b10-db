-- products that cost > avg prices
SELECT product_name
FROM products
WHERE
    price > (
        SELECT AVG(price)
        FROM products
    );

-- customers transactions with total > their avg customer transactions
SELECT t1.customer_id, t1.transaction_id, t1.amount
FROM transactions t1
WHERE
    amount > (
        SELECT AVG(amount)
        FROM transactions t2
        WHERE
            t2.customer_id = t1.customer_id
    );

-- customers sales with total > 30 on 'Keyboard' item
WITH
    sales_with_total AS (
        SELECT
            customer_id,
            product,
            price_per_unit * quantity as total
        FROM sales
    )
SELECT customer_id, total
FROM sales_with_total
WHERE
    total > 30
    AND product = 'Keyboard';

-- customer whose bought product has only been sold once
WITH
    sales_frequencies AS (
        SELECT product, count(sale_id) AS transactions_count
        FROM sales
        GROUP BY
            product
    )
SELECT f.product, f.transactions_count, s.customer_id
FROM sales_frequencies f
    JOIN sales s ON s.product = f.product
WHERE
    f.transactions_count = 1;

-- products with total sold >= 7
WITH
    products_sales AS (
        SELECT p.id, p.name, p.price, sum(s.quantity) as num_sold
        FROM "Products" p
            JOIN "Sales" s ON s.product_id = p.id
        GROUP BY
            p.id
    )
SELECT name, num_sold
FROM products_sales
WHERE
    num_sold >= 7;