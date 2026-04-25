CREATE DATABASE IF NOT EXISTS martManager;
USE martManager;

CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(10) UNIQUE NOT NULL,
    address VARCHAR(200) NOT NULL,
    customer_type VARCHAR(10) NOT NULL CHECK (customer_type IN ('Normal', 'VIP'))
);

CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(15, 2) NOT NULL CHECK (price >= 0),
    stock INT NOT NULL DEFAULT 0 CHECK (stock >= 0)
);

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL DEFAULT (CURRENT_DATE()),
    status VARCHAR(10) NOT NULL CHECK (status IN ('completed', 'cancelled')),
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    total_price DECIMAL(15, 2) NOT NULL CHECK (total_price >= 0),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers (full_name, phone, address, customer_type) 
VALUES
('Nguyễn Văn An', '0901234567', '12 Lý Thường Kiệt, Hà Nội', 'VIP'),
('Trần Thị Bình', '0912345678', '45 Nguyễn Huệ, TP.HCM', 'VIP'),
('Lê Minh Châu', '0923456789', '78 Trần Phú, Đà Nẵng', 'Normal'),
('Phạm Thị Dung', '0934567890', '23 Hoàng Văn Thụ, Hải Phòng', 'Normal'),
('Hoàng Văn Em', '0945678901', '56 Lê Lợi, Cần Thơ', 'Normal'),
('Vũ Thị Phương', '0956789012', '89 Đinh Tiên Hoàng, Huế', 'Normal'),
('Đặng Quốc Giàu', '0967890123', '11 Phan Chu Trinh, Đà Lạt', 'Normal');

INSERT INTO products (product_name, category, price, stock) 
VALUES
('Sữa TH True Milk 1L', 'Đồ uống', 28000, 150),
('Nước suối Lavie 500ml', 'Đồ uống', 8000, 300),
('Trà xanh Không độ 350ml', 'Đồ uống', 12000, 200),
('Bánh mì sandwich', 'Bánh kẹo', 25000, 80),
('Bánh Oreo gói lớn', 'Bánh kẹo', 45000, 120),
('Kẹo dẻo Haribo 100g', 'Bánh kẹo', 38000, 90),
('Dầu ăn Neptune 1L', 'Thực phẩm', 65000, 60),
('Mì tôm Hảo Hảo thùng 30 gói', 'Thực phẩm', 165000, 40),
('Gạo ST25 5kg', 'Thực phẩm', 125000, 25),
('Nước tăng lực Sting 330ml', 'Đồ uống', 12000, 0);

INSERT INTO orders (customer_id, order_date, status) 
VALUES
(1, '2025-04-01', 'completed'),
(2, '2025-04-05', 'completed'),
(3, '2025-04-08', 'cancelled'),
(4, '2025-04-10', 'completed'),
(5, '2025-04-15', 'completed');

INSERT INTO order_details (order_id, product_id, quantity, total_price) 
VALUES
(1, 1, 3, 84000),
(1, 4, 2, 50000),
(1, 7, 1, 65000),
(2, 8, 2, 330000),
(2, 9, 1, 125000),
(2, 2, 5, 40000),
(3, 5, 4, 180000),
(3, 6, 2, 76000),
(4, 3, 6, 72000),
(4, 1, 2, 56000),
(5, 8, 1, 165000),
(5, 2, 10, 80000);

UPDATE products 
SET stock = stock - 5 
WHERE id = 1;