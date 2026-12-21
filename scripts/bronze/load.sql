
BULK INSERT bronze.crm_cust_info
FROM 'E:\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
WITH (
    FIRSTROW = 2,              -- Skip header row
    FIELDTERMINATOR = ',',     -- Column delimiter
    ROWTERMINATOR = '\n',      -- Row delimiter 
    TABLOCK,                   -- Improves bulk load speed
    ERRORFILE = 'E:\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\error.txt'
);
GO

