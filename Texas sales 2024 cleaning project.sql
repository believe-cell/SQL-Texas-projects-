select *
from texas_sale;

-- : Create clean table without duplicate columns
-- removing duplicates by creating a new table
CREATE TABLE texas_clean AS
SELECT DISTINCT *
FROM texas_sale;

select *
from texas_clean;


-- Deleting the first useless column
ALTER TABLE texas_clean
DROP COLUMN `Customer ID`;

ALTER TABLE texas_clean
DROP COLUMN `Order ID`;

ALTER TABLE texas_clean
DROP COLUMN `Discount`;

ALTER TABLE texas_clean
DROP COLUMN `Delivery Service ID`;

select *
from texas_clean;

-- REMOVING DUPLICATES
-- Checking for duplicates
SELECT 
    `product name`, `product category`, `quantity`, `unit price`, `total value`, `order & delivery date`, COUNT(*) as duplicate_count
FROM texas_clean
GROUP BY 
     `product name`, `product category`, `quantity`, `unit price`, `total value`, `order & delivery date`
HAVING COUNT(*) > 1;


-- Convert to upper case (first letter uppercase, rest lowercase)

UPDATE texas_clean
SET `Product name` = UPPER( `Product name` );

UPDATE texas_clean
SET `Product category` = UPPER( `Product category` );

select *
from texas_clean;


-- standardized the date columns
UPDATE texas_clean
SET `order & delivery date` =
CASE
    WHEN `order & delivery date` LIKE '%-%-%'
    THEN DATE_FORMAT(
        STR_TO_DATE(`order & delivery date`, '%d-%m-%Y'),
        '%Y-%m-%d'
    )

    WHEN `order & delivery date` LIKE '%,%'
    THEN DATE_FORMAT(
        STR_TO_DATE(`order & delivery date`, '%W, %d %M %Y'),
        '%Y-%m-%d'
    )

    ELSE `order & delivery date`
END;

select *
from texas_clean;

alter table texas_clean
RENAME COLUMN `Order & Delivery Date` TO Order_Delivery_Date;

select *
from texas_clean;

-- standardized_date
SELECT DATE_FORMAT(Order_Delivery_Date, '%Y-%m-%d') AS standardized_date
FROM texas_clean;


UPDATE texas_clean
SET Order_Delivery_Date = CASE
    WHEN Order_Delivery_Date REGEXP '^[0-9]{4}-[0-9]{2}-[0-9]{2}$' THEN Order_Delivery_Date -- Already in correct format
    WHEN Order_Delivery_Date REGEXP '^[0-9]{1,2}/[0-9]{1,2}/[0-9]{4}$' THEN STR_TO_DATE(Order_Delivery_Date, '%m/%d/%Y')
    WHEN Order_Delivery_Date REGEXP '^[A-Za-z]+ [0-9]{1,2}, [0-9]{4}$' THEN STR_TO_DATE(Order_Delivery_Date, '%M %e, %Y')
    ELSE Order_Delivery_Date -- Keep as is if no match
END;
 
