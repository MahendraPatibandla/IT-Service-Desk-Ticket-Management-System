CREATE DATABASE ITServiceDeskDB;

USE ITServiceDeskDB;

                        /* SQL Analysis */
-- Total tickets
SELECT COUNT(*) AS TotalTickets 
FROM TicketTracker;

--Ticket status distribution
SELECT
	Status,
	COUNT(*) AS TicketCount
FROM TicketTracker
GROUP BY Status
ORDER BY TicketCount DESC;

--Priority distribution
SELECT 
	Priority, 
	COUNT(*) AS TicketCount
FROM TicketTracker
GROUP BY Priority
ORDER BY Priority;

--Category-wise ticket volume
SELECT
	Category,
	COUNT(*) AS TicketCount
FROM TicketTracker
GROUP BY Category
ORDER BY TicketCount DESC;



                        /* SLA breach analysis */


-- Count resolution SLA breaches
SELECT
	[Resolution SLA],
	COUNT(*) AS TicketCount
FROM TicketTracker
GROUP BY [Resolution SLA];

-- Priority-wise resolution SLA breaches
SELECT
	Priority,
	COUNT(*) AS BreachedTickets
FROM TicketTracker
WHERE [Resolution SLA] = 'Breached'
GROUP BY Priority
ORDER BY Priority;

-- Category-wise resolution SLA breaches
SELECT
	Category,
	COUNT(*) AS BreachedTickets
FROM TicketTracker
WHERE [Resolution SLA] = 'Breached'
GROUP BY Category
ORDER BY BreachedTickets DESC;

-- Calculate resolution SLA compliance
SELECT
	COUNT(CASE WHEN [Resolution SLA] = 'Met' THEN 1 END)
		AS MetTickets,
	COUNT(CASE WHEN [Resolution SLA] = 'Breached' THEN 1 END)
		AS BreachedTickets,
	CAST(
		100.0 * COUNT(CASE WHEN [Resolution SLA] = 'Met' THEN 1 END)
		/ NULLIF(COUNT(CASE WHEN [Resolution SLA] IN ('Met', 'Breached') THEN 1 END), 0)
		AS DECIMAL(5,2)
	) AS CompliancePercentage
FROM TicketTracker


                         /* Advanced SQL analysis */


-- Agent-wise ticket workload
SELECT
	[Assigned Agent],
	COUNT(*) AS TotalTickets
FROM TicketTracker
GROUP BY [Assigned Agent]
ORDER BY TotalTickets DESC;

-- Agent-wise resolved tickets
SELECT
	[Assigned Agent],
	COUNT(*) AS ResolvedTickets
FROM TicketTracker 
WHERE Status = 'Resolved'
GROUP BY [Assigned Agent]
ORDER BY ResolvedTickets DESC;

-- Escalated tickets by support group
SELECT 
	[Assigned Group],
	COUNT(*) AS EscalatedTickets
FROM TicketTracker 
WHERE Status = 'Escalated'
GROUP BY [Assigned Group]
ORDER BY EscalatedTickets DESC;

-- Department-wise ticket volume
SELECT
	Department,
	COUNT(*) AS TotalTickets
FROM TicketTracker
GROUP BY Department 
ORDER BY TotalTickets DESC;



                         /* Ticket Aging Analysis */


-- Calculate ticket age in hours
SELECT
	[Ticket ID],
	[Short Description],
	Status,
	[Created At],
	DATEDIFF(HOUR, [Created At], GETDATE()) AS TicketAgeHours
FROM TicketTracker 
WHERE Status <> 'Resolved'
ORDER BY TicketAgeHours DESC;

-- Categorize unresolved ticket aging
SELECT
	CASE 
		WHEN DATEDIFF(HOUR, [Created At], GETDATE()) < 24
			THEN '0-24 Hours'
		WHEN DATEDIFF(HOUR, [Created At], GETDATE()) < 48
			THEN '24-48 Hours'
		WHEN DATEDIFF(HOUR, [Created At], GETDATE()) < 72
			THEN '48-72 Hours'
		ELSE 'Above 72 Hours'
	END AS AgingCategory,
	COUNT(*) AS TicketCount
