PostgreSQL Data Types – Summary Notes & Interview Questions
These notes cover the important PostgreSQL data types, their characteristics, practical examples, and interview questions relevant to a Backend Developer with 3–4 years of experience.
1. What are PostgreSQL Data Types?
A data type defines what kind of values can be stored in a database column.

For example:
- Employee name → VARCHAR
- Employee age → INTEGER
- Employee salary → NUMERIC
- Joining date → DATE
- Account status → BOOLEAN
Example:
CREATE TABLE employees (
    employee_id BIGINT,
    employee_name VARCHAR(100),
    age INTEGER,
    salary NUMERIC(10,2),
    joining_date DATE,
    is_active BOOLEAN
);


2. PostgreSQL Data Types Categories
Category	Data Types	Purpose
Numeric	SMALLINT, INTEGER, BIGINT	Whole numbers
Numeric	NUMERIC, DECIMAL	Exact decimal values
Numeric	REAL, DOUBLE PRECISION	Approximate decimal values
Character	CHAR, VARCHAR, TEXT	String values
Date & Time	DATE, TIME	Date and time values
Date & Time	TIMESTAMP, TIMESTAMPTZ	Date and time with timestamp handling
Date & Time	INTERVAL	Time duration
Boolean	BOOLEAN	TRUE, FALSE, NULL
Binary	BYTEA	Binary data
Identifier	UUID	Unique identifiers
JSON	JSON, JSONB	JSON documents
Other	ARRAY, ENUM, XML, INET, CIDR	Specialized data

3. Numeric Data Types
Numeric data types are used to store numbers.
Data Type	Storage	Description
SMALLINT	2 bytes	Small-range integers
INTEGER	4 bytes	Standard whole numbers
BIGINT	8 bytes	Large whole numbers
NUMERIC / DECIMAL	Variable	Exact decimal values
REAL	4 bytes	Approximate floating-point values
DOUBLE PRECISION	8 bytes	Higher-precision approximate floating-point values

A. SMALLINT
- Stores small-range whole numbers.
- Range: -32,768 to 32,767.
- Storage: 2 bytes.
age SMALLINT;


B. INTEGER
- Stores standard whole numbers.
- Range: -2,147,483,648 to 2,147,483,647.
- Storage: 4 bytes.
employee_count INTEGER;


C. BIGINT
- Stores large whole numbers.
- Storage: 8 bytes.
- Useful for large identifiers and counters.
customer_id BIGINT;


D. NUMERIC / DECIMAL
- Stores exact decimal values.
- Recommended for financial calculations.
- Syntax: NUMERIC(precision, scale).
Example:
price NUMERIC(10,2);


- Precision: Total number of digits.
- Scale: Number of digits after the decimal point.
- Maximum value for NUMERIC(10,2): 99,999,999.99.
Real-time use cases:
- Product prices
- Order amounts
- Payment amounts
- Salaries
E. REAL and DOUBLE PRECISION
These store approximate floating-point values.
temperature REAL;
distance DOUBLE PRECISION;


Important: Avoid floating-point types for financial calculations because they can introduce rounding differences. Prefer NUMERIC.
4. Character Data Types
Character data types store text and string values.
Data Type	Description
CHAR(n)	Fixed-length character field
VARCHAR(n)	Variable-length string with a maximum length
TEXT	Variable-length string without a declared length limit

Examples:
country_code CHAR(2);

first_name VARCHAR(100);

email VARCHAR(255);

description TEXT;


CHAR vs VARCHAR vs TEXT
Feature	CHAR(n)	VARCHAR(n)	TEXT
Length	Fixed	Variable	Variable
Maximum length	n	n	No declared limit
Padding	Space-padded	No fixed-width padding	No fixed-width padding
Common usage	Fixed-length codes	Names, emails	Descriptions, comments

In PostgreSQL, VARCHAR and TEXT have broadly similar performance characteristics for ordinary use cases.
5. Date and Time Data Types
These types store dates, times, timestamps, and durations.
Data Type	Example	Description
DATE	2026-12-01	Date only
TIME	10:30:00	Time only
TIMESTAMP	2026-12-01 10:30:00	Date and time without time zone
TIMESTAMPTZ	2026-12-01 10:30:00+05:30	Timestamp with time zone handling
INTERVAL	2 days 3 hours	Duration

