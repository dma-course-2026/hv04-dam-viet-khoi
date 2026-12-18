-- T1: trung product_id (vi pham PRIMARY KEY)
INSERT INTO public.hw13_products (product_id, product_code, product_name, category, unit_price)
VALUES (1, 'P101', 'Sản phẩm thử T1', 'Thời trang', 50000);
-- Loi thuc te: ERROR: duplicate key value violates unique constraint "hw13_products_pkey" | DETAIL: Key (product_id)=(1) already exists.

SELECT * FROM public.hw13_products ORDER BY product_id ASC;

-- T2: trung product_code (vi pham UNIQUE)
INSERT INTO public.hw13_products (product_id, product_code, product_name, category, unit_price)
VALUES (102, 'P001', 'Sản phẩm thử T2', 'Thời trang', 50000);
-- Loi thuc te: ERROR: duplicate key value violates unique constraint "hw13_products_product_code_key" | DETAIL: Key (product_code)=(P001) already exists.

SELECT * FROM public.hw13_products ORDER BY product_id ASC;

-- T3: product_name NULL (vi pham NOT NULL)
INSERT INTO public.hw13_products (product_id, product_code, product_name, category, unit_price)
VALUES (103, 'P103', NULL, 'Văn phòng phẩm', 20000);
-- Loi thuc te: ERROR: null value in column "product_name" of relation "hw13_products" violates not-null constraint

SELECT * FROM public.hw13_products ORDER BY product_id ASC;

-- T4: unit_price am (vi pham CHECK unit_price >= 0)
INSERT INTO public.hw13_products (product_id, product_code, product_name, category, unit_price)
VALUES (104, 'P104', 'Sản phẩm thử T4', 'Gia dụng', -10000);
-- Loi thuc te: ERROR: new row for relation "hw13_products" violates check constraint "hw13_products_unit_price_check"

SELECT COUNT(*) AS total_rows FROM public.hw13_products;
SELECT * FROM public.hw13_products ORDER BY product_id ASC;
