# IT Service Desk Ticket Management System

## Project Overview

The **IT Service Desk Ticket Management System** is a portfolio project designed to simulate how an IT support team manages employee incidents and service requests in an organization.

The project uses a simulated dataset of 200 service desk tickets to analyze ticket status, priority, response and resolution SLAs, department-wise ticket volume, and support-agent performance.

The objective is to demonstrate practical knowledge of IT service desk operations, incident tracking, SLA monitoring, data analysis, and business intelligence reporting.

> **Note:** All ticket records and employee details in this project are fictional and created for learning and portfolio demonstration purposes.

## Business Scenario

A fictional organization with 200 employees receives IT support requests involving:

- Laptop and hardware problems
- Network connectivity issues
- Email access problems
- Software-related incidents
- Account and access management
- Printer issues

The service desk team needs to record incidents, assign priorities, monitor response and resolution times, and identify SLA breaches.

## Tools and Technologies

- **Microsoft Excel:** Ticket tracking, data validation, SLA calculations and initial analysis.
- **SQL Server:** Data storage, querying, aggregation and analytical views.
- **Power BI Desktop:** Interactive reporting, KPI cards and operational dashboards.
- **DAX:** Measures for ticket counts, resolution rates and SLA compliance.
- **ITSM Concepts:** Incident management, ticket prioritization, escalation and SLA monitoring.

## Project Workflow

1. Created a simulated dataset containing 200 service desk tickets.
2. Categorized incidents by department, issue category, impact and urgency.
3. Assigned ticket priorities and support agents.
4. Built an Excel ticket tracker with response and resolution SLA calculations.
5. Imported and analyzed ticket data using SQL Server.
6. Created SQL views for reporting and operational analysis.
7. Connected SQL Server to Power BI Desktop.
8. Developed four report pages to monitor service desk performance.

## Power BI Report Pages

### 1. Service Desk Overview
- Total tickets
- Resolved tickets
- SLA breaches
- Number of support agents
- Ticket status distribution
- Priority-wise resolution SLA breaches
- Category-wise SLA breach analysis
- Agent workload versus resolved tickets

### 2. Department Analysis
- Department contribution percentage
- Department-wise ticket volume
- Department-wise ticket status distribution

### 3. SLA Analysis
- Response SLA compliance
- Resolution SLA compliance
- Response and resolution SLA distributions
- Priority-wise SLA performance
- Category-wise resolution SLA breaches

### 4. Agent Performance Analysis
- Total tickets handled by each agent
- Resolved tickets by agent
- Agent-wise resolution SLA breaches
- Average resolution time by agent
- Key performance insights

## Key Project Metrics

The simulated dataset contains 200 tickets.

| Metric | Result |
|---|---:|
| Total tickets | 200 |
| Resolved tickets | 83 |
| Resolution rate | 41.5% |
| Response SLA met | 82 |
| Resolution SLA met | 22 |
| Support agents | 7 |

*These metrics describe the simulated dataset and its current SLA definitions.*

## Business Insights

- The project identifies ticket volume and resolution patterns across departments.
- Priority-wise SLA analysis helps highlight where service-level targets are being missed.
- Agent workload comparisons help identify differences in ticket distribution and resolution activity.
- Category-level analysis highlights recurring IT support issues.
- SLA monitoring provides a basis for investigating delays and improving support processes.

## Skills Demonstrated

- IT Service Desk Operations
- Incident and Ticket Management
- SLA Monitoring
- Ticket Prioritization
- Excel Data Analysis
- SQL Queries and Views
- Power BI Dashboard Development
- DAX Measures
- Data Visualization
- Operational Reporting

## Repository Structure

```text
IT-Service-Desk-Ticket-Management/
├── Dataset/
├── SQL/
├── PowerBI/
├── Documentation/
└── Screenshots/
```

## Conclusion

This project demonstrates how service desk ticket data can be organized, analyzed and transformed into actionable operational reports. It combines IT support concepts with Excel, SQL Server and Power BI to support better visibility into incident resolution and SLA performance.
