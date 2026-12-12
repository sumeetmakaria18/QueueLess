\# QueueLess Database



\## Overview

QueueLess is a multi-business and multi-branch queue management system. This database manages users, businesses, branches, departments, services, token bookings, notifications and customer feedback.



\## Technology

\- MySQL 8.0

\- SQL

\- InnoDB Storage Engine

\- UTF8MB4 Character Set



\## Database Name

`queueless\_db`



\## Database Structure



The database consists of 15 tables:



1\. users

2\. roles

3\. businesses

4\. business\_members

5\. branches

6\. business\_member\_branches

7\. departments

8\. services

9\. business\_hours

10\. business\_breaks

11\. tokens

12\. token\_status\_history

13\. notifications

14\. feedback



\## Features



\- Multi-business management

\- Multiple branches per business

\- User role management (CUSTOMER, ADMIN, STAFF)

\- Staff assignment to multiple branches

\- Department and service management

\- Business operating hours and break management

\- Token booking and status tracking

\- Token status history

\- Customer notifications

\- Customer feedback and ratings



\## Setup Instructions



\### Prerequisites

\- MySQL Server 8.0

\- MySQL Workbench (recommended)



\### Database Setup



Execute the SQL files in the following order:



1\. 01\_database.sql

2\. 02\_users.sql

3\. 03\_roles.sql

4\. 04\_businesses.sql

5\. 05\_business\_members.sql

6\. 06\_branches.sql

7\. 07\_business\_member\_branches.sql

8\. 08\_departments.sql

9\. 09\_services.sql

10\. 10\_business\_hours.sql

11\. 11\_business\_breaks.sql

12\. 12\_tokens.sql

13\. 13\_token\_status\_history.sql

14\. 14\_notifications.sql

15\. 15\_feedback.sql



Execute each file completely before moving to the next one.



The roles table automatically inserts three default roles:

\- CUSTOMER

\- ADMIN

\- STAFF



\## Database Design



The database uses:

\- Primary Keys for unique record identification.

\- Foreign Keys for relational integrity.

\- Composite Unique Constraints to prevent duplicate records.

\- CHECK Constraints for data validation.

\- ENUM columns for predefined statuses.

\- Default values for automatic initialization.



\## Future Integration



The database will be integrated with:

\- Java

\- Spring Boot

\- Spring Data JPA

\- REST APIs



Business-level validations and token management logic will be implemented in the backend.



\## Project Status



Database schema design completed. Fresh database testing and backend integration are pending.

