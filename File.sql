-- BÀI 1: TỰ ĐỘNG CẬP NHẬT last_modified BẰNG TRIGGER

-- tạo schema
CREATE SCHEMA ss10_bai1;

-- tạo bảng products
CREATE TABLE ss10_bai1.products (
                                    id SERIAL PRIMARY KEY,
                                    name VARCHAR(100) NOT NULL,
                                    price NUMERIC(12,2) NOT NULL CHECK(price > 0),
                                    last_modified TIMESTAMP
);

-- thêm dữ liệu mẫu
INSERT INTO ss10_bai1.products(name, price)
VALUES
    ('Laptop Dell', 20000000),
    ('Laptop HP', 18000000),
    ('Chuột Logitech', 500000),
    ('Bàn phím cơ', 1200000),
    ('Tai nghe Sony', 1500000);

SELECT * FROM ss10_bai1.products;

-- tạo function cập nhật last_modified
CREATE OR REPLACE FUNCTION update_last_modified()
    RETURNS TRIGGER AS
$$
BEGIN

    NEW.last_modified = CURRENT_TIMESTAMP;

    RETURN NEW;

END;
$$ LANGUAGE plpgsql;

-- tạo trigger before update
CREATE OR REPLACE TRIGGER trg_update_last_modified
    BEFORE UPDATE
    ON ss10_bai1.products
    FOR EACH ROW
EXECUTE FUNCTION update_last_modified();

-- test update giá sản phẩm
UPDATE ss10_bai1.products
SET price = 22000000
WHERE id = 1;

SELECT * FROM ss10_bai1.products;

-- test update nhiều bản ghi
UPDATE ss10_bai1.products
SET price = price + 100000
WHERE price < 2000000;

SELECT * FROM ss10_bai1.products;

