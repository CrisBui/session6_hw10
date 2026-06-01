
CREATE TABLE OldCustomers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE NewCustomers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(50)
);

-- 1
SELECT name, city FROM OldCustomers
UNION
SELECT name, city FROM NewCustomers;

-- 2
SELECT name, city FROM OldCustomers
INTERSECT
SELECT name, city FROM NewCustomers;

-- 3
SELECT city, COUNT(*) AS total_customers
FROM (
    SELECT id, city FROM OldCustomers
    UNION ALL
    SELECT id, city FROM NewCustomers
) AS CombinedCustomers
GROUP BY city;

-- 4
SELECT city, COUNT(*) AS max_customers
FROM (
    SELECT id, city FROM OldCustomers
    UNION ALL
    SELECT id, city FROM NewCustomers
) AS CombinedCustomers
GROUP BY city
HAVING COUNT(*) = (
    SELECT MAX(city_count)
    FROM (
        SELECT COUNT(*) AS city_count
        FROM (
            SELECT id, city FROM OldCustomers
            UNION ALL
            SELECT id, city FROM NewCustomers
        ) AS InnerCombined
        GROUP BY city
    ) AS t
);
