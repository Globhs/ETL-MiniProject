USE ETL_Miniproject;
GO

-- Load locations
CREATE OR ALTER PROCEDURE dw.usp_Load_Dim_Location
AS
BEGIN

SET NOCOUNT ON;
SET XACT_ABORT ON;

	IF @@TRANCOUNT <> 0
		THROW 50021, 'Call this procedure without an existing transaction.', 1;

	IF DB_NAME() <> N'ETL_Miniproject'
		THROW 51000, 'Use the ETL_Miniproject database', 1;

BEGIN TRY
	BEGIN TRANSACTION;

	DECLARE @cities TABLE (city varchar(50), country varchar(50));

	INSERT INTO @cities(city, country)
	VALUES('Zurich', 'Switzerland'), ('Paris', 'France'), ('Helsinki', 'Finland')

	-- update changed items

	UPDATE dl 
	SET dl.city = c.city,
	dl.country = c.country
	FROM dw.Dim_Location as dl
	INNER JOIN @cities AS c
	ON c.city = dl.city
	WHERE dl.country <> c.country;

	INSERT INTO dw.Dim_Location (city, country)
	SELECT c.city, c.country 
	FROM @cities AS c
	WHERE NOT EXISTS (SELECT 1 FROM dw.Dim_Location AS dl WHERE dl.city = c.city)

	COMMIT TRANSACTION;

	END TRY

	BEGIN CATCH

	IF XACT_STATE() <> 0
		ROLLBACK TRANSACTION;
	THROW;

	END CATCH
	END;
	GO



-- Load dates
CREATE OR ALTER PROCEDURE dw.usp_Load_Dim_Date
AS
BEGIN

SET NOCOUNT ON;
SET XACT_ABORT ON;

	IF @@TRANCOUNT <> 0
		THROW 50021, 'Call this procedure without an existing transaction.', 1;

	IF DB_NAME() <> N'ETL_Miniproject'
		THROW 51000, 'Use the ETL_Miniproject database', 1;

BEGIN TRY
	BEGIN TRANSACTION;

	-- update changed items

	INSERT INTO dw.Dim_Date (full_date, hours, day, week, month, year)
	SELECT f.datetime, DATEPART(hour, f.datetime), DATEPART(day, f.datetime), DATEPART(week, f.datetime), DATEPART(month, f.datetime), DATEPART(year, f.datetime) 
	FROM db.fact AS f
	WHERE NOT EXISTS (SELECT 1 FROM dw.Dim_Date AS dd WHERE dd.full_date = f.datetime)

	COMMIT TRANSACTION;

	END TRY

	BEGIN CATCH

	IF XACT_STATE() <> 0
		ROLLBACK TRANSACTION;
	THROW;

	END CATCH
	END;
	GO

	EXEC dw.usp_Load_Dim_Location
	EXEC dw.usp_Load_Dim_Date

