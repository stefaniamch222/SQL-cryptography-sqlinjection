# SecureShop Database Security Project

This repository documents the practical implementation of database security and management strategies for the 'SecureShop project'. The work covers encryption, data masking, access control, and vulnerability assessment, completed as part of a professional Cybersecurity Certification.

## Project Description

The project focuses on enhancing database security and data management practices for an online retail company. It covers the implementation of protection strategies, access controls, and vulnerability assessment.

## Learning Objectives

* Implementation of a secure database system.
* Management of user roles and permissions.
* Application of data protection techniques (encryption and masking).
* Identification and mitigation of SQL injection vulnerabilities.

## Project Structure

The work is organized into the following tasks:

1. **Database Design & Implementation**: Schema import and analysis of core tables (customers, orders, products, payment_details).
2. **Data Protection Strategies**:
* Implementation of encryption and decryption (`AES_ENCRYPT` / `AES_DECRYPT` functions).
* Masking of sensitive data (e.g., phone numbers) using `CONCAT` and `SUBSTRING`.


3. **User Management**: Permission management (GRANT/REVOKE) for the "Delivery Executive" role.
4. **SQL Injection**: Vulnerability analysis through queries interacting with unvalidated user input.

## Technical Environment

* The SQL scripts were developed and tested within a Cloud IDE environment.
* All queries and logic are provided in the accompanying SQL source files.

---
