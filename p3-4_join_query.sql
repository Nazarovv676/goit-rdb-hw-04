USE goit_rdb_hw_03;

SELECT
    order_details.id AS order_detail_id,
    order_details.order_id AS order_id,
    orders.date AS order_date,
    customers.id AS customer_id,
    customers.name AS customer_name,
    employees.employee_id AS employee_id,
    employees.first_name AS employee_first_name,
    employees.last_name AS employee_last_name,
    shippers.id AS shipper_id,
    shippers.name AS shipper_name,
    products.id AS product_id,
    products.name AS product_name,
    categories.id AS category_id,
    categories.name AS category_name,
    suppliers.id AS supplier_id,
    suppliers.name AS supplier_name,
    order_details.quantity AS quantity,
    products.price AS product_price,
    products.unit AS product_unit,
    suppliers.contact AS supplier_contact,
    suppliers.address AS supplier_address,
    suppliers.city AS supplier_city,
    suppliers.postal_code AS supplier_postal_code,
    suppliers.country AS supplier_country,
    suppliers.phone AS supplier_phone
FROM
    order_details
    INNER JOIN orders ON order_details.order_id = orders.id
    INNER JOIN customers ON orders.customer_id = customers.id
    INNER JOIN employees ON orders.employee_id = employees.employee_id
    INNER JOIN shippers ON orders.shipper_id = shippers.id
    INNER JOIN products ON order_details.product_id = products.id
    INNER JOIN categories ON products.category_id = categories.id
    INNER JOIN suppliers ON products.supplier_id = suppliers.id;

SELECT COUNT(*) AS row_count
FROM
    order_details
    INNER JOIN orders ON order_details.order_id = orders.id
    INNER JOIN customers ON orders.customer_id = customers.id
    INNER JOIN employees ON orders.employee_id = employees.employee_id
    INNER JOIN shippers ON orders.shipper_id = shippers.id
    INNER JOIN products ON order_details.product_id = products.id
    INNER JOIN categories ON products.category_id = categories.id
    INNER JOIN suppliers ON products.supplier_id = suppliers.id;

SELECT COUNT(*) AS row_count_left_orders_anchor
FROM
    orders
    LEFT JOIN order_details ON order_details.order_id = orders.id
    LEFT JOIN customers ON orders.customer_id = customers.id
    LEFT JOIN employees ON orders.employee_id = employees.employee_id
    LEFT JOIN shippers ON orders.shipper_id = shippers.id
    LEFT JOIN products ON order_details.product_id = products.id
    LEFT JOIN categories ON products.category_id = categories.id
    LEFT JOIN suppliers ON products.supplier_id = suppliers.id;

SELECT
    COUNT(*) AS row_count_left_products_anchor
FROM
    products
    LEFT JOIN order_details ON order_details.product_id = products.id
    LEFT JOIN orders ON order_details.order_id = orders.id
    LEFT JOIN customers ON orders.customer_id = customers.id
    LEFT JOIN employees ON orders.employee_id = employees.employee_id
    LEFT JOIN shippers ON orders.shipper_id = shippers.id
    LEFT JOIN categories ON products.category_id = categories.id
    LEFT JOIN suppliers ON products.supplier_id = suppliers.id;

SELECT
    order_details.id AS order_detail_id,
    order_details.order_id AS order_id,
    orders.date AS order_date,
    customers.id AS customer_id,
    customers.name AS customer_name,
    employees.employee_id AS employee_id,
    employees.first_name AS employee_first_name,
    employees.last_name AS employee_last_name,
    shippers.id AS shipper_id,
    shippers.name AS shipper_name,
    products.id AS product_id,
    products.name AS product_name,
    categories.id AS category_id,
    categories.name AS category_name,
    suppliers.id AS supplier_id,
    suppliers.name AS supplier_name,
    order_details.quantity AS quantity,
    products.price AS product_price,
    products.unit AS product_unit
FROM
    order_details
    INNER JOIN orders ON order_details.order_id = orders.id
    INNER JOIN customers ON orders.customer_id = customers.id
    INNER JOIN employees ON orders.employee_id = employees.employee_id
    INNER JOIN shippers ON orders.shipper_id = shippers.id
    INNER JOIN products ON order_details.product_id = products.id
    INNER JOIN categories ON products.category_id = categories.id
    INNER JOIN suppliers ON products.supplier_id = suppliers.id
WHERE
    employees.employee_id > 3
    AND employees.employee_id <= 10;

SELECT
    categories.name AS category_name,
    COUNT(*) AS rows_in_group,
    AVG(order_details.quantity) AS avg_quantity
FROM
    order_details
    INNER JOIN orders ON order_details.order_id = orders.id
    INNER JOIN customers ON orders.customer_id = customers.id
    INNER JOIN employees ON orders.employee_id = employees.employee_id
    INNER JOIN shippers ON orders.shipper_id = shippers.id
    INNER JOIN products ON order_details.product_id = products.id
    INNER JOIN categories ON products.category_id = categories.id
    INNER JOIN suppliers ON products.supplier_id = suppliers.id
GROUP BY
    categories.name;

SELECT
    categories.name AS category_name,
    COUNT(*) AS rows_in_group,
    AVG(order_details.quantity) AS avg_quantity
FROM
    order_details
    INNER JOIN orders ON order_details.order_id = orders.id
    INNER JOIN customers ON orders.customer_id = customers.id
    INNER JOIN employees ON orders.employee_id = employees.employee_id
    INNER JOIN shippers ON orders.shipper_id = shippers.id
    INNER JOIN products ON order_details.product_id = products.id
    INNER JOIN categories ON products.category_id = categories.id
    INNER JOIN suppliers ON products.supplier_id = suppliers.id
GROUP BY
    categories.name
HAVING
    AVG(order_details.quantity) > 21;

SELECT
    categories.name AS category_name,
    COUNT(*) AS rows_in_group,
    AVG(order_details.quantity) AS avg_quantity
FROM
    order_details
    INNER JOIN orders ON order_details.order_id = orders.id
    INNER JOIN customers ON orders.customer_id = customers.id
    INNER JOIN employees ON orders.employee_id = employees.employee_id
    INNER JOIN shippers ON orders.shipper_id = shippers.id
    INNER JOIN products ON order_details.product_id = products.id
    INNER JOIN categories ON products.category_id = categories.id
    INNER JOIN suppliers ON products.supplier_id = suppliers.id
GROUP BY
    categories.name
HAVING
    AVG(order_details.quantity) > 21
ORDER BY rows_in_group DESC;

SELECT
    categories.name AS category_name,
    COUNT(*) AS rows_in_group,
    AVG(order_details.quantity) AS avg_quantity
FROM
    order_details
    INNER JOIN orders ON order_details.order_id = orders.id
    INNER JOIN customers ON orders.customer_id = customers.id
    INNER JOIN employees ON orders.employee_id = employees.employee_id
    INNER JOIN shippers ON orders.shipper_id = shippers.id
    INNER JOIN products ON order_details.product_id = products.id
    INNER JOIN categories ON products.category_id = categories.id
    INNER JOIN suppliers ON products.supplier_id = suppliers.id
GROUP BY
    categories.name
HAVING
    AVG(order_details.quantity) > 21
ORDER BY rows_in_group DESC
LIMIT 4
OFFSET
    1;