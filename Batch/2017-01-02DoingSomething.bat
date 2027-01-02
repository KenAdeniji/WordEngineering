@echo off
REM 2023-09-09T01:05:00 IISLog c:\inetpub u_ex170102.log u_ex230608.log u_ex170909.log
REM 2023-11-05T19:30:00 http://www.ubackup.com/articles/xcopy-unable-to-create-directory-6007-rc.html
REM		How to Open the Command Prompt as Administrator in Windows 10 By Walter Glenn and Nick Lewis Updated Apr 11, 2023 
REM	2025-05-09T13:32:00	http://superuser.com/questions/466682/why-use-start-over-call-when-using-batch-files
REM	2025-05-17 Remove SQLServerDataFiles, SQLDataDefinitionLanguage, SQLDataManipulationLanguage, SQLExport
REM	2025-09-07 g: drive.google.com 2025-06-21...
:BeginAgain
echo 1=BCP, 2=IISLog, 3=mssql-scripter, 4=Node.js, 5=Rust, 6=SQLServerBackup, 7=SQLServerDataDefinitionLanguageDDL, 8=SQLServerDataFiles, 9=SQLServerDataManipulationLanguageDML, 10=SQLServerExport, 11=WebAssembly, 12=WinScp, 13=WordEngineering, 14=WordOfGod, 15=WorkDone
set /p id=Enter Choice: 

IF %id% == 1 GOTO BCP
IF %id% == 2 GOTO IISLog

IF %id% == 3 GOTO mssqlscripter
IF %id% == 4 GOTO Node.js
IF %id% == 5 GOTO Rust
IF %id% == 6 GOTO SQLServerBackup
IF %id% == 7 GOTO SQLServerDataDefinitionLanguageDDL
IF %id% == 8 GOTO SQLServerDataFiles
IF %id% == 9 GOTO SQLServerDataManipulationLanguageDML
IF %id% == 10 GOTO SQLServerExport
IF %id% == 11 GOTO WebAssembly
IF %id% == 12 GOTO WinScp
IF %id% == 13 GOTO WordEngineering
IF %id% == 14 GOTO WordOfGod
IF %id% == 15 GOTO WorkDone
GOTO Exit

:BCP
start xcopy d:\BCP e:\BCP /d /e /s /y
start xcopy d:\BCP \\Ife\d$\BCP /d /e /s /y
start xcopy d:\BCP \\Noor\e$\BCP /d /e /s /y
REM start xcopy d:\BCP \\Harvest\e$\BCP /d /e /s /y
start xcopy d:\BCP e:\Users\KAdeniji\OneDrive\BCP /d /e /s /y
GOTO Exit

:IISLog
start xcopy c:\inetpub e:\inetpub /d /e /s /y
start xcopy c:\inetpub \\Ife\d$\inetpub /d /e /s /y
start xcopy c:\inetpub \\Noor\e$\inetpub /d /e /s /y
start xcopy c:\inetpub \\Harvest\e$\inetpub /d /e /s /y
start xcopy c:\inetpub C:\Users\KAdeniji\OneDrive\inetpub /d /e /s /y
GOTO Exit

:mssqlscripter
REM mssql-scripter -S localhost -d WordEngineering -U sa ––schema-and-data -f d:\SQLServerDataManipulationLanguageDML\WordEngineering\2024-08-21WordEngineering_SchemaData.sql
REM mssql-scripter --connection-string "Server=(local);Database=WordEngineering;Trusted_Connection=Yes;" --schema-and-data -f d:\SQLServerDataManipulationLanguageDML\WordEngineering\2024-08-21WordEngineering_SchemaData.sql
GOTO Exit

:Node.js
start xcopy d:\Node.js e:\Node.js /d /e /s /y
start xcopy d:\Node.js \\Ife\d$\Node.js /d /e /s /y
start xcopy d:\Node.js \\Noor\e$\Node.js /d /e /s /y
REM start xcopy d:\Node.js C:\Users\KAdeniji\OneDrive\Node.js /d /e /s /y
GOTO Exit

:Rust
start xcopy d:\Rust e:\Rust /d /e /s /y
start xcopy d:\Rust \\Ife\d$\Rust /d /e /s /y
start xcopy d:\Rust \\Noor\e$\Rust /d /e /s /y
start xcopy d:\Rust \\Harvest\e$\Rust /d /e /s /y
start xcopy d:\Rust C:\Users\KAdeniji\OneDrive\Rust /d /e /s /y
GOTO Exit

