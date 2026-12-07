# Hospital-Management-System
A Hospital Management System project using MySQL to manage hospital data and perform SQL-based data analysis.


                                                       HOSPITAL MANAGEMENT SYSTEM 
 
 
# 1. Introduction #  
The Hospital Management System is a database project developed using MySQL 
Workbench. The main purpose of this project is to store, manage and analyse hospital-related information using SQL queries. 

The project contains information about patients, doctors, hospital departments, 
appointments, medical records, prescriptions and billing. 

SQL queries are used to explore the data, identify missing values, check duplicate 
records and generate useful insights from the database. 

# 2. Project Objectives #
The main objectives of this project are: 

• To create a relational database for hospital management. 

• To store patient, doctor and hospital-related information. 

• To establish relationships between tables using Primary Keys and Foreign Keys. 

• To perform data exploration and data cleaning. 

• To analyse appointments, medical records and billing information. 

• To use SQL concepts such as JOINs, subqueries, CTEs and window functions. 

• To generate meaningful insights from hospital data. 

# 3. Tools and Technologies Used #
**MySQL Workbench:** Used to create the database, tables and execute SQL queries. 

**SQL (Structured Query Language):** Used for database creation, data insertion, data 
cleaning and data analysis. 

# 4. Database Design #
The database is named hospital_management_system. 

Table Name	Description
departments	Stores hospital department details.
doctors	Stores doctor information and department details.
patients	Stores patient personal and registration information.
appointments	Stores patient appointment details and status.
medical_records	Stores patient diagnosis and treatment information.
prescriptions	Stores prescribed medicines and dosage details.
billing	Stores patient billing amounts and payment information.


It contains seven related tables. Primary Keys and Foreign Keys are used to establish relationships between the tables and maintain data consistency. 
The database includes information about hospital departments, doctors, patients, 
appointments, medical records, prescriptions and billing. 

**Figure 1 – Hospital Management System Database Tables**

The screenshot below shows the seven tables created in the hospital management 
system database using MySQL Workbench. 

# 5. Database Tables # 
Table 
Name 
Description 
departments 
Stores hospital department details. 
doctors 
Stores doctor information and department details. 
patients 
Stores patient personal and registration information. 
appointments 
Stores patient appointment details and status. 
medical_records 
Stores patient diagnosis and treatment information. 
prescriptions 
Stores prescribed medicines and dosage details. 
billing 
Stores patient billing amounts and payment information. 

Total number of tables: 7 

# 6. Data Insertion #
Sample fictional data was inserted into all seven tables to perform SQL analysis.

The database contains 103 records in total. 
Table Name 
Number of Records 
Departments 
8 
Doctors              
10 
Patients 
15 
Appointments              
20 
Medical Records 
15 
Prescriptions              
15 
Billing 
20 
Total             
103 

**Figure 2 – Record Count Verification of All Seven Database Tables.**

# 7. Data Exploration # 
Data exploration was performed to understand the structure and contents of the 
database. 

The following activities were completed: 

• Checked the total number of records in each table. 

• Analysed the distribution of male and female patients. 

• Analysed patient registrations by city and month. 

• Counted doctors in each department. 

• Analysed appointment counts and appointment statuses. 

• Identified the most common diagnoses and prescribed medicines. 

• Analysed billing amounts by payment method and payment status. 

**Figure 3 – Patient Gender Distribution Analysis**

**Figure 4 – Appointment Status Distribution Analysis**

# 8. Data Cleaning #
Data cleaning was performed to improve data quality and check the consistency of 
the database. 
The following activities were completed: 
Missing Value Checking 
• Checked missing values in all seven tables. 
• Identified missing values in the patient city, department location and doctor's 
consultation fee. 
• Updated the missing patient city and department location with 'Not Available'. 
• Used the COALESCE function to display 'Not Available' for the doctor's missing 
consultation fee without changing the original NULL value. 
6 
7 
 
 
 
Figure 5 – Missing Values Identification and Checking. 
Figure 6 – Displaying Not Available Values in Patients, Departments and 
Doctors Tables. 
Duplicate Checking 
• Checked duplicate records in all seven tables. 
• No duplicate records were identified in the checks performed. 
Figure 7 – Duplicate Records Verification Across All Seven Tables. 
No duplicate records were found in any of the seven database tables. 
8 
Invalid Data Checking 
• Checked appointment statuses and payment methods. 
• Checked invalid or negative values in relevant numeric fields. 
• Checked date-related conditions and other relevant data values. 
Figure 8 – Verification of Payment Status Values. 
9 
10 
 
Figure 9 –  Verification of Payment Method Values. 
 
 
Figure 10 – Verification of Negative Consultation Fee Records. 
 
 
 
 
 
 
 
 
 
 
 
