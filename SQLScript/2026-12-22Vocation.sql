USE [WordEngineering]
GO

/****** Object:  Table [dbo].[Vocation]    Script Date: 12/22/2026 4:19:50 AM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Vocation](
	[VocationID] [int] IDENTITY(1,1) NOT NULL,
	[Dated] [datetime] NOT NULL,
	[Actor] [varchar](255) NOT NULL,
	[Occupation] [varchar](255) NULL,
	[ScriptureReference] [varchar](max) NULL,
	[Commentary] [varchar](max) NULL,
	[CommencementAge] smallint NULL,
	[RetirementAge] smallint NULL,
CONSTRAINT [PK_Vocation] PRIMARY KEY CLUSTERED 
(
	[VocationID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

ALTER TABLE [dbo].[Vocation] ADD  CONSTRAINT [DF_Vocation_Dated]  DEFAULT (getdate()) FOR [Dated]
GO

