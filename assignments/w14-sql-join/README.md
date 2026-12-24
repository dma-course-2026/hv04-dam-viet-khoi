# Bài tập tuần 14

Đàm Viết Khôi - HV04

## Chuẩn bị

Chạy đoạn SQL ở mục 4 của `01-setup-week-14.md` trong `dma_course` để có bảng `product_categories` (3 dòng) và `dml_products` (5 dòng). Sau đó chạy `homework.sql` từ trên xuống.

Nếu chạy lại từ đầu thì xóa bảng `stock_receipts` trước, vì nó có khóa ngoại tới `dml_products`.

## Kết quả

- Q1: 4 dòng, là các lần nhập 101 (Áo, 6 chiếc), 102 (Áo, 5 chiếc), 103 (Bút, 10 chiếc), 104 (Sổ, 8 chiếc).
- Q2: 6 dòng. Túi và Mũ chưa nhập lần nào nên mã lần nhập và ngày nhập là `NULL`.
- Q3: 2 dòng, Túi và Mũ.
- Stretch: dùng `RIGHT JOIN` ra giống Q2.

## Vì sao Áo xuất hiện hai lần trong Q1?

Vì Áo được nhập 2 lần, ngày 05/01 (mã 101) và ngày 08/01 (mã 102). Q1 liệt kê theo lần nhập nên mỗi lần là một dòng, không phải bị trùng dữ liệu.
