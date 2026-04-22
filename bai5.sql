
-- Là bảng tạm từ subquery trong from
-- SQL cần tên bảng để xử lý
-- Có nhiều bước tính toán

SELECT SUM(total_spent)
FROM (
    SELECT student_id, SUM(amount) AS total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS student_spending;