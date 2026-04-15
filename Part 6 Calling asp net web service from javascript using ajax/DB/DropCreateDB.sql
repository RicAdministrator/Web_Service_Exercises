USE master;
GO

-- 1. Drop db if exist
IF EXISTS (SELECT name FROM sys.databases WHERE name = N'Part6WebService')
BEGIN
    ALTER DATABASE Part6WebService SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE Part6WebService;
END
GO

-- 2. Create the database with specific MDF and LDF paths
CREATE DATABASE Part6WebService
ON PRIMARY (
    NAME = N'Part6WebService_Data',
    FILENAME = N'E:\Git\Web_Service_Exercises\Part 6 Calling asp net web service from javascript using ajax\DB\DB Files\Part6WebService.mdf', -- Specify your .mdf path here
    SIZE = 10MB,
    MAXSIZE = UNLIMITED,
    FILEGROWTH = 5MB
)
LOG ON (
    NAME = N'Part6WebService_Log',
    FILENAME = N'E:\Git\Web_Service_Exercises\Part 6 Calling asp net web service from javascript using ajax\DB\DB Files\Part6WebService_log.ldf', -- Specify your .ldf path here
    SIZE = 5MB,
    MAXSIZE = 2GB,
    FILEGROWTH = 5MB
);
GO