USE md2;


DROP TABLE IF EXISTS products_demo;
DROP TABLE IF EXISTS categories_demo;

CREATE TABLE categories_demo (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL
);

CREATE TABLE products_demo (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    quantity INT NOT NULL,
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES categories_demo(category_id)
);

-- Thêm dữ liệu nền cho bảng danh mục
INSERT INTO categories_demo (category_name) VALUES 
('Điện tử'), 
('Gia dụng'), 
('Thời trang');

-- Thêm dữ liệu nền cho bảng sản phẩm
INSERT INTO products_demo (product_name, price, quantity, category_id) VALUES
('Tivi Sony 55 inch', 15000000.00, 10, 1),
('Tủ lạnh Samsung', 12000000.00, 5, 2),
('Áo khoác gió', 500000.00, 20, 3);



-- Thao tác 1: Thêm 3 sản phẩm mới vào bảng products_demo
INSERT INTO products_demo (product_name, price, quantity, category_id) VALUES
('Điện thoại iPhone 15', 22000000.00, 15, 1),
('Máy giặt LG', 9500000.00, 8, 2),
('Quần jean nam', 350000.00, 50, 3);

-- Thao tác 2: Cập nhật giá của một sản phẩm đã có (Ví dụ: Tăng giá Tủ lạnh Samsung)
UPDATE products_demo 
SET price = 12500000.00 
WHERE product_name = 'Tủ lạnh Samsung';

-- Thao tác 3: Xóa một sản phẩm khỏi hệ thống (Ví dụ: Xóa sản phẩm 'Áo khoác gió')
DELETE FROM products_demo 
WHERE product_name = 'Áo khoác gió';