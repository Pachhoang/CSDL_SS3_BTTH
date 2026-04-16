USE Session3;
CREATE TABLE product(
	id VARCHAR(10) PRIMARY KEY ,
    name VARCHAR(50) NOT NULL,
    size ENUM('M' , 'L', 'XL'),
    price DECIMAL(10,2)
);

INSERT INTO product ( id ,name,size,price)
VALUES
	('P01', 'Áo sơ mi trắng', 'L', '250000'),
    ('P02', 'Quần Jean xanh', 'M', '450000'),
    ('P03', 'Áo thun Basic', 'XL', '150000'),
    ('P04', 'Áo hoodie', NULL, '-200000');
    
UPDATE product
SET price = '400000'
WHERE id='P02';

UPDATE product
Set price=price*1.1;

DELETE FROM product
WHERE id = 'P03';

-- Xem toàn bộ sản phẩm
SELECT * FROM product;

-- In nhãn sản phẩm
SELECT name,size FROM product;

-- Giá > 300000
SELECT * FROM product
WHERE price > 300000;