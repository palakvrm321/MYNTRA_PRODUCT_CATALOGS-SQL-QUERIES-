create database Ecommerce;
use Ecommerce;
select * from myntra_products_catalog;
create table brands (
    BrandName VARCHAR(100) PRIMARY KEY,
    Country VARCHAR(50)
);

INSERT INTO brands VALUES
('DKNY', 'USA'),
('EthnoVogue', 'India'),
('SPYKAR', 'India'),
('Raymond', 'India'),
('Parx', 'India'),
('SHOWOFF', 'India');
select * from brands;

alter table myntra_products_catalog change column `Price (INR)`  price decimal (10,2);
select * from myntra_products_catalog;

-- 1. Get all products for Women, ordered by Price descending
SELECT ProductID, ProductName, Price
FROM myntra_products_catalog
WHERE Gender = 'Women'
ORDER BY Price DESC;

-- 2. Find all products where Price is greater than 5000
SELECT ProductID, ProductName, Price
FROM myntra_products_catalog
WHERE Price > 5000;

-- 3. Count how many products each brand has
SELECT ProductBrand, COUNT(*) AS TotalProducts
FROM myntra_products_catalog
GROUP BY ProductBrand;

-- 4. INNER JOIN: List products with their brand country
SELECT p.ProductName, p.ProductBrand, b.Country
FROM myntra_products_catalog p
INNER JOIN brands b
ON p.ProductBrand = b.BrandName;

-- 5. LEFT JOIN: Show all brands and products (brands with no products will still appear)
SELECT b.BrandName, p.ProductName
FROM brands b
LEFT JOIN myntra_products_catalog p
ON b.BrandName = p.ProductBrand;

-- 6. RIGHT JOIN: Show all products and their brand info (if missing brand info, still show product)
SELECT p.ProductName, b.Country
FROM myntra_products_catalog p
RIGHT JOIN brands b
ON p.ProductBrand = b.BrandName;

-- 7. Find products priced higher than the average price
SELECT ProductID, ProductName, Price
FROM myntra_products_catalog
WHERE Price > (SELECT AVG(Price) FROM myntra_products_catalog);

-- 8. Get the most expensive product(s) by subquery
SELECT ProductID, ProductName, Price
FROM myntra_products_catalog
WHERE Price = (SELECT MAX(Price) FROM myntra_products_catalog);

-- 9. Find total price of all products for Men
SELECT SUM(Price) AS TotalMenPrice
FROM myntra_products_catalog
WHERE Gender = 'Men';

-- 10. Find average price per brand
SELECT ProductBrand, AVG(Price) AS AvgPrice
FROM myntra_products_catalog
GROUP BY ProductBrand;

-- 11. Create a view for quick brand price analysis
CREATE VIEW brand_price_summary AS
SELECT ProductBrand, COUNT(*) AS TotalProducts, AVG(Price) AS AvgPrice
FROM myntra_products_catalog
GROUP BY ProductBrand;
-- Query the view
SELECT * FROM brand_price_summary;

-- 12. Create index on Gender for faster filtering
CREATE INDEX idx_gender ON myntra_products_catalog (Gender(10));

-- 13. Create composite index on (ProductBrand, Price) for brand-based queries
CREATE INDEX idx_brand_price ON myntra_products_catalog (ProductBrand(20), Price);























