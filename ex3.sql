-- Ý tưởng: Thay vì để hàm COUNT() hoặc SUM() quét toàn bộ dữ liệu trong nhóm, chúng ta đặt một bộ lọc ngay bên trong hàm tổng hợp đó bằng cấu trúc CASE WHEN
-- 1.  Dữ liệu được nhóm theo user_id.
-- 2.  Với mỗi dòng trong nhóm, biểu thức CASE WHEN sẽ kiểm tra: Nếu status = 'CANCELLED', trả về 1 (hoặc giá trị cần tính), ngược lại trả về NULL.
-- 3.  Hàm COUNT() sẽ chỉ đếm các giá trị khác NULL, do đó nó chỉ đếm các đơn hàng có trạng thái 'CANCELLED'. Hàm SUM() sẽ cộng các giá trị 1 này lại để cho ra tổng số đơn.

SELECT 
    user_id,
    COUNT(*) AS total_bookings,
    COUNT(CASE WHEN status = 'CANCELLED' THEN 1 END) AS cancelled_bookings
FROM 
    Bookings
GROUP BY 
    user_id
HAVING 
    COUNT(*) >= 10 
    AND COUNT(CASE WHEN status = 'CANCELLED' THEN 1 END) > 5;