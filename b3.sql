-- Gom nhóm: Dùng GROUP BY user_id để đưa mỗi khách hàng vào một dòng duy nhất.
-- Đếm tổng: Dùng COUNT(*) để đếm mọi bản ghi thuộc về user đó.
-- Đếm có điều kiện (The Trick): Thay vì dùng WHERE (vì WHERE sẽ lọc mất các đơn không phải 'CANCELLED' trước khi kịp đếm tổng), ta đưa điều kiện vào bên trong hàm SUM hoặc COUNT.
-- Cơ chế: SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END).
-- Mỗi khi gặp đơn bị hủy, nó cộng thêm 1. Nếu không phải, nó cộng thêm 0. Kết quả cuối cùng chính là số đơn bị hủy của user đó
-- Lọc kết quả (Filtering): Sử dụng mệnh đề HAVING để lọc sau khi đã tính toán xong các con số tổng hợp trên.

SELECT 
    user_id,
    COUNT(*) AS total_bookings,
    SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) AS total_cancelled
FROM 
    Bookings
GROUP BY 
    user_id
HAVING 
    total_bookings >= 10 
    AND total_cancelled > 5;