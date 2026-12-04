USE [Bible]
GO

/****** Object:  View [dbo].[Exact_View]    Script Date: 11/26/2026 6:04:42 AM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO





ALTER     VIEW [dbo].[Exact_View]
AS
/*
	-- 2023-06-12 Created Exact_View
	-- 2026-11-25 Percentage
	ALTER DATABASE Bible SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
	ALTER DATABASE Bible SET READ_WRITE WITH NO_WAIT;
	ALTER DATABASE Bible SET MULTI_USER;
	ALTER DATABASE Bible SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
	ALTER DATABASE Bible SET READ_WRITE WITH NO_WAIT;
	ALTER DATABASE Bible SET MULTI_USER;

*/
	SELECT Exact.*, 
	([dbo].[udf_AlphabetSequenceIndex]([BibleWord])) AS AlphabetSequenceIndex,
	ISNULL(LastOccurrenceVerseIDSequence, FirstOccurrenceVerseIDSequence) - FirstOccurrenceVerseIDSequence AS VerseIDSequenceDifference,
	ExactID * 100 / (SELECT MAX(ExactID) From Exact) AS ExactIDPercentage,
	Scripture_View_FirstOccurrence.VerseIDSequencePercent AS FirstOccurrenceVerseIDSequencePercent,
	Scripture_View_LastOccurrence.VerseIDSequencePercent AS LastOccurrenceVerseIDSequencePercent
FROM
	Exact
JOIN	Scripture_View AS Scripture_View_FirstOccurrence ON Exact.FirstOccurrenceScriptureReference = Scripture_View_FirstOccurrence.ScriptureReference
FULL OUTER JOIN	Scripture_View AS Scripture_View_LastOccurrence ON Exact.LastOccurrenceScriptureReference = Scripture_View_LastOccurrence.ScriptureReference
GO

/*
SELECT TOP 10 * FROM Exact_View ORDER BY ExactID
GO
*/
