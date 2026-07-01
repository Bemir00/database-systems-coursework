DROP TABLE IF EXISTS ProductPrices;

CREATE TABLE ProductPrices (
    product_id INT NOT NULL,
    new_price INT NOT NULL,
    change_date DATE NOT NULL,
    PRIMARY KEY (product_id, change_date)
);

INSERT INTO ProductPrices (product_id, new_price, change_date) VALUES
    (1, 200, DATE '2025-03-24'),
    (2, 500, DATE '2025-03-24'),
    (1, 300, DATE '2025-03-25'),
    (1, 350, DATE '2025-03-26'),
    (2, 650, DATE '2025-03-27'),
    (3, 200, DATE '2025-03-28'),
    (4, 120, DATE '2025-03-20'),
    (4, 150, DATE '2025-03-26'),
    (5, 90, DATE '2025-03-27'),
    (6, 80, DATE '2025-03-10'),
    (6, 95, DATE '2025-03-29');

WITH target_date AS (
    SELECT DATE '2025-03-26' AS day
),
all_products AS (
    SELECT DISTINCT product_id
    FROM ProductPrices
),
latest_prices AS (
    SELECT
        pp.product_id,
        pp.new_price,
        ROW_NUMBER() OVER (
            PARTITION BY pp.product_id
            ORDER BY pp.change_date DESC
        ) AS row_number
    FROM ProductPrices AS pp
    CROSS JOIN target_date AS td
    WHERE pp.change_date <= td.day
)
SELECT
    ap.product_id,
    COALESCE(lp.new_price, 100) AS price
FROM all_products AS ap
LEFT JOIN latest_prices AS lp
  ON lp.product_id = ap.product_id
 AND lp.row_number = 1
ORDER BY ap.product_id;
