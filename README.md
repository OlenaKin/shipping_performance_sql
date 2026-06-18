**Shipping Performance Analysis (SQL Project)**





This project analyzes shipping performance across different shipping methods using SQL.

The goal is to evaluate speed, reliability, and operational efficiency by calculating key performance metrics such as:



* Average shipping interval
* % of orders shipped within 2 days
* Fulfillment rate
* Cancellation rate
* Delay rate



The dataset includes order dates, shipped dates, shipping methods, and order status values such as Fulfilled, Cancelled, Delayed, Approved, and New.



**Objectives**

This project answers the following business questions:



* Which shipping method is the fastest?
* Which method is the most reliable?
* Which method has the highest cancellation or delay rate?
* How many orders are shipped using each method?
* How does order status impact overall performance?



These insights help identify operational bottlenecks and guide decisions on which shipping methods to prioritize or improve.



**SQL Logic Overview**



The analysis is performed in two main steps:



1\. Clean and prepare the data

Convert date formats



Calculate the shipping interval (days between order and shipment)



Include order status for later KPI calculations



2\. Aggregate performance metrics

For each shipping method, the query calculates:



* Total number of shipments
* Average shipping interval
* % shipped within 2 days
* Fulfillment rate
* Cancellation rate
* Delay rate



**Final SQL Query**

sql

\-- Step 1: Clean dates, calculate shipping interval, and include order status

WITH ship\_interval AS (

&#x20;   SELECT

&#x20;       shipMethod,

&#x20;       status,   -- include status column

&#x20;       DATEDIFF(

&#x20;           STR\_TO\_DATE(shippedDate, '%m/%d/%Y'),

&#x20;           STR\_TO\_DATE(orderDate, '%Y-%m-%d')

&#x20;       ) AS shipping\_interval

&#x20;   FROM table\_1

&#x20;   WHERE shippedDate IS NOT NULL

&#x20;     AND shippedDate != ''

&#x20;     AND orderDate IS NOT NULL

&#x20;     AND orderDate != ''

)



\-- Step 2: Aggregate shipping performance metrics by method

SELECT

&#x20;   shipMethod,

&#x20;   COUNT(\*) AS shipping\_count,

&#x20;   ROUND(AVG(shipping\_interval), 2) AS avg\_interval,



&#x20;   -- % shipped within 2 days

&#x20;   ROUND(

&#x20;       SUM(CASE WHEN shipping\_interval <= 2 THEN 1 ELSE 0 END) \* 100.0

&#x20;       / COUNT(\*), 1

&#x20;   ) AS pct\_within\_2\_days,



&#x20;   -- fulfillment rate

&#x20;   ROUND(

&#x20;       SUM(CASE WHEN status = 'Fulfilled' THEN 1 ELSE 0 END) \* 100.0

&#x20;       / COUNT(\*), 1

&#x20;   ) AS fulfillment\_rate,



&#x20;   -- cancellation rate

&#x20;   ROUND(

&#x20;       SUM(CASE WHEN status = 'Cancelled' THEN 1 ELSE 0 END) \* 100.0

&#x20;       / COUNT(\*), 1

&#x20;   ) AS cancellation\_rate,



&#x20;   -- delay rate

&#x20;   ROUND(

&#x20;       SUM(CASE WHEN status = 'Delayed' THEN 1 ELSE 0 END) \* 100.0

&#x20;       / COUNT(\*), 1

&#x20;   ) AS delay\_rate



FROM ship\_interval

GROUP BY shipMethod

ORDER BY avg\_interval DESC;



**Visualizations**

To make the insights easier to interpret, the following charts were created:



* Total shipments by shipping method
* Average shipping interval (days)
* % shipped within 2 days
* Fulfillment rates



These visuals help compare performance across methods and highlight areas for improvement.





**Project Structure**

Code

shipping-performance-sql/

│

├── queries/

│   └── shipping\_performance.sql

│

├── visuals/

│   ├── total\_shipments.png

│   ├── avg\_interval.png

│   ├── pct\_within\_2\_days.png

│   ├── fulfillment\_rate.png

│   └── status\_distribution.png

│

├── results/

│   └── shipping\_method\_summary.csv

│

└── README.md



**Technologies Used**

* SQL (MySQL syntax)
* Excel / Google Sheets (visualizations)
* Pivot tables \& slicers
* Basic data cleaning and KPI calculation



**Notes**

This project demonstrates practical SQL skills including:



* CTEs
* Date parsing
* Conditional aggregation
* KPI creation
* Data cleaning
* Business‑oriented analysis

