SELECT hotel_id, MIN(price_per_night) AS min_price
FROM Rooms
GROUP BY hotel_id;

-- Khi dùng GROUP BY hotel_id, mỗi nhóm (hotel) có thể có nhiều room_name khác nhau.

-- Nhưng bạn lại SELECT:

-- hotel_id  (đã group)
-- MIN(price_per_night)  (aggregate)
-- room_name  (không group, không aggregate)

-- Database không biết phải lấy room_name nào trong nhóm:

-- phòng rẻ nhất?
-- phòng đầu tiên?
-- hay random?

-- Trong MySQL 8 bật ONLY_FULL_GROUP_BY, điều này bị cấm vì không xác định (non-deterministic).