:ScriptDB
scriptdb.exe --database=WordEngineering --outputfilename=C:\Users\KAdeniji\OneDrive\ScriptDB\WordEngineering.sql

:SQLServerBackup
start xcopy d:\SQLServerBackup c:\SQLServerBackup /d /e /s /y
start xcopy d:\SQLServerBackup e:\SQLServerBackup /d /e /s /y
start xcopy d:\SQLServerBackup \\Ife\d$\SQLServerBackup /d /e /s /y
start xcopy d:\SQLServerBackup \\Noor\e$\SQLServerBackup /d /e /s /y
start xcopy d:\SQLServerBackup \\Harvest\e$\SQLServerBackup /d /e /s /y
start xcopy d:\SQLServerBackup C:\Users\KAdeniji\OneDrive\SQLServerBackup /d /e /s /y
GOTO Exit

:SQLServerDataDefinitionLanguageDDL
start xcopy d:\SQLServerDataDefinitionLanguageDDL e:\SQLServerDataDefinitionLanguageDDL /d /e /s /y
start xcopy d:\SQLServerDataDefinitionLanguageDDL \\Ife\d$\SQLServerDataDefinitionLanguageDDL /d /e /s /y
start xcopy d:\SQLServerDataDefinitionLanguageDDL \\Noor\e$\SQLServerDataDefinitionLanguageDDL /d /e /s /y
start xcopy d:\SQLServerDataDefinitionLanguageDDL \\Harvest\e$\SQLServerDataDefinitionLanguageDDL /d /e /s /y
start xcopy d:\SQLServerDataDefinitionLanguageDDL C:\Users\KAdeniji\OneDrive\SQLServerDataDefinitionLanguageDDL /d /e /s /y
GOTO Exit

:SQLServerDataFiles
setlocal
set "_service=MSSQLSERVER"
rem net pause  %_service% /y
net stop  %_service% /y
start xcopy d:\SQLServerDataFiles e:\sqlserverdatafiles /d /e /s /y
REM start xcopy d:\SQLServerDataFiles D:\sqlserverdatafiles /d /e /s /y
start xcopy d:\SQLServerDataFiles F:\sqlserverdatafiles /d /e /s /y
start xcopy d:\SQLServerDataFiles \\noor\e$\sqlserverdatafiles /d /e /s /y
start xcopy d:\SQLServerDataFiles C:\Users\KAdeniji\OneDrive\sqlserverdatafiles /d /e /s /y
rem  net continue %_service% 
net start  %_service% /y
endlocal
GOTO Exit

:SQLServerDataManipulationLanguageDML
start xcopy d:\SQLServerDataManipulationLanguageDML c:\SQLServerDataManipulationLanguageDML /d /e /s /y
start xcopy d:\SQLServerDataManipulationLanguageDML e:\SQLServerDataManipulationLanguageDML /d /e /s /y
start xcopy d:\SQLServerDataManipulationLanguageDML \\Ife\d$\SQLServerDataManipulationLanguageDML /d /e /s /y
start xcopy d:\SQLServerDataManipulationLanguageDML \\Noor\e$\SQLServerDataManipulationLanguageDML /d /e /s /y
start xcopy d:\SQLServerDataManipulationLanguageDML \\Harvest\e$\SQLServerDataManipulationLanguageDML /d /e /s /y
start xcopy d:\SQLServerDataManipulationLanguageDML C:\Users\KAdeniji\OneDrive\SQLServerDataManipulationLanguageDML /d /e /s /y
GOTO Exit

:SQLServerExport
start xcopy d:\SQLServerExport e:\SQLServerExport /d /e /s /y
start xcopy d:\SQLServerExport \\Ife\d$\SQLServerExport /d /e /s /y
start xcopy d:\SQLServerExport \\Noor\e$\SQLServerExport /d /e /s /y
start xcopy d:\SQLServerExport C:\Users\KAdeniji\OneDrive\SQLServerExport /d /e /s /y
GOTO Exit

:WebAssembly
start xcopy d:\WebAssembly e:\WebAssembly /d /e /s /y
start xcopy d:\WebAssembly \\Ife\d$\WebAssembly /d /e /s /y
start xcopy d:\WebAssembly \\Noor\e$\WebAssembly /d /e /s /y
start xcopy d:\WebAssembly \\Harvest\e$\WebAssembly /d /e /s /y
start xcopy d:\WebAssembly C:\Users\KAdeniji\OneDrive\WebAssembly /d /e /s /y
GOTO Exit

