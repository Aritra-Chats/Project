/* • Display all sales records */
SELECT 'Displaying all records: ' AS message;
SELECT * FROM sales;

/* • Calculate total sales revenue */
SELECT char(10) ||'Total Sales: ' || SUM(price * quantity) FROM sales;

/* Identify the top-selling product by quantity */
SELECT char(10) || 'Top-selling products based on quantity: ' AS message;
SELECT product, SUM(quantity) AS total_quantity FROM sales GROUP BY product ORDER BY total_quantity DESC;

/* Calculate total revenue generated in each city */
SELECT char(10) || 'Total revenue generate in each city: ' AS message;
SELECT city, SUM(price * quantity) AS revenue FROM sales GROUP BY city;

/* Calculate category-wise revenue */
SELECT char(10) || 'Category-wise revenue: ' AS message;
SELECT category, SUM(price * quantity) AS revenue FROM sales GROUP BY category;

/* Identify the highest-value order */
SELECT char(10) || 'Highest-value order: ' AS message;
SELECT * FROM sales WHERE ((price * quantity) = (SELECT MAX(price * quantity) FROM sales));

/* Calculate the average product price. */
SELECT char(10) || 'Average Product Price: ' || AVG(price) FROM sales