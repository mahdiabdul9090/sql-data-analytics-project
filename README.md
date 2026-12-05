# sql-data-analytics-project

A comprehensive SQL data analytics project built on a star-schema data warehouse in Microsoft SQL Server. It progresses from foundational exploratory data analysis (EDA) to advanced analytical techniques—including cumulative trends, year-over-year performance, and customer/product segmentation—culminating in production-ready reporting views for business intelligence.

**Tech Stack:** SQL Server (T-SQL) • SSMS • Dimensional Modeling (Star Schema) • Data Analytics & Reporting
```
sql-data-analytics-project/
├── 01_datasets/                     the data, as a backup and as CSV files
│   ├── DataWarehouseAnalytics.bak   the database, ready to restore
│   └── csv-files/                   the same data, to build the database yourself
├── 02_docs/                         the project roadmap 
└── 03_scripts/                      the queries
    └── 00_init_database.sql         builds the database from the CSV files
```
Get the database in one of two ways:

- Restore `01_datasets/DataWarehouseAnalytics.bak` in SSMS. It needs SQL Server 2022 or newer.
- Or run `03_scripts/00_init_database.sql`. It builds the database from the CSV files in `C:\sql\sql-data-analytics-project\01_datasets\csv-files\`.

## 🗺️ What you build

![The project roadmap](02_docs/Project%20Roadmap.png)

The project has two parts, and the scripts follow them:

- **Exploratory data analysis**, scripts `01` to `06`: you get to know the data, from the tables and dates to the big numbers and the top performers.
- **Advanced analytics**, scripts `07` to `13`: you go deeper with trends, running totals, performance, part-to-whole and segments. Two reports close the project, one for customers and one for products.

---

## License
This project is licensed under the [MIT_License](LICENSE). You are free to use, modify, and share this project with proper attribution.

---

## About Me

Hi there! I'm **Mahdi Abdul-Kareem**, a **Computer Engineer** passionate about data engineering, database architecture, and turning raw data into meaningful insights. With a strong foundation in software development, relational database design, and analytical problem-solving, I enjoy building scalable, well-structured data systems from the ground up.

Feel free to explore the repository, check out the SQL scripts, or reach out to connect and collaborate!

- **LinkedIn:** [Mahdi Abdul-Kareem](https://www.linkedin.com/in/mahdi-abdul-kareem-6473b8251)
- **GitHub:** [Mahdi Abdul-Kareem](https://github.com/mahdiabdul9090)
- **Email:** abda200068@gmail.com
