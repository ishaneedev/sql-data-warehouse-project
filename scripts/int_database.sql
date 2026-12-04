/*
================================================
Create Database and Schemas
================================================
Script Purpose:
This script checks whether a database called DataWarehouse already exists. 
If the databse exists, it removes aka drops the existing database & recreates. 
So that it can be created again from scratch.
Additionally, the script setsups three schemas within tha databsde: 'bronze', 'silver', and 'gold'.

WARNING:
Running this script will drop the entire 'DataWarehouse' databse if it exists.
All data in the database will be permanently deleted. Proceed with caustion and
ensure you have proper backups before running this script.
*/

--create Database 'DataWarehouse'
USE master;
GO

--Drop & recreate the 'Datawarehouse' database
IF EXISTS(SELECT 1 FROM sys.databases WHERE name='DataWarehouse')
BEGIN
  ALTER DATABASE DateWarehouse SET SINGLE_USER WITH ROLEBACK IMMEDIATE;
  DROP DATABASE DataWarehouse;
END;
GO
  
--select the line 5 & run to create the database
CREATE DATABASE DataWarehouse;

USE DataWarehouse;

CREATE SCHEMA bronze;
GO
  
CREATE SCHEMA silver;
GO
  
CREATE SCHEMA gold;
GO
