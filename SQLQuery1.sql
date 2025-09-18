-- (Nếu login CHƯA tồn tại ở server)
IF NOT EXISTS (SELECT * FROM sys.server_principals WHERE name = 'Khang')
    CREATE LOGIN [Khang] WITH PASSWORD = '123456';
GO

-- Ánh xạ login vào DB SQLGateway → thành user
USE [data];
GO
IF NOT EXISTS (SELECT * FROM sys.database_principals WHERE name = 'Khang')
    CREATE USER [Khang] FOR LOGIN [Khang];
GO

-- Cấp quyền (đọc/ghi cơ bản)
EXEC sp_addrolemember N'db_datareader', N'Khang';
EXEC sp_addrolemember N'db_datawriter', N'Khang';
GO
