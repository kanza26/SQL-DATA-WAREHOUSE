
-- Create the warehouse database only when it does not already exist.
USE master;
GO

IF DB_ID(N'DataWarehouse') IS NULL
BEGIN
	CREATE DATABASE DataWarehouse;
	PRINT N'DataWarehouse database created.';
END
ELSE
BEGIN
	PRINT N'DataWarehouse database already exists.';
END;
GO

-- Switch to the warehouse before creating its data-layer schemas.
USE DataWarehouse;
GO

-- Create each schema only if it is missing, so this script can be rerun.
IF SCHEMA_ID(N'bronze') IS NULL
	EXEC(N'CREATE SCHEMA bronze AUTHORIZATION dbo;');
GO

IF SCHEMA_ID(N'silver') IS NULL
	EXEC(N'CREATE SCHEMA silver AUTHORIZATION dbo;');
GO

IF SCHEMA_ID(N'gold') IS NULL
	EXEC(N'CREATE SCHEMA gold AUTHORIZATION dbo;');
GO

