-- ============================================================================
-- SECURESHOP DATABASE SECURITY & MANAGEMENT PROJECT
-- Implementation script based on Professional Certification requirements
-- ============================================================================

-- ----------------------------------------------------------------------------
-- TASK 2.1: Data Protection - Encryption and Decryption
-- Objective: Secure sensitive data (phone numbers) using AES.
-- ----------------------------------------------------------------------------

-- 2.1.1: Encrypting sensitive data
-- We use AES_ENCRYPT to convert phone numbers into an encrypted format.
-- 'your_key' acts as a secret key to ensure data confidentiality.
UPDATE customers 
SET phone_number = AES_ENCRYPT(phone_number, 'your_key');

-- 2.1.2: Decrypting data
-- Verifying that the data can be correctly retrieved.
-- The same key used during the encryption phase must be provided.
SELECT AES_DECRYPT(phone_number, 'your_key') AS decrypted_phone 
FROM customers;


-- ----------------------------------------------------------------------------
-- TASK 3: Database Security - User Access Control
-- Objective: Implement the "Principle of Least Privilege" for the 'Delivery Executive' role.
-- ----------------------------------------------------------------------------

-- Creating a dedicated user for delivery management.
CREATE USER 'delivery_exec'@'localhost' IDENTIFIED BY 'secure_password';

-- Granting permissions: SELECT (read) and UPDATE (modify) on the orders table.
-- This allows the staff member to view and update delivery statuses.
GRANT SELECT, UPDATE ON secure_shop.orders TO 'delivery_exec'@'localhost';

-- Verifying permissions: Showing current privileges for the user.
-- (Verification task: document the output confirming the GRANT privileges).
SHOW GRANTS FOR 'delivery_exec'@'localhost';

-- Revoking permissions: Removing the UPDATE privilege.
-- Demonstrates the ability to restrict access based on new security policies.
REVOKE UPDATE ON secure_shop.orders FROM 'delivery_exec'@'localhost';


-- ----------------------------------------------------------------------------
-- TASK 4: SQL Injection - Vulnerability Analysis
-- Objective: Demonstrate how unvalidated input can compromise database integrity.
-- ----------------------------------------------------------------------------

-- Vulnerable Query: User input (order_id) is inserted directly into the SQL command.
-- This practice exposes the system to potential attacks.
SELECT * FROM orders WHERE order_id = 'USER_INPUT';

-- SQL Injection Attack Example:
-- By inserting a manipulated input like "123' OR '1'='1", the WHERE clause becomes always true.
-- Result: The system will return all orders in the table, 
-- violating privacy and data isolation.
SELECT * FROM orders WHERE order_id = '123' OR '1'='1';

-- ============================================================================
-- END OF SCRIPT
-- ============================================================================