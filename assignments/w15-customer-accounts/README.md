# Bài tập tuần 15

Đàm Viết Khôi - HV04

Chạy `03-homework-input.sql` trước, sau đó chạy `homework.sql` (mỗi file một lần).

## Phần 2

1. Mỗi dòng là một tài khoản, tìm bằng mã tài khoản.
2. Tên khách và chi nhánh bị lặp, ví dụ C01 - An ở A101 và A102, B01 - Hà Nội ở A101, A102, A103.
3. Sửa A101 và A102. Nếu sửa một dòng thì C01 có hai tên khác nhau.
4. Không, vì cột nào cũng bắt buộc nên phải có khách và tài khoản mới ghi được B03.
5. Mất luôn thông tin của Bình (C02) và chi nhánh quản lý Bình, vì Bình chỉ có một dòng.

## Phần 3

**branches**: mỗi dòng đại diện cho một chi nhánh. PK là `branch_id`, không có FK.

| branch_id | branch_name |
|---|---|
| B01 | Hà Nội |
| B02 | Đà Nẵng |

Tách riêng để thêm được B03 khi chưa có khách.

**customers**: mỗi dòng đại diện cho một khách hàng. PK là `customer_id`, FK là `branch_id` tới `branches.branch_id`.

| customer_id | customer_name | branch_id |
|---|---|---|
| C01 | An | B01 |
| C02 | Bình | B01 |
| C03 | Chi | B02 |

Mỗi khách có một tên và một chi nhánh. An đổi tên thì chỉ sửa một dòng.

**accounts**: mỗi dòng đại diện cho một tài khoản. PK là `account_id`, FK là `customer_id` tới `customers.customer_id`.

| account_id | account_type | customer_id |
|---|---|---|
| A101 | Thanh toán | C01 |
| A102 | Tiết kiệm | C01 |
| A103 | Thanh toán | C02 |
| A104 | Thanh toán | C03 |
| A105 | Tiết kiệm | C03 |

Mỗi tài khoản có một loại và một chủ. Xóa A103 thì vẫn còn Bình trong `customers`.

## Phần 4

![ERD](./images/erd.png)

Cột in đậm là PK. FK là `accounts.customer_id` và `customers.branch_id`, đầu có dấu tròn là bên nhiều. Chi nhánh có thể chưa có khách, khách có thể chưa có tài khoản.

## Phần 5

- Q1: 3 dòng, mỗi dòng là một khách hàng.
- Q2: 5 dòng, mỗi dòng là một tài khoản.
- Q3: 5 dòng, mỗi dòng là một tài khoản, giống bảng Excel ban đầu.
- Q4: 6 dòng, mỗi dòng là một tài khoản của khách, hoặc một khách chưa có tài khoản. Dung có xuất hiện, hai cột tài khoản là `NULL`. Có 4 khách mà ra 6 dòng vì An và Chi mỗi người có 2 tài khoản.