Example:
CREATE TABLE appointments (
    appointment_date DATE,
    appointment_time TIME,
    created_at TIMESTAMP,
    updated_at TIMESTAMPTZ,
    duration INTERVAL
);


TIMESTAMP vs TIMESTAMPTZ
TIMESTAMP	TIMESTAMPTZ
Does not store time zone information	Represents a time-zone-aware instant
Stores date and time fields	Normalizes the instant internally
No automatic time-zone conversion	Displays according to the session time zone

Backend recommendation: TIMESTAMPTZ is often a good choice for order creation times, payment timestamps, audit logs, and events across time zones.
6. BOOLEAN
Stores logical values.

Possible values:
- TRUE
- FALSE
- NULL (unknown or not provided)
Example:
is_active BOOLEAN DEFAULT TRUE;


Real-time use cases:
- User active status
- Product availability
- Email verification status
- Account enabled status
7. UUID
UUID stands for Universally Unique Identifier.

Example:
550e8400-e29b-41d4-a716-446655440000


Example table:
CREATE TABLE users (
    user_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    username VARCHAR(100)
);


Real-time use cases:
- Public API identifiers
- Distributed systems
- Multi-tenant applications
- Unique resource identifiers
UUIDs reduce the need for globally coordinated sequential identifiers, although they are larger than integer IDs.
8. JSON and JSONB
PostgreSQL supports storing JSON documents.

Example:
CREATE TABLE user_profiles (
    profile_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_details JSONB
);


Insert:
INSERT INTO user_profiles (user_details)
VALUES (
    '{"name":"Rahul","city":"Hyderabad","skills":["Python","SQL"]}'
);


JSON vs JSONB
JSON	JSONB
Stores the original JSON text representation	Stores a decomposed binary representation
Preserves whitespace and object key order	Does not preserve whitespace or object key order
Re-parses for processing	Generally faster to query
Limited indexing options	Supports powerful indexing, including GIN

Backend recommendation: Prefer JSONB when you need to query or index JSON fields. Use regular JSON when preserving the original JSON text representation matters.
9. Other Important Data Types
Data Type	Purpose	Example
BYTEA	Binary data	File bytes
ARRAY	Multiple values of the same element type	TEXT[]
ENUM	Fixed set of values	Order status
XML	XML documents	XML payload
INET	IPv4 or IPv6 address	192.168.1.1
CIDR	Network address	192.168.1.0/24

Examples:
skills TEXT[];

CREATE TYPE order_status AS ENUM (
    'Pending',
    'Processing',
    'Shipped',
    'Delivered'
);

ip_address INET;



10. Practical Examples from Our E-Commerce Database
We used these data types in our five tables.
Table	Column	Data Type	Reason
customers	customer_id	BIGINT	Large identifier
customers	first_name	VARCHAR(100)	Customer name
customers	email	VARCHAR(255)	Email address
customers	created_at	TIMESTAMP	Record creation time
products	price	NUMERIC(10,2)	Exact product price
products	stock_quantity	INTEGER	Whole-number stock
products	is_active	BOOLEAN	Product status
orders	order_date	TIMESTAMP	Order creation date
orders	total_amount	NUMERIC(12,2)	Order amount
order_items	quantity	INTEGER	Product quantity
order_items	subtotal	NUMERIC(12,2)	Item subtotal
payments	payment_amount	NUMERIC(12,2)	Payment amount
payments	transaction_reference	VARCHAR(100)	Transaction identifier


11. PostgreSQL Data Types – Interview Questions and Answers
Basic-Level Questions
Q1. What are data types in PostgreSQL?

Data types define the kind of values that can be stored in a database column. They help enforce data integrity and determine how values are stored and processed.

Q2. What are the different categories of PostgreSQL data types?

The main categories include numeric, character, date and time, Boolean, binary, UUID, JSON, and specialized types such as arrays and network address types.

Q3. What is the difference between INTEGER and BIGINT?

INTEGER uses 4 bytes and supports values from approximately -2.14 billion to +2.14 billion. BIGINT uses 8 bytes and supports a much larger range.

Q4. What is the difference between SMALLINT, INTEGER, and BIGINT?

They are integer types with different storage sizes and ranges:
- SMALLINT: 2 bytes
- INTEGER: 4 bytes
- BIGINT: 8 bytes
Q5. What is NUMERIC(10,2)?

It is an exact decimal type with a precision of 10 digits and a scale of 2 digits. It can store values such as 125000.50.

