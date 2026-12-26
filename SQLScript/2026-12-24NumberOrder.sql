USE [WordEngineering]
GO

/****** Object:  Table [dbo].[NumberOrder]    Script Date: 12/22/2026 4:19:50 AM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[NumberOrder](
	[NumberOrderID] [int] IDENTITY(1,1) NOT NULL,
	[Dated] [datetime] NOT NULL,
	[ScriptureReference] [varchar](30) NOT NULL,
	[Referrer] [varchar](255) NULL,
	[SacredText] [varchar](255) NULL,
	[Location] [varchar](255) NULL,
	[Actor] [varchar](255) NULL,
	[Commentary] [varchar](max) NULL,
	[CaseBasedReasoning] [varchar](max) NULL,
CONSTRAINT [PK_NumberOrder] PRIMARY KEY CLUSTERED 
(
	[NumberOrderID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

ALTER TABLE [dbo].[NumberOrder] ADD  CONSTRAINT [DF_NumberOrder_Dated]  DEFAULT (getdate()) FOR [Dated]
GO

/*
INSERT INTO NumberOrder (ScriptureReference, Referrer, SacredText) VALUES('Matthew 3:5', NULL, NULL)
INSERT INTO NumberOrder (ScriptureReference, Referrer, SacredText) VALUES('Matthew 3:10', 'Matthew 3:10-12', NULL)
INSERT INTO NumberOrder (ScriptureReference, Referrer, SacredText) VALUES('Matthew 4:11', 'Luke 4:13', 'For a season')
INSERT INTO NumberOrder (ScriptureReference, Referrer, SacredText) VALUES('Matthew 3:2', 'Matthew 4:17', 'Repent')
INSERT INTO NumberOrder (ScriptureReference, Referrer, SacredText) VALUES('Matthew 4:18', 'Matthew 4:18-22', NULL)
INSERT INTO NumberOrder (ScriptureReference, Referrer, SacredText) VALUES('Matthew 4:25', 'Deuteronomy 3:25, Joshua 3:17, Matthew 4:15, John 10:40', 'Beyond Jordan')
GO
*/

DECLARE @HTML NVARCHAR(MAX);

SET @HTML = 
    N'<table border="1" cellpadding="5" cellspacing="0" style="border-collapse: collapse;">' +
    N'<caption>Model ... explain <a href="http://soundcloud.com/6640/66-40-c4543_chuck-missler-romans-10_1-15-43">http://soundcloud.com/6640/66-40-c4543_chuck-missler-romans-10_1-15-43</a> </caption>' +
    N'<thead><tr>' +
    N'<th>NumberOrderID</th>' +
    N'<th>Dated</th>' +
    N'<th>ScriptureReference</th>' +
    N'<th>Referrer</th>' +
    N'<th>SacredText</th>' +
/*
    N'<th>Location</th>' +
    N'<th>Actor</th>' +
    N'<th>Commentary</th>' +
    N'<th>CaseBasedReasoning</th>' +
*/
    N'</tr></thead>' +
    N'<tbody>' +
    ISNULL(
        CAST((
            SELECT 
                NumberOrderID AS 'td', '',
                Dated   AS 'td', '',
                ISNULL(ScriptureReference, '') AS 'td', '',
                ISNULL(Referrer, '') AS 'td', '',
                ISNULL(SacredText, '') AS 'td', ''
/*
                Location AS 'td', '',
                Actor AS 'td', '',
                Commentary AS 'td', '',
                CaseBasedReasoning AS 'td'
*/
            FROM WordEngineering.dbo.NumberOrder
            ORDER BY NumberOrderID
            FOR XML PATH('tr'), TYPE
        ) AS NVARCHAR(MAX)), 
    N'') +
    N'</tbody></table>';

SELECT @HTML AS HtmlTable;
