-- =========================================
-- Module: Lọc "Đơn hàng thất bại"
-- Yêu cầu:
-- Lấy các đơn có fail_reason thuộc 1 trong các giá trị:
-- 'KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG'
-- =========================================


-- =========================================
-- Giải pháp 1: Dùng OR
-- =========================================
SELECT order_id, customer_id, status, fail_reason, created_at
FROM Orders
WHERE fail_reason = 'KHACH_HUY'
   OR fail_reason = 'QUAN_DONG_CUA'
   OR fail_reason = 'KHONG_CO_TAI_XE'
   OR fail_reason = 'BOM_HANG';


-- =========================================
-- Giải pháp 2: Dùng IN (Khuyến nghị)
-- =========================================
SELECT order_id, customer_id, status, fail_reason, created_at
FROM Orders
WHERE fail_reason IN (
    'KHACH_HUY',
    'QUAN_DONG_CUA',
    'KHONG_CO_TAI_XE',
    'BOM_HANG'
);


-- =========================================
-- So sánh:
-- OR:
--   - Dài, khó đọc khi nhiều điều kiện
--   - Khó mở rộng (nếu có 10-20 lý do)
--
-- IN:
--   - Ngắn gọn, dễ đọc
--   - Dễ mở rộng (chỉ thêm vào danh sách)
--   - Hiệu năng tương đương OR trong đa số DBMS
-- =========================================


-- =========================================
-- Bẫy: Mảng rỗng từ Backend
-- =========================================
-- Nếu viết:
-- WHERE fail_reason IN ()
-- => SAI cú pháp (Syntax Error)

-- Cách xử lý:
-- 1. Backend không gọi query nếu list rỗng
-- 2. Hoặc thay bằng điều kiện luôn sai:

SELECT order_id, customer_id, status, fail_reason, created_at
FROM Orders
WHERE 1 = 0;


-- =========================================
-- Query chuẩn đề xuất (dùng IN)
-- =========================================
SELECT order_id, customer_id, status, fail_reason, created_at
FROM Orders
WHERE fail_reason IN (
    'KHACH_HUY',
    'QUAN_DONG_CUA',
    'KHONG_CO_TAI_XE',
    'BOM_HANG'
);
-- =========================================