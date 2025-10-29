-- Add New Customers to Electric Bill Generator System
-- Run: mysql -u root -p ebg < add_customers.sql

USE ebg;

-- Add new customers
INSERT INTO customers (account_number, name, email, phone, address, active)
VALUES
  ('ACC1003', 'John Smith', 'john.smith@email.com', '+1-555-0103', '123 Oak Street, Springfield', 1),
  ('ACC1004', 'Sarah Wilson', 'sarah.wilson@email.com', '+1-555-0104', '456 Pine Avenue, Shelbyville', 1),
  ('ACC1005', 'Mike Johnson', 'mike.johnson@email.com', '+1-555-0105', '789 Elm Drive, Capital City', 1),
  ('ACC1006', 'Lisa Brown', 'lisa.brown@email.com', '+1-555-0106', '321 Maple Lane, Springfield', 1),
  ('ACC1007', 'David Davis', 'david.davis@email.com', '+1-555-0107', '654 Cedar Road, Shelbyville', 1)
ON DUPLICATE KEY UPDATE 
  name = VALUES(name), 
  email = VALUES(email), 
  phone = VALUES(phone), 
  address = VALUES(address), 
  active = VALUES(active);

-- Add corresponding user accounts for these customers
-- Password hash for 'password' is: $2a$10$7EqJtq98hPqEX7fNZaFWoOhi5IVx1sxi4iFf9Pp3WQ8b7a7F8B/9.

INSERT INTO users (username, password_hash, role, customer_id)
SELECT 'john_smith', '$2a$10$7EqJtq98hPqEX7fNZaFWoOhi5IVx1sxi4iFf9Pp3WQ8b7a7F8B/9.', 'CONSUMER', c.id
FROM customers c WHERE c.account_number = 'ACC1003'
AND NOT EXISTS (SELECT 1 FROM users WHERE username = 'john_smith');

INSERT INTO users (username, password_hash, role, customer_id)
SELECT 'sarah_wilson', '$2a$10$7EqJtq98hPqEX7fNZaFWoOhi5IVx1sxi4iFf9Pp3WQ8b7a7F8B/9.', 'CONSUMER', c.id
FROM customers c WHERE c.account_number = 'ACC1004'
AND NOT EXISTS (SELECT 1 FROM users WHERE username = 'sarah_wilson');

INSERT INTO users (username, password_hash, role, customer_id)
SELECT 'mike_johnson', '$2a$10$7EqJtq98hPqEX7fNZaFWoOhi5IVx1sxi4iFf9Pp3WQ8b7a7F8B/9.', 'CONSUMER', c.id
FROM customers c WHERE c.account_number = 'ACC1005'
AND NOT EXISTS (SELECT 1 FROM users WHERE username = 'mike_johnson');

INSERT INTO users (username, password_hash, role, customer_id)
SELECT 'lisa_brown', '$2a$10$7EqJtq98hPqEX7fNZaFWoOhi5IVx1sxi4iFf9Pp3WQ8b7a7F8B/9.', 'CONSUMER', c.id
FROM customers c WHERE c.account_number = 'ACC1006'
AND NOT EXISTS (SELECT 1 FROM users WHERE username = 'lisa_brown');

INSERT INTO users (username, password_hash, role, customer_id)
SELECT 'david_davis', '$2a$10$7EqJtq98hPqEX7fNZaFWoOhi5IVx1sxi4iFf9Pp3WQ8b7a7F8B/9.', 'CONSUMER', c.id
FROM customers c WHERE c.account_number = 'ACC1007'
AND NOT EXISTS (SELECT 1 FROM users WHERE username = 'david_davis');

-- Verify the additions
SELECT 'Customers added:' as Status;
SELECT account_number, name, email, phone, address, active FROM customers ORDER BY account_number;

SELECT 'Users added:' as Status;
SELECT username, role, customer_id FROM users WHERE role = 'CONSUMER' ORDER BY username;