:WinScp
WinScp.com -script=2021-06-15T2015WinScp.txt -log=2021-06-15T2015WinScp.log
GOTO Exit

:WordEngineering
start xcopy d:\WordEngineering c:\WordEngineering /d /e /s /y
start xcopy d:\WordEngineering e:\WordEngineering /d /e /s /y
start xcopy d:\WordEngineering \\Ife\d$\WordEngineering /d /e /s /y
start xcopy d:\WordEngineering \\Noor\e$\WordEngineering /d /e /s /y
start xcopy d:\WordEngineering \\Harvest\e$\WordEngineering /d /e /s /y
start xcopy d:\WordEngineering C:\Users\KAdeniji\OneDrive\WordEngineering /d /e /s /y
GOTO Exit

:WordOfGod
start xcopy d:\WordOfGod e:\WordOfGod /d /e /s /y
start xcopy d:\WordOfGod \\Ife\d$\WordOfGod /d /e /s /y
start xcopy d:\WordOfGod \\Noor\e$\WordOfGod /d /e /s /y
start xcopy d:\WordOfGod \\Harvest\e$\WordOfGod /d /e /s /y
start xcopy d:\WordOfGod C:\Users\KAdeniji\OneDrive\WordOfGod /d /e /s /y
GOTO Exit

:WorkDone
start xcopy d:\2024-02-02T2020WorkDone e:\2024-02-02T2020WorkDone /d /e /s /y
start xcopy d:\2024-02-02T2020WorkDone C:\Users\KAdeniji\OneDrive\2024-02-02T2020WorkDone /d /e /s /y
GOTO Exit

:Backup
BACKUP DATABASE Account TO DISK = 'd:\SQLServerBackup\Account\Account_2018-04-30.bak' WITH INIT
BACKUP DATABASE ASPNetDB TO DISK = 'd:\SQLServerBackup\ASPNetDB\ASPNetDB_2017-11-03.bak' WITH INI
BACKUP DATABASE Bible TO DISK = 'd:\SQLServerBackup\Bible\Bible_2020-03-23.bak' WITH INIT
BACKUP DATABASE BibleDictionary TO DISK = 'd:\SQLServerBackup\BibleDictionary\BibleDictionary_2017-03-02T1518.bak' WITH INIT
BACKUP DATABASE CodingSample TO DISK = 'd:\SQLServerBackup\CodingSample\CodingSample_2019-06-23.bak' WITH INIT
BACKUP DATABASE ElectronicCopy TO DISK = 'd:\SQLServerBackup\ElectronicCopy\ElectronicCopy_2017-11-02T2114.bak' WITH INIT
BACKUP DATABASE HomeAbroad TO DISK = 'd:\SQLServerBackup\HomeAbroad\HomeAbroa2018-06-25.bak' WITH INIT
BACKUP DATABASE IHaveDecidedToWorkOnAGradualImprovingSystem TO DISK = 'd:\SQLServerBackup\IHaveDecidedToWorkOnAGradualImprovingSystem\IHaveDecidedToWorkOnAGradualImprovingSystem_2019-04-12.bak' WITH INIT
BACKUP DATABASE IShallBeTheirInheritance TO DISK = 'd:\SQLServerBackup\IShallBeTheirInheritance\IShallBeTheirInheritance_2019-08-17.bak' WITH INIT
BACKUP DATABASE Nortdwind TO DISK = 'd:\SQLServerBackup\Nortdwind\Northwin2018-01-01.bak' WITH INIT
BACKUP DATABASE RatingRank TO DISK = 'd:\SQLServerBackup\RatingRank\RatingRank_2018-01-01.bak' WITH INIT
BACKUP DATABASE SQLSharp TO DISK = 'd:\SQLServerBackup\SQLSharp\SQLSharp_2020-05-08.bak' WITH INIT
BACKUP DATABASE URI TO DISK = 'd:\SQLServerBackup\URI\URI_2019-04-12.bak' WITH INIT
BACKUP DATABASE WordEngineering TO DISK = 'd:\SQLServerBackup\WordEngineering\WordEngineering_2020-02-18.bak' WITH INIT

