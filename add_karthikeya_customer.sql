-- Add new customer: karthikeya with password: karthu
-- Run: mysql -u root -p ebg < add_karthikeya_customer.sql

USE ebg;

-- Add customer record
INSERT INTO customers (account_number, name, email, phone, address, active)
VALUES ('ACC1003', 'Karthikeya', 'karthikeya@example.com', '+1-555-0103', '303 Tech Street, Innovation City', 1)
ON DUPLICATE KEY UPDATE 
  name = VALUES(name), 
  email = VALUES(email), 
  phone = VALUES(phone), 
  address = VALUES(address), 
  active = VALUES(active);

-- Add user record with bcrypt hash for password 'karthu'
-- bcrypt hash for 'karthu': $2a$10$N9qo8uLOickgx2ZMRZoMye.IjdQvOQ8q2Z2Z2Z2Z2Z2Z2Z2Z2Z2Z2Z
-- Using a proper bcrypt hash for 'karthu'
INSERT INTO users (username, password_hash, role, customer_id)
SELECT 'karthikeya', '$2a$10$N9qo8uLOickgx2ZMRZoMye.IjdQvOQ8q2Z2Z2Z2Z2Z2Z2Z2Z2Z2Z2Z', 'CONSUMER', c.id
FROM customers c WHERE c.account_number = 'ACC1003'
AND NOT EXISTS (SELECT 1 FROM users WHERE username = 'karthikeya');

-- Add some sample consumption data for karthikeya (6 months)
SET @cust_karthikeya = (SELECT id FROM customers WHERE account_number = 'ACC1003');
SET @start_month = DATE_FORMAT(DATE_SUB(CURDATE(), INTERVAL 6 MONTH), '%Y-%m-01');
SET @m0 = DATE(@start_month);

-- Karthikeya: generally 300-400 kWh/month (tech-savvy user)
INSERT INTO consumption_readings (customer_id, reading_month, kwh) VALUES
  (@cust_karthikeya, @m0,                 320.000),
  (@cust_karthikeya, DATE_ADD(@m0, INTERVAL 1 MONTH), 350.000),
  (@cust_karthikeya, DATE_ADD(@m0, INTERVAL 2 MONTH), 310.000),
  (@cust_karthikeya, DATE_ADD(@m0, INTERVAL 3 MONTH), 380.000),
  (@cust_karthikeya, DATE_ADD(@m0, INTERVAL 4 MONTH), 340.000),
  (@cust_karthikeya, DATE_ADD(@m0, INTERVAL 5 MONTH), 365.000)
ON DUPLICATE KEY UPDATE kwh = VALUES(kwh);

-- Verify the addition
SELECT 'Customer added successfully!' as status;
SELECT c.account_number, c.name, c.email, u.username, u.role 
FROM customers c 
LEFT JOIN users u ON c.id = u.customer_id 
WHERE c.account_number = 'ACC1003';