No negative consultation fee values were found in the doctors table. 
 
 
 
 
Figure 11 – Verification of Missing Appointment Dates. 
No missing appointment date values were found in the appointments table. 
9. SQL Analysis 
Different SQL concepts were used to analyse the hospital database. 
9.1 Basic SQL Queries 
• COUNT() to count records. 
• SUM() to calculate total billing amounts. 
• AVG() to calculate average billing amounts. 
• MAX() and MIN() to identify the highest and lowest bills. 
• GROUP BY to summarise data. 
• ORDER BY to sort results. 
• LIMIT to retrieve a limited number of records. 
11 
Figure 12 – Basic Billing Analysis Using Aggregate Functions (SUM, AVG, MAX 
and MIN). 
Figure 13 – Billing Analysis Using COUNT, GROUP BY, ORDER BY and LIMIT. 
12 
9.2 JOIN Operations 
JOINs were used to combine information from related tables. 
Examples: 
• Displayed doctors along with their department names. 
• Displayed patient appointment details with doctor information. 
• Analysed billing amounts by hospital department. 
• Used LEFT JOIN to identify patients without appointments. 
Figure 14 – Doctors along with Department Names 
13 
Figure 15 – Displaying Doctor Details with Department Names Using INNER 
JOIN. 
9.3 Subqueries 
Subqueries were used to answer more detailed questions. 
Examples: 
• Identified patients whose total billing exceeded the average individual bill 
amount. 
• Identified doctors with the highest number of appointments. 
• Identified the patient with the highest total billing amount. 
• Compared doctor appointment counts with the average appointment count. 
14 
Figure 16 – Patient with Highest Total Billing 
9.4 Common Table Expressions (CTEs) 
CTEs were used to simplify complex queries and organise intermediate results. 
Examples: 
• Created a doctor appointment summary. 
• Summarised billing amounts by payment status. 
• Analysed monthly billing amounts. 
• Calculated total billing amounts for individual patients. 
15 
Figure 17 – Patient Billing Summary Using CTE 
9.5 Window Functions 
Window functions were used to perform calculations across related rows without 
grouping them into a single result. 
Functions used: 
• ROW_NUMBER() – Assigned serial numbers to appointment records. 
• RANK() – Ranked doctors by appointment count and patients by total billing 
amount. 
• LAG() – Retrieved the previous appointment date for each patient. 
• LEAD() – Retrieved the next appointment date for each patient. 
16 
Figure 18 – Ranking Patients by Total Billing Amount Using RANK () Window 
Function. 
10. Key Findings and Insights 
The SQL analysis produced the following findings: 
Patient Analysis 
• The database contains 15 patients. 
• Male patients: 8. 
• Female patients: 7. 
• Ten patients have two appointments each. 
• Five patients do not have any appointments. 
Doctor and Appointment Analysis 
• The database contains 10 doctors across 8 departments. 
• Each doctor has two appointments. 
• Completed appointments: 12. 
17 
• Pending appointments: 5. 
• Cancelled appointments: 3. 
Medical Analysis 
• Migraine is the most frequently recorded diagnosis, appearing twice. 
• Paracetamol is the most frequently prescribed medicine, appearing twice. 
Billing Analysis 
• Total billing amount: ₹41,250. 
• Average bill amount: ₹2,062.50. 
• Highest bill amount: ₹3,500. 
• Lowest bill amount: ₹1,000. 
• Paid billing amount: ₹25,750. 
• Pending billing amount: ₹9,800. 
• Unpaid billing amount: ₹5,700. 
Payment Method Analysis 
• Card payments: ₹16,800. 
• UPI payments: ₹12,900. 
• Cash payments: ₹11,550. 
Department-wise Billing 
• Neurology: ₹9,400. 
• Cardiology: ₹8,100. 
• Gynecology: ₹6,200. 
• Pediatrics: ₹4,700. 
• Orthopedics: ₹3,800. 
• Dermatology: ₹3,700. 
• ENT: ₹3,250. 
• General Medicine: ₹2,100. 
18 
Note: Total billing amount includes Paid, Pending and Unpaid bills. It does not 
represent only the amount collected by the hospital. 
11. Conclusion 
The Hospital Management System project provided practical experience in database 
creation, data exploration, data cleaning and SQL-based data analysis. 
Through this project, I gained hands-on experience working with relational databases 
and applying SQL concepts such as JOINs, subqueries, CTEs, aggregate functions and 
window functions. 
The project helped me understand how SQL can be used to organise hospital 
information, analyse operational data and generate meaningful insights to support 
decision-making. 
19 
