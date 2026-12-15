-- products that cost > avg prices
SELECT product_name
FROM products
WHERE
    price > (
        SELECT AVG(price)
        FROM products
    );

-- customers transactions with total > their avg customer transactions
SELECT t.customer_id, t.transaction_id, t.amount
FROM transactions t
WHERE
    amount > (
        SELECT AVG(amount)
        FROM transactions
        WHERE
            customer_id = t.customer_id
    );

-- customers sales with total > 30 on 'Keyboard' item
WITH
    sales_with_total AS (
        SELECT
            *,
            price_per_unit * quantity as total
        FROM sales
    )
SELECT
    customer_id,
    sale_id,
    product,
    quantity,
    price_per_unit,
    total
FROM sales_with_total
WHERE
    total > 30
    AND product = 'Keyboard';

-- customer whose bought product has only been sold once
WITH
    products_sales AS (
        SELECT product, sum(quantity) AS num_sold
        FROM sales
        GROUP BY
            product
    )
SELECT s.customer_id, s.product, s.quantity
FROM sales s
    JOIN products_sales ps ON ps.product = s.product
WHERE
    ps.num_sold = 1;

-- products with total sold >= 7
WITH
    products_sales AS (
        SELECT p.id, p.name, p.price, sum(s.quantity) as num_sold
        FROM "Products" p
            JOIN "Sales" s ON s.product_id = p.id
        GROUP BY
            p.id
    )
SELECT *
FROM products_sales
WHERE
    num_sold >= 7;