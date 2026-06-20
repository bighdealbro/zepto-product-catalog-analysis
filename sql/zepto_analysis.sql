DROP TABLE IF EXISTS zepto_products;
--Creating Table
CREATE TABLE zepto_products (
	product_id SERIAL PRIMARY KEY,
    category VARCHAR(100),
    name VARCHAR(255),
    mrp INT,
    discountpercent INT,
    availablequantity INT,
    discountedsellingprice INT,
    weightingms INT,
    outofstock BOOLEAN,
    quantity INT
);
--Basic Exploration
--1)Number Of Rows:3732
SELECT 
	COUNT(*)
FROM
	zepto_products;
--2)Number Of Columns:10(9 from dataset+1 surrogate key)
SELECT 
	COUNT(*) AS column_count 
FROM 
	INFORMATION_SCHEMA.COLUMNS 
WHERE 
	TABLE_NAME = 'zepto_products';
--3)What does each column represent:
SELECT 
	* 
FROM 
	INFORMATION_SCHEMA.COLUMNS 
WHERE 
	TABLE_NAME = 'zepto_products';
--4)Missing Values:None
SELECT
    COUNT(*) - COUNT(category) AS missing_category,
    COUNT(*) - COUNT(name) AS missing_name,
    COUNT(*) - COUNT(mrp) AS missing_mrp,
    COUNT(*) - COUNT(discountpercent) AS missing_discountpercent,
    COUNT(*) - COUNT(availablequantity) AS missing_availablequantity,
    COUNT(*) - COUNT(discountedsellingprice) AS missing_discountedsellingprice,
    COUNT(*) - COUNT(weightingms) AS missing_weightingms,
    COUNT(*) - COUNT(outofstock) AS missing_outofstock,
    COUNT(*) - COUNT(quantity) AS missing_quantity
FROM zepto_products;
--5)Null Values:None
SELECT 
	COUNT(*) AS rows_with_nulls
FROM 
	zepto_products
WHERE 
	category IS NULL
    OR name IS NULL
    OR mrp IS NULL
    OR discountpercent IS NULL
    OR availablequantity IS NULL
    OR discountedsellingprice IS NULL
    OR weightingms IS NULL
    OR outofstock IS NULL
    OR quantity IS NULL;
--Basic View:
SELECT *
FROM
	zepto_products
LIMIT 5;
--Zero Weights or Prices:None
SELECT
	*
FROM
	zepto_products
WHERE
	mrp=0	 
	OR weightInGms=0;
--Impossible Discounts:None
SELECT
	COUNT(*)
FROM
	zepto_products
WHERE
	discountPercent<0 
	OR discountPercent>100;
--Different Categories:
SELECT
	DISTINCT(category)
FROM
	zepto_products
ORDER BY
	category;
--Checking Out Of Stock count:453 items are out of stock
SELECT
	outOfStock,
	COUNT(product_id) as "Number Of Products"
FROM
	zepto_products
GROUP BY
	outOfStock
--Repeated Product Names:Several repeated product names are observed
SELECT
	name,
	COUNT(product_id) as "Number Of Products"
FROM
	zepto_products
GROUP BY
	name
HAVING 
	COUNT(product_id)>1
ORDER BY
	COUNT(product_id) DESC;


--Data Cleaning


--Changing Columns mrp and discountsellingprice to Ruppees

UPDATE zepto_products
SET
    mrp = mrp / 100.0,
    discountedsellingprice = discountedsellingprice / 100.0;

--Deleting Zero Price Columns

DELETE FROM
	zepto_products
WHERE
	mrp=0;

-- 1. Which categories contain the most products?
SELECT
    category,
    COUNT(product_id) AS product_count
FROM zepto_products
GROUP BY category
ORDER BY product_count DESC
LIMIT 1;
-- Cooking Essentials contains the largest product assortment.


-- 2. What is the average selling price for each category?
SELECT
    category,
    ROUND(AVG(discountedsellingprice), 2) AS avg_selling_price
FROM 
	zepto_products
GROUP BY 
	category
ORDER BY 
	avg_selling_price DESC;


-- 3. What is the average discount percentage for each category?
SELECT
    category,
    ROUND(AVG(discountpercent), 2) AS avg_discount_percent
FROM 
	zepto_products
GROUP BY 	
	category
ORDER BY 
	avg_discount_percent DESC;


-- 4. Which categories have the highest average MRP?
SELECT
    category,
    ROUND(AVG(mrp), 2) AS avg_mrp
FROM 
	zepto_products
GROUP BY 
	category
ORDER BY
	avg_mrp DESC;


-- 5. Which are the top 10 most expensive products by MRP?
SELECT
    category,
    name,
    mrp
FROM 
	zepto_products
ORDER BY 
	mrp DESC
LIMIT 10;


-- 6. Which are the top 10 cheapest products by selling price?
SELECT
    category,
    name,
    discountedsellingprice AS selling_price
FROM 
	zepto_products
WHERE 
	discountedsellingprice > 0
ORDER BY 
	selling_price ASC