FROM TicketTracker
WHERE STATUS <> 'Resolved'
GROUP BY 
	CASE 
		WHEN DATEDIFF(HOUR, [Created At], GETDATE()) < 24
			THEN '0-24 Hours'
		WHEN DATEDIFF(HOUR, [Created At], GETDATE()) < 48
			THEN '24-48 Hours'
		WHEN DATEDIFF(HOUR, [Created At], GETDATE()) < 72
			THEN '48-72 Hours'
		ELSE 'Above 72 Hours'
	END;

-- Find the oldest five unresolved tickets
SELECT TOP 5
	[Ticket ID],
	[Short Description],
	Status,
	[Assigned Agent],
	DATEDIFF(HOUR, [Created At], GETDATE()) AS TicketAgeHours
FROM TicketTracker 
WHERE Status <> 'Resolved'
ORDER BY TicketAgeHours DESC;


                       
					   /* SQL Join operations */


CREATE TABLE SupportGroups (
	GroupID INT PRIMARY KEY,
	GroupName VARCHAR(100),
	SupportType VARCHAR(100)
);

INSERT INTO SupportGroups
VALUES
(1, 'Desktop Support', 'Hardware'),
(2, 'Network Support', 'Network'),
(3, 'Messaging Support', 'Email'),
(4, 'Application Support', 'Software'),
(5, 'Identity & Access', 'Access Management');

SELECT * FROM SupportGroups

--Inner Join
SELECT 
	T.[Ticket ID],
	T.Category,
	T.[Assigned Group],
	S.SupportType
FROM TicketTracker T
INNER JOIN SupportGroups S 
	ON T.[Assigned Group] = S.GroupName;

--Left Join
SELECT 
	T.[Ticket ID],
	T.Category,
	T.[Assigned Group],
	S.SupportType
FROM TicketTracker T
LEFT JOIN SupportGroups S 
	ON T.[Assigned Group] = S.GroupName;

--Right join
SELECT 
	T.[Ticket ID],
	T.Category,
	S.GroupName,
	S.SupportType
FROM TicketTracker T
RIGHT JOIN SupportGroups S 
	ON T.[Assigned Group] = S.GroupName;

--Full Outer Join
SELECT 
	T.[Ticket ID],
	T.Category,
	T.[Assigned Group],
	S.GroupName,
	S.SupportType
FROM TicketTracker T
FULL OUTER JOIN SupportGroups S 
	ON T.[Assigned Group] = S.GroupName;



	                    /* Create SQL Views */


--Ticket Status Summary
CREATE VIEW vw_TicketStatusSummary
AS
SELECT
	Status,
	COUNT(*) AS TicketCount
FROM TicketTracker
GROUP BY Status;

-- Priority-wise SLA Breaches
CREATE VIEW vw_PrioritySLABreaches
AS
SELECT
	Priority,
	COUNT(*) AS BreachedTickets
FROM TicketTracker
WHERE [Resolution SLA] = 'Breached'
GROUP BY Priority;

-- Category-wise SLA Breaches
CREATE VIEW vw_CategorySLABreaches
AS
SELECT
	Category,
	COUNT(*) as BreachedTickets
FROM TicketTracker 
WHERE [Resolution SLA] = 'Breached'
GROUP BY Category;

-- Agent Workload
CREATE VIEW vw_AgentWorkload
AS
SELECT
	[Assigned Agent],
	COUNT(*) AS TotalTickets,
	SUM(CASE WHEN Status = 'Resolved' THEN 1 ELSE 0 END) AS ResolvedTickets
FROM TicketTracker
GROUP BY [Assigned Agent];

SELECT * FROM dbo.vw_TicketStatusSummary;

SELECT * FROM dbo.vw_PrioritySLABreaches;

SELECT * FROM dbo.vw_CategorySLABreaches;

SELECT * FROM dbo.vw_AgentWorkload;