Q6. Which data type would you use to store product prices?

I would use NUMERIC(10,2) because it stores exact decimal values and avoids floating-point precision issues in financial calculations.
Intermediate-Level Questions
Q7. What is the difference between NUMERIC and DOUBLE PRECISION?

NUMERIC stores exact decimal values, whereas DOUBLE PRECISION stores approximate floating-point values. NUMERIC is preferred for financial calculations.

Q8. What is the difference between CHAR, VARCHAR, and TEXT?

CHAR is fixed-length, VARCHAR supports variable-length strings with a declared maximum length, and TEXT supports variable-length strings without a declared length limit.

Q9. What is the difference between VARCHAR and TEXT in PostgreSQL?

Both support variable-length strings and have broadly similar performance in ordinary use cases. VARCHAR(n) additionally enforces a maximum length.

Q10. What is the difference between DATE, TIME, and TIMESTAMP?

DATE stores a calendar date, TIME stores a time of day, and TIMESTAMP stores both date and time.

Q11. What is TIMESTAMPTZ?

TIMESTAMPTZ is PostgreSQL's time-zone-aware timestamp type. It represents an instant and displays it according to the current session time zone.

Q12. What values can a BOOLEAN column store?

TRUE, FALSE, and NULL.

Q13. What is UUID?

UUID is a 128-bit identifier designed to provide unique identifiers across systems. It is useful in distributed applications and public-facing APIs.

Q14. What is the difference between JSON and JSONB?

JSON stores the original JSON text representation. JSONB stores a decomposed binary representation, making querying and indexing more efficient in many cases.
Advanced-Level Questions – 3–4 Years Experience
Q15. Why should we avoid FLOAT or DOUBLE PRECISION for financial calculations?

Floating-point types represent approximate values, so some decimal values cannot be represented exactly. This can introduce rounding differences. NUMERIC is preferred for exact financial calculations.

Q16. How do you choose between INTEGER and BIGINT for primary keys?

I consider the expected number of records, growth rate, storage requirements, and integration needs. BIGINT is useful when the identifier range may exceed INTEGER's capacity.

Q17. When would you use JSONB instead of creating separate relational columns?

I would use JSONB for flexible or variable attributes, such as product metadata or user preferences. I would use relational columns for frequently queried, structured, and strongly constrained business data.

Q18. What is the purpose of the ARRAY data type?

ARRAY allows multiple values of the same element type to be stored in a single column. For example, TEXT[] can store a list of skills. However, a separate relational table is often preferable when individual values need relationships, constraints, or complex querying.

Q19. What are ENUM data types in PostgreSQL?

ENUM defines a custom data type with a fixed set of permitted values. It is useful for stable categories such as user roles or order statuses, but changing the permitted values requires schema changes.

Q20. What is the difference between TIMESTAMP and TIMESTAMPTZ in a backend application?

TIMESTAMP stores date and time without time-zone handling. TIMESTAMPTZ represents an absolute instant and handles time-zone conversion for display. For applications used across multiple regions, TIMESTAMPTZ is generally a better choice for event timestamps.

12. Quick Revision Cheat Sheet
Requirement	Recommended Data Type
Small whole number	SMALLINT
Normal whole number	INTEGER
Large identifier	BIGINT
Product price	NUMERIC(10,2)
Approximate measurement	REAL / DOUBLE PRECISION
Name	VARCHAR(100)
Email	VARCHAR(255)
Long description	TEXT
Date of birth	DATE
Login time	TIME
Event creation time	TIMESTAMPTZ
Active status	BOOLEAN
Unique public identifier	UUID
Flexible metadata	JSONB
Binary file content	BYTEA
List of values	ARRAY

13. Self-Assessment
Use these questions to check your understanding:
1. Why is NUMERIC preferred over DOUBLE PRECISION for payments?
2. When would you choose BIGINT instead of INTEGER?
3. What happens when you insert a string longer than a VARCHAR(n) limit?
4. Why is TIMESTAMPTZ useful in distributed applications?
5. When should JSONB be avoided in favor of relational tables?
6. What are the advantages and disadvantages of UUID primary keys?
7. What is the difference between ARRAY and a separate child table?
8. When would you use ENUM instead of VARCHAR with a CHECK constraint?
Learning status: PostgreSQL Data Types – Summary and interview questions covered.