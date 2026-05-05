

-- phân tích:
-- limit 5 không đảm bảo thứ tự dữ liệu
-- sql không có order by => kết quả trả về là không xác định (non-deterministic)
-- nên mỗi lần refresh có thể lấy ngẫu nhiên 5 dòng khác nhau
-- => sai yêu cầu "quán mới lên sàn" (phải dựa trên created_at mới nhất)

-- câu truy vấn đúng:
select restaurant_name, created_at
from restaurants
order by created_at desc
limit 5;