/*
This Script will check if the database already exists and if exists it is dropped and recreated.
and will biuld 3 schemas (bronze,silver,gold).
*/

--WARNING: if the database exists the data will be PERMANENTLY DELTED

USE MASTER
GO
--Check if ther is a database Drop it and recreate it
IF Exists (select 1 from sys.databases where name ='DataWarehouse')
BEGIN
	Alter Database Datawarehouse SET Single_user with rollback IMMEDIATE;
	DROP DATABASE Datawarehouse;
END
GO

--Create the Database
CREATE DATABASE DataWarehouse
GO

USE DataWarehouse
GO

--Create Schemas
CREATE SCHEMA Bronze
GO
CREATE SCHEMA Silver
GO
CREATE SCHEMA Gold
