# CPCC Requirements

## Functional

| ID | Requirement |
|---|---|
| R01 | The system shall store regions and the countries in each region. |
| R02 | The system shall store sectors. |
| R03 | The system shall store clients, each with one country and one sector. |
| R04 | The system shall store the six engines with their layer. |
| R05 | The system shall record engagements for each client. |
| R06 | The system shall link each engagement to one or more engines. |
| R07 | The system shall store engineer details with a unique email. |
| R08 | The system shall assign engineers to engagements. |
| R09 | The system shall record the status of an engagement as planned, live or closed. |
| R10 | The system shall record metric readings for each engagement with date and time. |
| R11 | The system shall record incidents against an engagement. |
| R12 | The system shall store the severity and status of each incident. |
| R13 | The system shall assign an incident to an engineer. |
| R14 | The system shall record when an incident is opened and resolved. |
| R15 | The system shall report the number of engagements by region, sector and engine. |
| R16 | The system shall report open incidents by severity. |

## Non-functional

| ID | Requirement |
|---|---|
| N01 | Common dashboard queries should return within 3 seconds. |
| N02 | Only authorised users should be able to change data. |
| N03 | The database should be backed up daily. |
| N04 | Table and column names should use snake_case. |
