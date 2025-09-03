-- =====================================
-- 1. Top 10 Most Rented Movies
-- =====================================
SELECT f.title, COUNT(r.rental_id) AS rental_count
FROM film f
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
GROUP BY f.title
ORDER BY rental_count DESC
LIMIT 10;

-- =====================================
-- 2. Top 10 Customers by Spending
-- =====================================
SELECT c.customer_id, CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    SUM(p.amount) AS total_spent
FROM customer c
JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id, customer_name
ORDER BY total_spent DESC
LIMIT 10;

-- =====================================
-- 3. Revenue by Category
-- =====================================
SELECT c.name AS category, SUM(p.amount) AS revenue
FROM payment p
JOIN rental r ON p.rental_id = r.rental_id
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
GROUP BY c.name
ORDER BY revenue DESC;

-- =====================================
-- 4. Monthly Rental Trends
-- =====================================
SELECT DATE_FORMAT(r.rental_date, '%Y-%m') AS rental_month,
    COUNT(r.rental_id) AS rentals
FROM rental r
GROUP BY rental_month
ORDER BY rental_month;

-- =====================================
-- 5. Staff Performance (Rentals Processed)
-- =====================================
SELECT s.staff_id, CONCAT(s.first_name, ' ', s.last_name) AS staff_name,
    COUNT(r.rental_id) AS rentals_processed
FROM staff s
JOIN rental r ON s.staff_id = r.staff_id
GROUP BY s.staff_id, staff_name
ORDER BY rentals_processed DESC;