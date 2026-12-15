SELECT product_name
FROM products
WHERE
    price = (
        SELECT MAX(price)
        FROM products
    );

SELECT *
FROM transactions t
WHERE
    amount >= (
        SELECT AVG(amount)
        FROM transactions
        WHERE
            customer_id = t.customer_id
    );

WITH
    total AS (
        SELECT
            *,
            price_per_unit * quantity as total
        FROM sales
    )
SELECT
    customer_id,
    product,
    quantity,
    price_per_unit,
    total
FROM total
WHERE
    total > 30
    AND product = 'Keyboard';