LIMIT 10;


-- 7. Which products offer the largest absolute discount amount?
SELECT
    category,
    name,
    (mrp - discountedsellingprice) AS discount_amount
FROM 
	zepto_products
WHERE 
	mrp > discountedsellingprice
ORDER BY 
	discount_amount DESC
LIMIT 10;


-- 8. Which products have the highest discount percentages?
SELECT
    category,
    name,
    discountpercent
FROM 
	zepto_products
ORDER BY 
	discountpercent DESC
LIMIT 10;


-- 9. What is the distribution of products across different discount ranges?
WITH discount_distribution AS (
    SELECT
        CASE
            WHEN discountpercent IS NULL OR discountpercent = 0 THEN 'No Discount'
            WHEN discountpercent <= 10 THEN '0% - 10%'
            WHEN discountpercent <= 20 THEN '10% - 20%'
            WHEN discountpercent <= 30 THEN '20% - 30%'
            WHEN discountpercent <= 50 THEN '30% - 50%'
            ELSE 'Over 50%'
        END AS discount_range
    FROM zepto_products
)
SELECT
    discount_range,
    COUNT(*) AS product_count
FROM discount_distribution
GROUP BY discount_range
ORDER BY
    CASE discount_range
        WHEN 'No Discount' THEN 1
        WHEN '0% - 10%' THEN 2
        WHEN '10% - 20%' THEN 3
        WHEN '20% - 30%' THEN 4
        WHEN '30% - 50%' THEN 5
        ELSE 6
    END;


-- 10. Which categories provide the highest average savings per product?
SELECT
    category,
    ROUND(AVG(mrp - discountedsellingprice), 2) AS avg_savings
FROM 
	zepto_products
GROUP BY 
	category
ORDER BY 
	avg_savings DESC;


-- 11. Which categories offer the best average value based on price per gram?
SELECT
    category,
    ROUND(AVG(discountedsellingprice::NUMERIC/ weightingms),4) AS avg_price_per_gram
FROM 
	zepto_products
WHERE
    weightingms > 0
    AND discountedsellingprice > 0
GROUP BY 
	category
ORDER BY 
	avg_price_per_gram ASC;

-- 12. Which products have the best value for money based on price per gram?
SELECT
    category,
    name,
    discountedsellingprice,
    weightingms,
    ROUND(
        (discountedsellingprice::NUMERIC/ weightingms),4) AS price_per_gram
FROM 
	zepto_products
WHERE
    weightingms > 0
    AND discountedsellingprice > 0
ORDER BY 
	price_per_gram ASC
LIMIT 10;

-- 13. Which categories have the highest number of out-of-stock products?
SELECT
	category,
	COUNT(product_id) AS OutOfStockCnt
FROM
	zepto_products
WHERE
	outOfStock IS TRUE
GROUP BY
	CATEGORY
ORDER BY
	OutOfStockCnt DESC
LIMIT 10;

-- 14. Which categories have the highest out-of-stock percentage?
SELECT 
    category, 
    ROUND((COUNT(CASE WHEN outOfStock IS TRUE THEN 1 END)::NUMERIC / COUNT(product_id) * 100), 2) AS OutOfStockPerc
FROM 
    zepto_products
GROUP BY 
    category
ORDER BY 
    OutOfStockPerc DESC
LIMIT 10;

-- 15. Which products have the highest available inventory?
SELECT
    category,
    name,
    availableQuantity
FROM 
	zepto_products
ORDER BY 
	availableQuantity DESC
LIMIT 10;

-- 16. Which categories have the largest total available inventory?
SELECT
    category,
    SUM(availableQuantity) AS TotalAvailQuant
FROM 
	zepto_products
GROUP BY
	category
ORDER BY 
	TotalAvailQuant DESC
LIMIT 10;

-- 17. What is the relationship between product weight and selling price?
SELECT
    weightingms,
    discountedsellingprice
FROM 
	zepto_products
WHERE
    weightingms > 0
    AND discountedsellingprice > 0;
-- Product weight and selling price show a moderate positive relationship (r = 0.47), 
--indicating that heavier products tend to be priced higher, 
--though weight is not the sole pricing factor.


-- 18. Do higher-priced products tend to receive larger discounts?
SELECT
	mrp AS RetailPrice,
	discountPercent,
	discountedsellingprice AS SellingPirce
FROM
	zepto_products
ORDER BY
	RetailPrice DESC;


-- 19. Which categories contain products with the widest price ranges?
SELECT
    category,
    MAX(discountedsellingprice) - MIN(discountedsellingprice) AS price_range
FROM 
	zepto_products
WHERE 
	discountedsellingprice > 0
GROUP BY 
	category
ORDER BY 
	price_range DESC;

-- 20.Which categories contribute the most potential revenue?
SELECT
    category,
    ROUND(SUM(discountedsellingprice * availablequantity),2) AS potential_revenue
FROM 
	zepto_products
WHERE 
	outofstock = FALSE
GROUP BY 
	category
ORDER BY 
	potential_revenue DESC;





	
	
	

	