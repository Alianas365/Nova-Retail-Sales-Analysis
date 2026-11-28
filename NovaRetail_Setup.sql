/*
    Project: Nova Retail Sales Performance Analysis
    Script : Database setup (run this first)

    Creates NovaRetailDB, loads the 20 sample rows into dbo.NovaRetail,
    and creates the working copy dbo.NovaRetail_copy.
    Existing tables are left untouched.
*/

IF DB_ID(N'NovaRetailDB') IS NULL
    CREATE DATABASE NovaRetailDB;
GO

USE NovaRetailDB;
GO

IF OBJECT_ID(N'dbo.NovaRetail', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.NovaRetail
    (
        OrderID    INT          NOT NULL,
        OrderDate  DATE         NOT NULL,
        Region     NVARCHAR(50) NOT NULL,
        Category   NVARCHAR(50) NOT NULL,
        Product    NVARCHAR(50) NOT NULL,
        Quantity   INT          NOT NULL,
        UnitPrice  INT          NOT NULL,
        UnitCost   INT          NOT NULL,
        Revenue    INT          NOT NULL,
        Total_Cost INT          NOT NULL,
        Profit     INT          NOT NULL
    );

    INSERT INTO dbo.NovaRetail
        (OrderID, OrderDate, Region, Category, Product, Quantity, UnitPrice, UnitCost, Revenue, Total_Cost, Profit)
    VALUES
    (1001, '2026-01-03', N'Cairo', N'Electronics', N'Laptop', 2, 25000, 21000, 50000, 42000, 8000),
    (1002, '2026-01-05', N'Mansoura', N'Furniture', N'Desk', 3, 4500, 3200, 13500, 9600, 3900),
    (1003, '2026-01-08', N'Alexandria', N'Electronics', N'Mouse', 10, 350, 180, 3500, 1800, 1700),
    (1004, '2026-01-12', N'Cairo', N'Office Supplies', N'Notebook', 20, 80, 35, 1600, 700, 900),
    (1005, '2026-01-15', N'Mansoura', N'Electronics', N'Monitor', 4, 6500, 5100, 26000, 20400, 5600),
    (1006, '2026-01-19', N'Alexandria', N'Furniture', N'Chair', 5, 2200, 1500, 11000, 7500, 3500),
    (1007, '2026-01-22', N'Cairo', N'Electronics', N'Keyboard', 8, 600, 320, 4800, 2560, 2240),
    (1008, '2026-01-27', N'Mansoura', N'Office Supplies', N'Pen', 50, 15, 6, 750, 300, 450),
    (1009, '2026-02-02', N'Alexandria', N'Electronics', N'Laptop', 1, 25000, 21000, 25000, 21000, 4000),
    (1010, '2026-02-06', N'Cairo', N'Furniture', N'Desk', 4, 4500, 3200, 18000, 12800, 5200),
    (1011, '2026-02-09', N'Mansoura', N'Electronics', N'Mouse', 15, 350, 180, 5250, 2700, 2550),
    (1012, '2026-02-13', N'Alexandria', N'Office Supplies', N'Notebook', 30, 80, 35, 2400, 1050, 1350),
    (1013, '2026-02-17', N'Cairo', N'Electronics', N'Monitor', 3, 6500, 5100, 19500, 15300, 4200),
    (1014, '2026-02-20', N'Mansoura', N'Furniture', N'Chair', 7, 2200, 1500, 15400, 10500, 4900),
    (1015, '2026-02-24', N'Alexandria', N'Electronics', N'Keyboard', 12, 600, 320, 7200, 3840, 3360),
    (1016, '2026-02-28', N'Cairo', N'Office Supplies', N'Pen', 40, 15, 6, 600, 240, 360),
    (1017, '2026-03-04', N'Mansoura', N'Electronics', N'Laptop', 2, 25000, 21000, 50000, 42000, 8000),
    (1018, '2026-03-10', N'Cairo', N'Furniture', N'Chair', 6, 2200, 1500, 13200, 9000, 4200),
    (1019, '2026-03-18', N'Alexandria', N'Electronics', N'Monitor', 5, 6500, 5100, 32500, 25500, 7000),
    (1020, '2026-03-25', N'Mansoura', N'Office Supplies', N'Notebook', 25, 80, 35, 2000, 875, 1125);
END;
GO

IF OBJECT_ID(N'dbo.NovaRetail_copy', N'U') IS NULL
    SELECT * INTO dbo.NovaRetail_copy FROM dbo.NovaRetail;
GO
