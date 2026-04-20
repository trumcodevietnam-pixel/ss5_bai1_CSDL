/*
Nguyên nhân lỗi nằm ở Độ ưu tiên của toán tử: Trong SQL, toán tử AND luôn được ưu tiên xử lý trước OR.
Lỗi hiện tại: Máy tính hiểu là Quận 1 HOẶC (Quận 3 VÀ rating > 4.0). Điều này khiến mọi nhà hàng ở Quận 1 đều hiện ra dù rating thấp.
Giải pháp: Sử dụng dấu ngoặc đơn () để nhóm các điều kiện địa lý lại với nhau. Khi đó, SQL sẽ lọc ra danh sách các quán ở 
(Quận 1 hoặc Quận 3) trước, rồi mới kiểm tra điều kiện rating cho toàn bộ danh sách đó.
*/
CREATE DATABASE bai1;
USE bai1;
CREATE TABLE Restaurants (
    id INT AUTO_INCREMENT PRIMARY KEY,
    restaurant_name VARCHAR(255),
    address VARCHAR(255),
    district VARCHAR(50),
    rating DECIMAL(2, 1)
);
INSERT INTO Restaurants (restaurant_name, address, district, rating) VALUES
('Quán Phở Ngon', '123 Lê Lợi', 'Quận 1', 2.5),
('Sushi X', '45 đường số 2', 'Quận 1', 4.5),    
('Bún Chả Cầu Giấy', '10 Trần Hưng Đạo', 'Quận 3', 4.2), 
('Cơm Tấm Đêm', '88 Lý Tự Trọng', 'Quận 3', 3.0), 
('Lẩu Gà Lá É', '15 Tú Xương', 'Quận 3', 4.8);  

SELECT restaurant_name, address, rating
FROM Restaurants
WHERE (district = 'Quận 1' OR district = 'Quận 3') 
AND rating > 4.0;