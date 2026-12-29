
/*
=============================================================
Create Database and Schemas (PostgreSQL)
=============================================================
Script Purpose:
    This script creates a new database named 'datawarehouse'.
    If the database already exists, it is dropped and recreated.
    It then sets up three schemas within the database:
    'bronze', 'silver', and 'gold'.

How to Run (pgAdmin Query Tool):
    Do NOT run the whole file at once. Highlight and execute
    each statement as described below.
    1. Connected to 'postgres': run DROP DATABASE on its own.
    2. Connected to 'postgres': run CREATE DATABASE on its own.
    3. Open a new Query Tool on 'datawarehouse' and run the
       three CREATE SCHEMA statements.

WARNING:
    Step 1 will drop the entire 'datawarehouse' database if it
    exists, and disconnect anyone using it.
    All data in the database will be permanently deleted.
    Proceed with caution and ensure you have proper backups.
=============================================================
*/

-- Step 1: connected to 'postgres' (FORCE needs PostgreSQL 13+)
DROP DATABASE IF EXISTS datawarehouse WITH (FORCE);

-- Step 2: connected to 'postgres'
CREATE DATABASE datawarehouse;

-- Step 3: connected to 'datawarehouse'
CREATE SCHEMA bronze;
CREATE SCHEMA silver;
CREATE SCHEMA gold;