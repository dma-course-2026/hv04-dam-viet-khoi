-- Q1: xem toan bo danh muc
SELECT *
FROM public.hw13_products
ORDER BY product_id ASC;

-- Q2: san pham gia >= 80000 va con ton
SELECT product_id, product_name, unit_price, stock_quantity
FROM public.hw13_products
WHERE unit_price >= 80000
  AND stock_quantity > 0
ORDER BY product_id ASC;

-- Q3: gia tu 10000 den 100000, lay toi da 3 sp gia cao nhat
SELECT product_id, product_name, unit_price
FROM public.hw13_products
WHERE unit_price BETWEEN 10000 AND 100000
ORDER BY unit_price DESC, product_id ASC
LIMIT 3;

-- Q4: san pham chua co ghi chu
SELECT product_id, product_name, note
FROM public.hw13_products
WHERE note IS NULL
ORDER BY product_id ASC;

-- Q5: tinh gia tri ton kho tung san pham
SELECT
    product_id,
    product_name,
    unit_price,
    stock_quantity,
    unit_price * stock_quantity AS inventory_value
FROM public.hw13_products
ORDER BY product_id ASC;

-- Q6: nhom Van phong pham hoac Gia dung va con ton
SELECT product_id, product_name, category, stock_quantity
FROM public.hw13_products
WHERE (category = 'Văn phòng phẩm' OR category = 'Gia dụng')
  AND stock_quantity > 0
ORDER BY product_id ASC;

-- M1: cap nhat gia 120000 va ton kho 7 cho sp 1
SELECT product_id, product_name, unit_price, stock_quantity
FROM public.hw13_products
WHERE product_id = 1;

UPDATE public.hw13_products
SET unit_price = 120000,
    stock_quantity = 7
WHERE product_id = 1;

SELECT product_id, product_name, unit_price, stock_quantity
FROM public.hw13_products
WHERE product_id = 1;

-- M2: sp 2 ngung ban, doi is_active = FALSE
SELECT product_id, product_name, stock_quantity, is_active
FROM public.hw13_products
WHERE product_id = 2;

UPDATE public.hw13_products
SET is_active = FALSE
WHERE product_id = 2;

SELECT product_id, product_name, stock_quantity, is_active
FROM public.hw13_products
WHERE product_id = 2;

-- M3: xoa sp 8 khi ton kho = 0
SELECT product_id, product_name, stock_quantity
FROM public.hw13_products
WHERE product_id = 8
  AND stock_quantity = 0;

DELETE FROM public.hw13_products
WHERE product_id = 8
  AND stock_quantity = 0;

SELECT product_id, product_name, stock_quantity
FROM public.hw13_products
WHERE product_id = 8;

SELECT *
FROM public.hw13_products
ORDER BY product_id ASC;

-- Core F: them, doi ten va xoa cot phu
ALTER TABLE public.hw13_products
ADD COLUMN description VARCHAR(200);

SELECT product_id, description
FROM public.hw13_products
ORDER BY product_id ASC;

ALTER TABLE public.hw13_products
RENAME COLUMN description TO internal_note;

SELECT product_id, internal_note
FROM public.hw13_products
ORDER BY product_id ASC;

ALTER TABLE public.hw13_products
DROP COLUMN internal_note;

SELECT *
FROM public.hw13_products
ORDER BY product_id ASC;

-- Stretch (tren 7 dong cuoi)
SELECT product_id, product_code, product_name, unit_price
FROM public.hw13_products
WHERE product_code IN ('P001', 'P004', 'P007')
ORDER BY product_id ASC;

SELECT product_id, product_code, product_name, category
FROM public.hw13_products
WHERE product_name ILIKE '%b%'
ORDER BY product_id ASC;

SELECT DISTINCT category
FROM public.hw13_products
ORDER BY category ASC;

-- Dem sp va tong ton kho theo nhom (tat ca 7 sp)
SELECT
    category,
    COUNT(*) AS product_count,
    SUM(stock_quantity) AS total_stock
FROM public.hw13_products
GROUP BY category
ORDER BY category ASC;

-- Chi tinh cac sp con ban (is_active = TRUE, 6 sp)
SELECT
    category,
    COUNT(*) AS active_product_count,
    SUM(stock_quantity) AS active_total_stock
FROM public.hw13_products
WHERE is_active = TRUE
GROUP BY category
ORDER BY category ASC;