BACKUP DATABASE Master TO DISK = 'd:\SQLServerBackup\Master\Master_2017-01-02.bak' WITH INIT
BACKUP DATABASE Model TO DISK = 'd:\SQLServerBackup\Model\Model_2017-01-02.bak' WITH INIT
BACKUP DATABASE Msdb TO DISK = 'd:\SQLServerBackup\Msdb\Msdb_2017-01-02.bak' WITH INIT

BACKUP DATABASE AManDevelopedInAll TO DISK = 'd:\SQLServerBackup\AManDevelopedInAll\AManDevelopedInAll_2018-02-25.bak' WItd INIT

:DbccCheckIdent
DBCC CHECKIDENT ('IHaveDecidedToWorkOnAGradualImprovingSystem..Contact', RESEED, 36529);
DBCC CHECKIDENT ('IHaveDecidedToWorkOnAGradualImprovingSystem..EmailAddress', RESEED, 22139);
DBCC CHECKIDENT ('IHaveDecidedToWorkOnAGradualImprovingSystem..PhoneNumber', RESEED, 24539);
DBCC CHECKIDENT ('IHaveDecidedToWorkOnAGradualImprovingSystem..StreetAddress', RESEED, 21982);
DBCC CHECKIDENT ('IHaveDecidedToWorkOnAGradualImprovingSystem..UriAddress', RESEED, 14777);

DBCC CHECKIDENT ('URI..UriBenediction', RESEED, 3284);
DBCC CHECKIDENT ('URI..UriBingNews', RESEED, 151);
DBCC CHECKIDENT ('URI..UriBook', RESEED, 1);
DBCC CHECKIDENT ('URI..UriChrist', RESEED, 24963);
DBCC CHECKIDENT ('URI..UriEconomy', RESEED, 2);
DBCC CHECKIDENT ('URI..URIGoogleNews', RESEED, 19190);
DBCC CHECKIDENT ('URI..UriEntertainment', RESEED, 26844);
DBCC CHECKIDENT ('URI..UriMozillaPocket', RESEED, 74167);
DBCC CHECKIDENT ('URI..UriPolitics', RESEED, 35);
DBCC CHECKIDENT ('URI..UriTechnology', RESEED, 2);
DBCC CHECKIDENT ('URI..UriWordEngineering', RESEED, 73197);

DBCC CHECKIDENT ('WordEngineering..ActToGod', RESEED, 4149);
DBCC CHECKIDENT ('WordEngineering..APass', RESEED, 10541);
DBCC CHECKIDENT ('WordEngineering..CaseBasedReasoning', RESEED, 164949);
DBCC CHECKIDENT ('WordEngineering..ClassAssociates', RESEED, 22952);
DBCC CHECKIDENT ('WordEngineering..Contact', RESEED, 19376);
DBCC CHECKIDENT ('WordEngineering..ContactEmail', RESEED, 4216);
DBCC CHECKIDENT ('WordEngineering..ContactURI', RESEED, 10240);
DBCC CHECKIDENT ('WordEngineering..Dream', RESEED, 5138);
DBCC CHECKIDENT ('WordEngineering..Event', RESEED, 1454);
DBCC CHECKIDENT ('WordEngineering..HisWord', RESEED, 172033);
DBCC CHECKIDENT ('WordEngineering..QuestionAndAnswer', RESEED, 2963);
DBCC CHECKIDENT ('WordEngineering..Remember', RESEED, 190122);
DBCC CHECKIDENT ('WordEngineering..SacredText', RESEED, 833);
DBCC CHECKIDENT ('WordEngineering..Software', RESEED, 4461);
DBCC CHECKIDENT ('WordEngineering..StreetAddress', RESEED, 5476);
DBCC CHECKIDENT ('WordEngineering..Telephone', RESEED, 7758); 
DBCC CHECKIDENT ('WordEngineering..TerminologyOfTheDay', RESEED, 50); 
DBCC CHECKIDENT ('WordEngineering..ThemeOfTheDay', RESEED, 12); 
DBCC CHECKIDENT ('WordEngineering..TheComingAdventOfTime', RESEED, 2584);
DBCC CHECKIDENT ('WordEngineering..ToDo', RESEED, 2804);
DBCC CHECKIDENT ('WordEngineering..WhatAreTheStepsYouGoThroughInAJobInterview', RESEED, 2);
DBCC CHECKIDENT ('WordEngineering..WordOfTheDay', RESEED, 24);
DBCC CHECKIDENT ('WordEngineering..WordsInTheBible', RESEED, 481);

