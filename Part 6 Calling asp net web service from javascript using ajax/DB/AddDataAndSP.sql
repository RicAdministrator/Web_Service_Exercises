USE Part6WebService;
GO

-- 1. Create tblStudent
CREATE TABLE tblStudent
(
	Id INT IDENTITY PRIMARY KEY,
	[Name] NVARCHAR(50),
	Gender NVARCHAR(20),
	TotalMarks INT
)
GO

-- 2. Add records to tblStudent
INSERT INTO tblStudent([Name], Gender, TotalMarks)
VALUES 
    ('Mark Hastings', 'Male', 900),
    ('Pam Nicholas', 'Female', 760),
    ('John Stenson', 'Male', 980),
	('Ram Gerald', 'Male', 990),
	('Ron Simpson', 'Male', 440),
	('Able Wicht', 'Male', 320),
	('Steve Thompson', 'Male', 983),
	('James Bynes', 'Male', 720),
	('Mary Ward', 'Female', 870),
	('Nick Niron', 'Male', 680);
GO

-- 3. Create spGetStudentById
CREATE PROCEDURE spGetStudentById
@Id INT
AS
BEGIN

	SELECT
		Id, 
		[Name], 
		Gender, 
		TotalMarks
	FROM 
		tblStudent
	WHERE 
		Id = @Id

END
GO