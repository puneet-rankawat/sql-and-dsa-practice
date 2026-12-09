-- SQL Server (T-SQL) practice: stored procedure with error handling, plus a few useful checks

CREATE TABLE dbo.Orders (
    OrderId    INT IDENTITY(1,1) PRIMARY KEY,
    CustomerId INT NOT NULL,
    Amount     DECIMAL(10,2) NOT NULL,
    OrderDate  DATE NOT NULL DEFAULT GETDATE()
);
GO

CREATE PROCEDURE dbo.usp_AddOrder
    @CustomerId INT,
    @Amount     DECIMAL(10,2)
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        BEGIN TRANSACTION;
        IF @Amount <= 0
            THROW 50001, 'Amount must be greater than zero.', 1;
        INSERT INTO dbo.Orders (CustomerId, Amount) VALUES (@CustomerId, @Amount);
        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END
GO

-- Running total per customer using a window function
SELECT OrderId, CustomerId, Amount,
       SUM(Amount) OVER (PARTITION BY CustomerId ORDER BY OrderDate, OrderId) AS RunningTotal
FROM dbo.Orders;

-- Full backup (replace the path with your own)
-- BACKUP DATABASE PracticeDb TO DISK = 'C:\backup\PracticeDb.bak' WITH INIT;

-- Check last backup time per database
SELECT d.name, MAX(b.backup_finish_date) AS last_backup
FROM sys.databases d
LEFT JOIN msdb.dbo.backupset b ON b.database_name = d.name
GROUP BY d.name;
