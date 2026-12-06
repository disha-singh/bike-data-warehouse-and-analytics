/* 
==========================================================================================================
==========================================================================================================
WARNING:
    Running this script will drop the entire 'DataWarehouse' database if it exists.
    All data in database will be permently deleted. Procced with caution 
    and ensure you have proper backups before running this script.

Script Purpose
    This script creates new database named 'DataWarehouse' after check if it already exists.
    If the database exists, it is dropped and recreated. Additionally, the script sets up three schemas
    within the database: 'bronze', 'silver' and 'gold'.
==========================================================================================================
*/
---- Create "Datawarehouse" database ----
USE master;

---- Create "DataWarehouse" database
CREATE DATABASE DataWarehouse;

USE DataWarehouse;

--- Create Schemas
CREATE SCHEMA bronze;

CREATE SCHEMA silver;

CREATE SCHEMA gold;