# Comparison of Database Systems

Task 9 - Database Systems 2025/2026

## Introduction

A database management system, or DBMS, is software used to store, organize, protect, and query data. In this report I compare several popular database systems. The main focus is on relational database management systems, because they are the classic systems based on tables, rows, columns, primary keys, foreign keys, and SQL. I also shortly mention NoSQL systems, because many modern applications use them together with relational databases.

There is no single best database for every situation. A small mobile application, a bank system, an online shop, and a social media platform may all need different database choices. The correct choice depends on data structure, performance needs, cost, team knowledge, reliability, and how the application will grow.

## PostgreSQL

PostgreSQL is an open-source relational database system. It is often seen as a very powerful and standards-friendly SQL database. It supports normal relational features such as tables, primary keys, foreign keys, joins, transactions, views, indexes, and stored procedures. It also supports many advanced features, for example JSON data, full text search, extensions, window functions, and different index types.

One strong point of PostgreSQL is reliability. It is used in serious applications where data correctness matters. It supports ACID transactions, which means that database operations can be safe and consistent. PostgreSQL is also known for extensibility. For example, developers can add extensions such as PostGIS for geographic data.

In my opinion, PostgreSQL is a good general choice for many projects. It is free, powerful, and flexible. It is especially good when the application needs complex queries or strong data integrity.

## MySQL and MariaDB

MySQL is also a very popular relational database system. It is widely used in web applications. Many websites use MySQL together with PHP, for example in the classic LAMP stack: Linux, Apache, MySQL, and PHP. MySQL is known for being easy to start with and fast for many common web workloads.

MariaDB is a related system that was created as a fork of MySQL. It is also open source and mostly compatible with MySQL in many common situations. Many developers choose MariaDB because it is community-driven.

MySQL is a good choice for simple and medium web applications, content management systems, and projects where the team already knows it. Compared with PostgreSQL, MySQL may be simpler for beginners in some cases, but PostgreSQL is often stronger for complex SQL and advanced data features.

## Oracle Database

Oracle Database is a commercial relational database system used mostly in large companies. It is known for enterprise features, strong performance, security tools, backup tools, and support for very large systems. Banks, insurance companies, and big corporations often use Oracle because they need stability, support, and advanced administration options.

The biggest disadvantage of Oracle is cost and complexity. Licenses can be expensive, and administration may require experienced database administrators. For a small student project or a small startup, Oracle is usually too heavy. But for a large organization with important data and a budget for professional support, Oracle can be a strong choice.

## Microsoft SQL Server

Microsoft SQL Server is another enterprise relational database system. It is often used in companies that already use Microsoft technologies such as Windows Server, .NET, Azure, and Power BI. SQL Server has good tools, for example SQL Server Management Studio, and it integrates well with the Microsoft ecosystem.

SQL Server is a good choice when a company builds applications in .NET or uses Microsoft cloud services. It supports transactions, stored procedures, indexes, reporting, and many enterprise features. Like Oracle, it can be more expensive than open-source systems, although there are also free or smaller editions for learning and small projects.

## SQLite

SQLite is a relational database system, but it is different from PostgreSQL, MySQL, Oracle, and SQL Server. It is not a separate database server. Instead, it stores the whole database in a local file. This makes it very light and easy to use.

SQLite is common in mobile applications, desktop applications, small tools, and prototypes. For example, if an application only needs local storage on one device, SQLite can be perfect. It does not require server installation or user management.

The weak point of SQLite is that it is not designed for large multi-user server systems with many simultaneous writes. It is simple and reliable, but it is not a replacement for PostgreSQL or MySQL in a large web application.

## Short comparison table

| System | Type | Main strengths | Best use case |
|---|---|---|---|
| PostgreSQL | Open-source RDBMS | Advanced SQL, integrity, extensions | Complex applications and reliable data |
| MySQL | Open-source RDBMS | Popular, simple, common in web apps | Websites and common web systems |
| MariaDB | Open-source RDBMS | MySQL-like, community-driven | MySQL alternative |
| Oracle Database | Commercial RDBMS | Enterprise tools, performance, support | Large corporations |
| SQL Server | Commercial RDBMS | Microsoft integration, strong tools | Microsoft-based companies |
| SQLite | Embedded RDBMS | Very light, file-based, simple | Mobile, desktop, prototypes |

## NoSQL database systems

NoSQL databases are not based mainly on classic relational tables. They are useful when the data model is different or when the system needs special scaling or performance properties.

MongoDB is a popular document database. It stores data in documents that look similar to JSON. This can be useful when the data structure changes often or when one object contains nested information. For example, a product catalog or user profile data can sometimes fit well in a document model. The weak point is that relationships and complex joins are usually not as natural as in relational databases.

Redis is an in-memory key-value database. It is very fast because it keeps data mainly in memory. Redis is often used for caching, sessions, queues, counters, or temporary data. It is not usually the main permanent database for all business data, but it is very useful as a support system next to PostgreSQL or MySQL.

Cassandra is a wide-column NoSQL database designed for very large distributed systems. It can handle huge amounts of data across many servers. It is useful when high availability and horizontal scaling are more important than complex joins. However, it requires a different way of thinking about data modeling.

## Relational vs NoSQL

Relational databases are best when data is structured and relationships are important. For example, students, courses, enrollments, orders, customers, and payments fit naturally into relational tables. SQL is also very strong for reporting and combining data from many tables.

NoSQL databases are useful when the data is less regular, very large, or needs a special performance model. But NoSQL does not mean "better than SQL". It only means a different model. In many real systems, companies use both. For example, PostgreSQL can store the main business data, Redis can be used for cache, and MongoDB can store flexible document data.

## My final comparison

If I had to choose a database for a normal university or business web application, I would probably choose PostgreSQL. It is free, powerful, and good for correct relational design. If the project is a simple website and the team already knows MySQL, MySQL or MariaDB is also a good choice. If the application is inside a big company using Microsoft technologies, SQL Server may be more natural. If the company is very large and needs enterprise support, Oracle can be justified. For a local mobile or desktop application, SQLite is the simplest option.

The most important conclusion is that database choice should follow the problem. A database is not chosen only because it is popular. It should match the size of the project, the structure of the data, the required reliability, the budget, and the knowledge of the team.
