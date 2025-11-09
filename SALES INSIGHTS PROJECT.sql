CREATE DATABASE ORDERS;
USE ORDERS;
SELECT * FROM ORDERS_table LIMIT 5;
SHOW COLUMNS FROM ORDERS_TABLE;

ALTER TABLE ORDERS_table
ADD COLUMN `Cost Price` DECIMAL(10,2);
SET SQL_SAFE_UPDATES = 0;

UPDATE ORDERS_table
SET `Cost Price` = `Sales Price` * 0.7
WHERE `Sales Price` IS NOT NULL;
SELECT `Sales Price`, `Cost Price` FROM ORDERS_TABLE LIMIT 5;




SELECT `Product Id`, SUM(`Sales Price`) as SALES
FROM ORDERS_table
GROUP BY `Product Id`
ORDER BY SALES DESC;


SELECT `Region`, `Product ID`, SUM(`Sales Price`) as SALES
FROM ORDERS_table
GROUP BY `Region`, `Product ID`
ORDER BY `Region`, SALES DESC; 

CREATE TEMPORARY TABLE region_product_sales AS
SELECT 
  `Region`, 
  `Product ID`, 
  SUM(`Sales Price`) AS Total_Sales
FROM orders_table
GROUP BY `Region`, `Product ID`;

SELECT *FROM (SELECT `Region`, `Product ID`, SUM(`Sales Price`) AS Total_Sales,
        RANK() OVER (PARTITION BY `Region` ORDER BY SUM(`Sales Price`) DESC) AS rnk
    FROM orders_table
    GROUP BY `Region`, `Product ID`
) ranked
WHERE rnk <= 5;

SELECT MONTH(`Order Date`) AS MONTH,
SUM(CASE WHEN YEAR(`Order Date`) = 2022 THEN `Sales Price` ELSE 0 END) AS Sales_2022,
SUM(CASE WHEN YEAR(`Order Date`) = 2023 THEN `Sales Price` ELSE 0 END) AS Sales_2023,

ROUND(CASE WHEN SUM(CASE WHEN YEAR(`Order Date`) = 2022 THEN `Sales Price` ELSE 0 END) = 0
THEN NULL
ELSE
(SUM(CASE WHEN YEAR(`Order Date`) = 2023 THEN `Sales Price` ELSE 0 END)-SUM(CASE WHEN YEAR(`Order Date`) = 2022 THEN `Sales Price` ELSE 0 END))
/SUM(CASE WHEN YEAR(`Order Date`) = 2022 THEN `Sales Price` ELSE 0 END)
* 100
  END,2
  ) AS Growth_Percentage
  FROM ORDERS_TABLE
  WHERE YEAR(`Order Date`) IN (2022, 2023)
  GROUP BY MONTH(`Order Date`)
  ORDER BY Month;
  
  SELECT * FROM ( SELECT `Category`, MONTH(`Order Date`) AS Month_Number,
                SUM(`Sales Price`) AS Total_Sales,
                RANK() OVER( PARTITION BY `Category` 
                ORDER BY SUM(`Sales Price`) DESC 
                ) AS rnk
                FROM ORDERS_table
                GROUP BY `Category`, MONTH(`Order Date`)
                ) AS ranked
                WHERE rnk = 1;
                
SELECT `Sub Category`,
	SUM(CASE WHEN YEAR(`Order Date`) = 2022 THEN `Sales Price`- `Cost Price` ELSE 0 END) AS Profit_2022,
    SUM(CASE WHEN YEAR(`Order Date`) = 2023 THEN `Sales Price`- `Cost Price` ELSE 0 END) AS Profit_2023,
    (SUM(CASE WHEN YEAR(`Order Date`) = 2023 THEN `Sales Price`- `Cost Price` ELSE 0 END)- 
    SUM(CASE WHEN YEAR(`Order Date`) = 2022 THEN `Sales Price`- `Cost Price` ELSE 0 END)) 
    AS Profit_Growth
    FROM ORDERS_TABLE
    WHERE YEAR(`Order Date`) IN (2022, 2023)
    GROUP BY `Sub Category`
    ORDER BY Profit_Growth DESC
    LIMIT 1;
    
   
    

  
         
         