--2023-02-19T23:01:00
SET IDENTITY_INSERT URI..URIWordEngineering ON
INSERT URI.[dbo].[URIWordEngineering] ([SequenceOrderId], [Dated], [Title], [URI], [Keyword], [Commentary]) VALUES (57064, CAST(N'2021-08-15T20:22:53.920' AS DateTime), N'Missing Manuals by Dave McFarland', N'sawmac.com', NULL, NULL)
SET IDENTITY_INSERT URI..URIWordEngineering OFF

:Restore-
RESTORE DATABASE [AManDevelopedInAll] FROM  DISK = N'd:\SQLServerBackup\AManDevelopedInAll\AManDevelopedInAll_2018-02-25.bak'

:WindowsToCentOS
pscp -pw LinuxPassword d:\SQLServerBackup\IHaveDecidedToWorkOnAGradualImprovingSystem\IHaveDecidedToWorkOnAGradualImprovingSystem_2020-02-13.bak kadeniji@10.0.4.101:/home/kadeniji/SQLServerBackup/IHaveDecidedToWorkOnAGradualImprovingSystem/IHaveDecidedToWorkOnAGradualImprovingSystem_2020-02-13.bak
pscp -pw LinuxPassword d:\SQLServerBackup\URI\URI_2020-02-17.bak kadeniji@10.0.4.101:/home/kadeniji/SQLServerBackup/URI/URI_2020-02-17.bak
pscp -pw LinuxPassword d:\SQLServerBackup\WordEngineering\WordEngineering_2020-02-18.bak kadeniji@10.0.4.101:/home/kadeniji/SQLServerBackup/WordEngineering/WordEngineering_2020-02-18.bak

:SQLScript

:URI
http://localhost/InformationInTransit/contactmaintenance.aspx
http://localhost/Informationintransit/urimaintenancewebform.aspx
http://localhost/WordEngineering/WordUnion/GetAPage.html
http://localhost/WordEngineering/Dated/DateDifference.aspx
http://localhost/WordEngineering/Dated/DateAdd.aspx
http://localhost/WordEngineering/Dated/DateRatio.html
http://localhost/WordEngineering/WordUnion/ScriptureReference.html
http://localhost/WordEngineering/WordUnion/BibleWord.html
http://localhost/WordEngineering/WordUnion/BiblePercentage.html
http://localhost/Gradual/Contacts/ContactsList.aspx
http://localhost/WordEngineering/Resume/KenAdenijiResume.html

:ErrorMessage
http://KenAdeniji.WordPress.com/2015/11/20/ken-adenijis-resume
http://KenAdeniji.WordPress.com/2015/12/06/2015-10-23doctoraldissertation
http://KenAdeniji.WordPress.com/2019/10/14/2019-10-05artifactdescription
http://KenAdeniji.WordPress.com

2026-12-22T16:14:00
http://abcnews.com/Sports/wireStory/annabel-bowlen-wife-late-broncos-owner-pat-bowlen-139130639?utm_source=firefox-newtab-en-us
Entity Framework
Entity first
2026-12-22T16:17:00 Sheila Melow and Jennifer Melow 
Charaoke. 33185 Lake Champlain Street (along with neighboring Lake Champlain Court) is a residential street in North Fremont, CA 94555, near Ardenwood—about an 11-minute drive (or ~49-minute walk) from the Ardenwood area.
At the intersection of Fremont Boulevard and Enea Court, eastward.

2026-12-22T19:10:00
http://www.rollingstone.com/tv-movies/tv-movie-news/clint-eastwood-dead-obituary-1234810421/

2026-12-25 developer.mozilla.org/en-US/blog/mdn-front-end-deep-dive

2026-12-26 Alpesh Patel and his wife, Shila Patel, are traveling to India, tomorrow, 2026-12-27.

2026-12-29T02:09:00
http://www.bbc.com/news/articles/ckvgg58j8rxqo?utm_source=firefox-newtab-en-us
Chinese trail runner stripped of 100km title over missing cable
Kelly Ng
You must know ... what you are working with.

http://youmightnotneedjquery.com/#remove
el.remove();

// multiple elements
for (const el of document.querySelectorAll(selector)) {
  el.remove();
}
:Exit
