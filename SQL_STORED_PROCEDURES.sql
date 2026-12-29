create procedure sp_insertStudents
(
@deptid int,
@deptcode varchar(10),
@deptname varchar(60),
@block char(1),
@establishedyear smallint
)
AS
BEGIN

INSERT INTO DEPARTMENTS VALUES(@deptid,@deptcode,@deptname,@block,@establishedyear)

SELECT * FROM Departments

END

USE [LMS]
GO

DECLARE	@return_value int

EXEC	[dbo].[sp_insertStudents]
		@deptid = 11,
		@deptcode = N'METR',
		@deptname = N'MECHETRONICS ENGINEERING',
		@block = N'Z',
		@establishedyear = 2022

GO

