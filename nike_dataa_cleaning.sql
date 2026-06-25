-- شلت المسافات الزايدة من البيانات
UPDATE nike_dataa
SET
order_id = TRIM(order_id),
 gender_category = TRIM(gender_category),
  product_line = TRIM(product_line),
product_name = TRIM(product_name),
sizee = TRIM(sizee),
 units_sold = TRIM(units_sold),
 mrp = TRIM(mrp),
discount_applied = TRIM(discount_applied),
revenue = TRIM(revenue),
profit = TRIM(profit),
order_date = TRIM(order_date);

-- خليت المقاسات كلها بنفس الطريقة
UPDATE nike_dataa
SET sizee = UPPER(TRIM(sizee));

-- عالجت القيم الناقصة
UPDATE nike_dataa
SET
    order_date = COALESCE(order_date, '1970-01-01'),
    discount_applied = COALESCE(discount_applied, '0'),
    mrp = COALESCE(mrp, '0'),
    units_sold = COALESCE(units_sold, '0'),
    sizee = COALESCE(sizee, 'Unknown');

-- شيكت إذا فيه بيانات مكرره
WITH nike_clean AS (
    SELECT *,
           ROW_NUMBER() OVER(PARTITION BY order_id) AS num
    FROM nike_dataa
)
SELECT *
FROM nike_clean
WHERE num = 1;

-- تأكدت من القيم السالبة أو الصفرية
SELECT
    order_id,
    CASE
        WHEN revenue < 0 THEN ABS(revenue)
        WHEN revenue = 0 THEN NULL
        ELSE revenue
    END AS revenue_cleaned,
    CASE
        WHEN units_sold < 0 THEN ABS(units_sold)
        WHEN units_sold = 0 THEN NULL
        ELSE units_sold
    END AS units_sold_cleaned
FROM nike_dataa;
