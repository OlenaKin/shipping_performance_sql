-- Step 1: Clean dates, calculate shipping interval, and include order status
WITH ship_interval AS (
    SELECT
        shipMethod,
        status,   -- include status column
        DATEDIFF(
            STR_TO_DATE(shippedDate, '%m/%d/%Y'),
            STR_TO_DATE(orderDate, '%Y-%m-%d')
        ) AS shipping_interval
    FROM table_1
    WHERE shippedDate IS NOT NULL 
      AND shippedDate != ''
      AND orderDate IS NOT NULL
      AND orderDate != ''
)
-- Step 2: Aggregate shipping performance metrics by method
	SELECT 
		shipMethod,
		COUNT(*) AS shipping_count,
		ROUND(AVG(shipping_interval), 2) AS avg_interval,
		
		-- calculate avg shipping interval 
		ROUND(SUM(CASE WHEN shipping_interval <= 2 THEN 1 ELSE 0 END) * 100.0 
			/ COUNT(*), 1) AS pct_within_2_days,

		-- calculate fulfillment rate per shipping method
		ROUND(SUM(CASE WHEN status = 'Fulfilled' THEN 1 ELSE 0 END) * 100.0 
			/ COUNT(*), 1) AS fulfillment_rate,
			
		-- calculate cancellation rate
		ROUND(SUM(CASE WHEN status = 'Cancelled' THEN 1 ELSE 0 END) * 100.0 
			/ COUNT(*), 1) AS cancellation_rate,

		-- calculate delay rate
		ROUND(SUM(CASE WHEN status = 'Delayed' THEN 1 ELSE 0 END) * 100.0 
			/ COUNT(*), 1) AS delay_rate

	FROM ship_interval
	GROUP BY shipMethod
	ORDER BY avg_interval DESC;
