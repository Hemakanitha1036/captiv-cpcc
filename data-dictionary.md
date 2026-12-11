# Data Dictionary

## region

| Column | Type | Constraint | Description |
|---|---|---|---|
| region_id | int | PK | Unique region id |
| name | varchar(50) | not null, unique | Region name, e.g. Africa |

## country

| Column | Type | Constraint | Description |
|---|---|---|---|
| country_id | int | PK | Unique country id |
| region_id | int | FK region, not null | Region of the country |
| name | varchar(80) | not null, unique | Country name |

## sector

| Column | Type | Constraint | Description |
|---|---|---|---|
| sector_id | int | PK | Unique sector id |
| name | varchar(80) | not null, unique | e.g. Banking, Defence |

## client

| Column | Type | Constraint | Description |
|---|---|---|---|
| client_id | int | PK | Unique client id |
| country_id | int | FK country, not null | Client's country |
| sector_id | int | FK sector, not null | Client's sector |
| name | varchar(150) | not null | Client name |

## engine

| Column | Type | Constraint | Description |
|---|---|---|---|
| engine_id | int | PK | Unique engine id |
| name | varchar(50) | not null, unique | One of the six engines |
| layer | int | not null | Layer 1 to 5 |

## engagement

| Column | Type | Constraint | Description |
|---|---|---|---|
| engagement_id | int | PK | Unique engagement id |
| client_id | int | FK client, not null | Client served |
| name | varchar(150) | not null | Engagement or live system name |
| start_date | date | not null | Start date |
| end_date | date |  | Empty while running |
| status | varchar(20) | not null | planned, live or closed |

## engagement_engine

| Column | Type | Constraint | Description |
|---|---|---|---|
| engagement_id | int | PK, FK engagement | Engagement |
| engine_id | int | PK, FK engine | Engine used |

## engineer

| Column | Type | Constraint | Description |
|---|---|---|---|
| engineer_id | int | PK | Unique engineer id |
| full_name | varchar(100) | not null | Engineer name |
| email | varchar(150) | not null, unique | Work email |
| role | varchar(60) | not null | Job role |

## engagement_engineer

| Column | Type | Constraint | Description |
|---|---|---|---|
| engagement_id | int | PK, FK engagement | Engagement |
| engineer_id | int | PK, FK engineer | Assigned engineer |

## metric

| Column | Type | Constraint | Description |
|---|---|---|---|
| metric_id | int | PK | Unique reading id |
| engagement_id | int | FK engagement, not null | System measured |
| name | varchar(60) | not null | e.g. uptime |
| value | numeric(12,2) | not null | Measured value |
| unit | varchar(20) | not null | e.g. percent |
| recorded_at | timestamp | not null | Time of reading |

## incident

| Column | Type | Constraint | Description |
|---|---|---|---|
| incident_id | int | PK | Unique incident id |
| engagement_id | int | FK engagement, not null | Affected system |
| engineer_id | int | FK engineer | Owner, empty until assigned |
| title | varchar(200) | not null | Short description |
| severity | varchar(10) | not null | low, medium, high, critical |
| status | varchar(20) | not null | open or resolved |
| opened_at | timestamp | not null | When raised |
| resolved_at | timestamp |  | Empty until resolved |
