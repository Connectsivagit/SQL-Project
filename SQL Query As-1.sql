##Get all customers whose first name starts with 'J' and who are active.

USE sakila;

SELECT
    customer_id,
    first_name,
    last_name,
    active
FROM customer
WHERE first_name LIKE 'J%'
AND active = 1;

## Find all films where the title contains the word 'ACTION' or the description contains 'WAR'.

USE sakila;

SELECT
    film_id,
    title,
    description
FROM film
WHERE title LIKE '%ACTION%'
OR description LIKE '%WAR%';

## List all customers whose last name is not 'SMITH' and whose first name ends with 'a'

USE sakila;

SELECT
    customer_id,
    first_name,
    last_name
FROM customer
WHERE last_name <> 'SMITH'
AND first_name LIKE '%a';

##Get all films where the rental rate is greater than 3.0 and the replacement cost is not null

USE sakila;

SELECT
    film_id,
    title,
    rental_rate,
    replacement_cost
FROM film
WHERE rental_rate > 3.0
AND replacement_cost IS NOT NULL;

## Count how many customers exist in each store who have active status = 1

SELECT
    store_id,
    COUNT(*) AS active_customers
FROM customer
WHERE active = 1
GROUP BY store_id;

##Show distinct film ratings available in the film table.

SELECT DISTINCT
    rating
FROM film;

## Find the number of films for each rental duration where the average length is more than 100 minutes.

SELECT
    rental_duration,
    COUNT(*) AS total_films,
    AVG(length) AS average_length
FROM film
GROUP BY rental_duration
HAVING AVG(length) > 100;

## List payment dates and total amount paid per date, but only include days where more than 100 payments were made.

SELECT
    DATE(payment_date) AS payment_day,
    COUNT(*) AS total_payments,
    SUM(amount) AS total_amount
FROM payment
GROUP BY DATE(payment_date)
HAVING COUNT(*) > 100
ORDER BY payment_day;

## Find customers whose email address is null or ends with '.org'.

SELECT
    customer_id,
    first_name,
    last_name,
    email
FROM customer
WHERE email IS NULL
OR email LIKE '%.org';

## List all films with rating 'PG' or 'G', and order them by rental rate in descending order.

SELECT
    film_id,
    title,
    rating,
    rental_rate
FROM film
WHERE rating = 'PG'
OR rating = 'G'
ORDER BY rental_rate DESC;

## Count how many films exist for each length where the film title starts with 'T' and the count is more than 5.

SELECT
    length,
    COUNT(*) AS total_films
FROM film
WHERE title LIKE 'T%'
GROUP BY length
HAVING COUNT(*) > 5
ORDER BY length;

## List all actors who have appeared in more than 10 films.

SELECT
    a.actor_id,
    a.first_name,
    a.last_name,
    COUNT(fa.film_id) AS total_films
FROM actor AS a
JOIN film_actor AS fa
ON a.actor_id = fa.actor_id
GROUP BY
    a.actor_id,
    a.first_name,
    a.last_name
HAVING COUNT(fa.film_id) > 10
ORDER BY total_films DESC;

## Find the top 5 films with the highest rental rates and longest lengths combined, ordering by rental rate first and length second.

SELECT
    film_id,
    title,
    rental_rate,
    length
FROM film
ORDER BY
    rental_rate DESC,
    length DESC
LIMIT 5;

## Show all customers along with the total number of rentals they have made, ordered from most to least rentals.

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(r.rental_id) AS total_rentals
FROM customer AS c
LEFT JOIN rental AS r
ON c.customer_id = r.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
ORDER BY total_rentals DESC;

## List the film titles that have never been rented.

SELECT DISTINCT
    f.film_id,
    f.title
FROM film AS f
LEFT JOIN inventory AS i
ON f.film_id = i.film_id
LEFT JOIN rental AS r
ON i.inventory_id = r.inventory_id
WHERE r.rental_id IS NULL;

## Part 2 ## 

## Identify if there are duplicates in the Customer table. Don't use customer ID to check duplicates.

SELECT
    first_name,
    last_name,
    email,
    store_id,
    address_id,
    active,
    create_date,
    last_update,
    COUNT(*) AS duplicate_count
FROM customer
GROUP BY
    first_name,
    last_name,
    email,
    store_id,
    address_id,
    active,
    create_date,
    last_update
HAVING COUNT(*) > 1;

## Find the number of times the letter 'a' is repeated in film descriptions.

SELECT
    film_id,
    title,
    CHAR_LENGTH(LOWER(description))
    - CHAR_LENGTH(REPLACE(LOWER(description), 'a', ''))
    AS letter_a_count
FROM film;

## Find the number of times each vowel is repeated in film descriptions.

SELECT
    film_id,
    title,

    CHAR_LENGTH(LOWER(description))
    - CHAR_LENGTH(REPLACE(LOWER(description), 'a', '')) AS a_count,

    CHAR_LENGTH(LOWER(description))
    - CHAR_LENGTH(REPLACE(LOWER(description), 'e', '')) AS e_count,

    CHAR_LENGTH(LOWER(description))
    - CHAR_LENGTH(REPLACE(LOWER(description), 'i', '')) AS i_count,

    CHAR_LENGTH(LOWER(description))
    - CHAR_LENGTH(REPLACE(LOWER(description), 'o', '')) AS o_count,

    CHAR_LENGTH(LOWER(description))
    - CHAR_LENGTH(REPLACE(LOWER(description), 'u', '')) AS u_count

FROM film;

## Check if any given year is a leap year or not. You need not consider any Sakila table. Write within the SELECT query with a hardcoded date.

SELECT
    '2024-02-01' AS given_date,
    CASE
        WHEN DAY(LAST_DAY('2024-02-01')) = 29
        THEN 'Leap Year'
        ELSE 'Not a Leap Year'
    END AS result;

## Display the number of days remaining in the current year from today.

SELECT
    CURDATE() AS today,
    YEAR(CURDATE()) AS current_year,
    DATEDIFF(
        MAKEDATE(YEAR(CURDATE()) + 1, 1),
        CURDATE()
    ) AS days_remaining;

## Display quarter number (Q1, Q2, Q3, Q4) for the payment dates from the payment table.

SELECT
    payment_id,
    payment_date,
    CONCAT('Q', QUARTER(payment_date)) AS payment_quarter
FROM payment
ORDER BY payment_date;

## Year wise payments 

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    YEAR(p.payment_date) AS payment_year,
    COUNT(*) AS total_payments,
    SUM(p.amount) AS total_amount
FROM customer AS c
JOIN payment AS p
ON c.customer_id = p.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name,
    YEAR(p.payment_date)
ORDER BY
    c.customer_id,
    payment_year;
 
 ## week wise payments 

 SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    YEARWEEK(p.payment_date, 3) AS payment_week,
    COUNT(*) AS total_payments,
    SUM(p.amount) AS total_amount
FROM customer AS c
JOIN payment AS p
ON c.customer_id = p.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name,
    YEARWEEK(p.payment_date, 3)
ORDER BY
    c.customer_id,
    payment_week;

