USE DataWarehouse;
GO

-- Reloads the Bronze tables from the source CSV files.
CREATE OR ALTER PROCEDURE bronze.load_bronze_tables
AS
BEGIN
    BEGIN TRY
        DECLARE @START_TIME DATETIME, @END_TIME DATETIME;
        SET NOCOUNT ON;
        SET @START_TIME = GETDATE();
        PRINT N'Loading Bronze tables from source CSV files...';
        

        -- CRM customer data
        TRUNCATE TABLE bronze.crm_cust_info;
        BULK INSERT bronze.crm_cust_info
        FROM 'E:\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            ROWTERMINATOR = '\n',
            TABLOCK,
            ERRORFILE = 'E:\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\error.txt'
        );

        -- CRM product data
        TRUNCATE TABLE bronze.crm_prd_info;
        BULK INSERT bronze.crm_prd_info
        FROM 'E:\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            ROWTERMINATOR = '\n',
            TABLOCK,
            ERRORFILE = 'E:\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\error.txt'
        );

        -- CRM sales data
        TRUNCATE TABLE bronze.crm_sales_details;
        BULK INSERT bronze.crm_sales_details
        FROM 'E:\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            ROWTERMINATOR = '\n',
            TABLOCK,
            ERRORFILE = 'E:\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\error.txt'
        );

        PRINT N'Bronze tables loaded successfully.';

        PRINT N'Loading ERP tables from source CSV files...';

        -- ERP customer data
        TRUNCATE TABLE bronze.erp_CUST_AZ12;
        BULK INSERT bronze.erp_CUST_AZ12
        FROM 'E:\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\CUST_AZ12.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            ROWTERMINATOR = '\n',
            TABLOCK
        );

        -- ERP location data
        TRUNCATE TABLE bronze.erp_LOC_A101;
        BULK INSERT bronze.erp_LOC_A101
        FROM 'E:\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\LOC_A101.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            ROWTERMINATOR = '\n',
            TABLOCK
        );

        -- ERP product category data
        TRUNCATE TABLE bronze.erp_PX_CAT_G1V2;
        BULK INSERT bronze.erp_PX_CAT_G1V2
        FROM 'E:\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\PX_CAT_G1V2.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            ROWTERMINATOR = '\n',
            TABLOCK
        );

        PRINT N'ERP tables loaded successfully.';
        SET @END_TIME = GETDATE();
        PRINT N'Total time taken to load Bronze tables: ' + CAST(DATEDIFF(SECOND, @START_TIME, @END_TIME) AS NVARCHAR(10)) + N' seconds.';
    END TRY
    BEGIN CATCH
        PRINT N'Error occurred while loading Bronze tables: ' + ERROR_MESSAGE();
    END CATCH;
END;
GO

-- Run with: EXEC bronze.load_bronze_tables;

