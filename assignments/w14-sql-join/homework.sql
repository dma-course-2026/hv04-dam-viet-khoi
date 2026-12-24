-- Phan 2: tao bang va nap du lieu
CREATE TABLE public.stock_receipts (
    receipt_id INTEGER PRIMARY KEY,
    product_id INTEGER NOT NULL REFERENCES public.dml_products (product_id),
    received_on DATE NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0)
);

INSERT INTO public.stock_receipts (receipt_id, product_id, received_on, quantity)
VALUES
    (101, 1, '2026-01-05', 6),
    (102, 1, '2026-01-08', 4),
    (103, 3, '2026-01-07', 10),
    (104, 4, '2026-01-08', 8),
    (105, 4, '2026-01-09', 2);

SELECT *
FROM public.stock_receipts
ORDER BY receipt_id;

-- Phan 3.1: sua so luong lan nhap 102 thanh 5
SELECT *
FROM public.stock_receipts
WHERE receipt_id = 102;

UPDATE public.stock_receipts
SET quantity = 5
WHERE receipt_id = 102;

SELECT *
FROM public.stock_receipts
WHERE receipt_id = 102;

-- Phan 3.2: xoa lan nhap 105 bi ghi nham
SELECT *
FROM public.stock_receipts
WHERE receipt_id = 105;

DELETE FROM public.stock_receipts
WHERE receipt_id = 105;

SELECT *
FROM public.stock_receipts
ORDER BY receipt_id;

-- Phan 3.3: 2 lan nhap gan nhat
SELECT receipt_id, product_id, received_on, quantity
FROM public.stock_receipts
ORDER BY received_on DESC, receipt_id DESC
LIMIT 2;

-- Q1: lich su nhap hang
SELECT
    r.receipt_id,
    r.received_on,
    p.product_name,
    r.quantity,
    c.category_description
FROM public.stock_receipts AS r
INNER JOIN public.dml_products AS p ON p.product_id = r.product_id
INNER JOIN public.product_categories AS c ON c.category_id = p.category_id
ORDER BY r.receipt_id;

-- Q2: tat ca san pham, ke ca chua co lan nhap
SELECT p.product_id, p.product_name, r.receipt_id, r.received_on
FROM public.dml_products AS p
LEFT JOIN public.stock_receipts AS r ON r.product_id = p.product_id
ORDER BY p.product_id, r.receipt_id;

-- Q3: san pham chua co lan nhap nao
SELECT p.product_id, p.product_name
FROM public.dml_products AS p
LEFT JOIN public.stock_receipts AS r ON r.product_id = p.product_id
WHERE r.receipt_id IS NULL
ORDER BY p.product_id;

-- Stretch: viet lai Q2 bang RIGHT JOIN
SELECT p.product_id, p.product_name, r.receipt_id, r.received_on
FROM public.stock_receipts AS r
RIGHT JOIN public.dml_products AS p ON p.product_id = r.product_id
ORDER BY p.product_id, r.receipt_id;
