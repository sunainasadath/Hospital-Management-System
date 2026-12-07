-- PROJECT: HOSPITAL MANAGEMENT SYSTEM
-- TOOL: MySQL Workbench
-- DESCRIPTION: Creating a hospital database and analysing hospital-related data using SQL.
-- TABLES: Departments, Doctors, Patients, Appointments, Medical Records, Prescriptions and Billing.

CREATE DATABASE hospital_management_system;
USE hospital_management_system;

-- TABLE: departments
-- PURPOSE: Store the different departments available in the hospital.

CREATE TABLE departments (
department_id INT PRIMARY KEY AUTO_INCREMENT,
department_name VARCHAR(100) NOT NULL,
location VARCHAR(100)
);

-- INSERT DATA INTO: departments
-- PURPOSE: Add hospital department details

INSERT INTO departments (department_name, location)
VALUES
('Cardiology', 'Block A'),
('Neurology', 'Block B'),
('Orthopedics', 'Block A'),
('Pediatrics', 'Block C'),
('Dermatology', 'Block B'),
('Gynecology', 'Block C'),
('General Medicine', 'Block A'),
('ENT', 'Block B');

-- VIEW TOTAL DEPARTMENTS

SELECT
COUNT(*) AS total_departments
FROM departments;

-- ADD A MISSING VALUE IN DEPARTMENTS

UPDATE departments
SET location = NULL
WHERE department_id = 8;

-- VIEW DEPARTMENT RECORDS
-- PURPOSE: Display all hospital department details

SELECT * FROM departments;
SELECT DATABASE();

-- TABLE: doctors
-- PURPOSE: Stores hospital doctor details

CREATE TABLE doctors (
doctor_id INT PRIMARY KEY AUTO_INCREMENT,
doctor_name VARCHAR(100) NOT NULL,
gender VARCHAR(10),
specialization VARCHAR(100),
department_id INT,
consultation_fee DECIMAL(10,2),

FOREIGN KEY (department_id) 
REFERENCES departments(department_id)
);

-- INSERT DATA INTO: doctors
-- PURPOSE: Add hospital doctor information

INSERT INTO doctors
(doctor_name, gender, specialization, department_id, consultation_fee)
VALUES
('Arun Kumar', 'Male', 'Cardiologist', 1, 800.00),
('Priya Nair', 'Female', 'Neurologist', 2, 1000.00),
('Rahul Menon', 'Male', 'Orthopedic Surgeon', 3, 900.00),
('Anjali Das', 'Female', 'Pediatrician', 4, 600.00),
('Meera Joseph', 'Female', 'Dermatologist', 5, 700.00),
('Vishnu Raj', 'Male', 'Gynecologist', 6, 850.00),
('Sneha Thomas', 'Female', 'General Physician', 7, 500.00),
('Kiran Mohan', 'Male', 'ENT Specialist', 8, 650.00),
('Divya Menon', 'Female', 'Cardiologist', 1, 900.00),
('Sandeep Kumar', 'Male', 'Neurologist', 2, 950.00);

-- VIEW TOTAL DOCTORS 

SELECT
COUNT(*) AS total_doctors
FROM doctors;

-- ADD A MISSING VALUE IN DOCTORS

UPDATE doctors
SET consultation_fee = NULL
WHERE doctor_id = 10;

-- VIEW DOCTOR RECORDS
-- PURPOSE: Display all hospital doctor details

SELECT * FROM doctors;

-- DOCTOR AND DEPARTMENT DETAILS
-- PURPOSE: Displaying Doctor Details with Department Names

SELECT
doc.doctor_id, doc.doctor_name, d.department_name
FROM doctors doc
INNER JOIN departments d
ON doc.department_id = d.department_id;

-- TABLE: patients
-- PURPOSE: Stores hospital patient details

CREATE TABLE patients (
patient_id INT PRIMARY KEY AUTO_INCREMENT,
patient_name VARCHAR(100) NOT NULL,
gender VARCHAR(10),
date_of_birth DATE,
phone VARCHAR(15),
city VARCHAR(100),
registration_date DATE
);

-- INSERT DATA INTO: patients
-- PURPOSE: Add fictional patient details

INSERT INTO patients
(patient_name, gender, date_of_birth, phone, city, registration_date)
VALUES
('Akhil Raj', 'Male', '1998-05-12', '9876543210', 'Thrissur', '2026-01-05'),
('Ananya Nair', 'Female', '2001-08-20', '9876543211', 'Kochi', '2026-01-08'),
('Rahul Das', 'Male', '1985-03-15', '9876543212', 'Kozhikode', '2026-01-10'),
('Meera Thomas', 'Female', '1995-11-25', '9876543213', 'Thrissur', '2026-01-12'),
('Vishnu Kumar', 'Male', '1990-07-18', '9876543214', 'Palakkad', '2026-01-15'),
('Sneha Menon', 'Female', '2003-02-10', '9876543215', 'Kochi', '2026-01-18'),
('Arjun Mohan', 'Male', '1978-09-05', '9876543216', 'Malappuram', '2026-01-20'),
('Divya Joseph', 'Female', '1988-12-30', '9876543217', 'Thrissur', '2026-01-22'),
('Kiran Babu', 'Male', '1992-04-14', '9876543218', 'Kozhikode', '2026-01-25'),
('Priya Das', 'Female', '1999-06-22', '9876543219', 'Palakkad', '2026-02-01'),
('Nikhil Raj', 'Male', '1982-10-11', '9876543220', 'Kochi', '2026-02-05'),
('Amala George', 'Female', '1996-01-19', '9876543221', 'Thrissur', '2026-02-08'),
('Sanjay Kumar', 'Male', '1970-08-08', '9876543222', 'Malappuram', '2026-02-12'),
('Keerthi Nair', 'Female', '2000-03-27', '9876543223', 'Kozhikode', '2026-02-15'),
('Manu Thomas', 'Male', '1993-12-03', '9876543224', 'Palakkad', '2026-02-20');

-- ADD A MISSING VALUE IN PATIENTS

UPDATE patients
SET city = NULL
WHERE patient_id = 15;

-- VIEW PATIENT RECORDS
-- PURPOSE: Display all registered patients

SELECT * FROM patients;

-- COUNT TOTAL PATIENTS
-- PURPOSE: Find the total number of registered patients

SELECT 
COUNT(*) AS total_patients
FROM patients;

-- TABLE: appointments
-- PURPOSE: Stores hospital appointment details

CREATE TABLE appointments (
appointment_id INT PRIMARY KEY AUTO_INCREMENT,
patient_id INT NOT NULL,
doctor_id INT NOT NULL,
appointment_date DATE NOT NULL,
appointment_time TIME,
appointment_status VARCHAR(20),

FOREIGN KEY (patient_id)
REFERENCES patients(patient_id),

FOREIGN KEY (doctor_id)
REFERENCES doctors(doctor_id)
);

-- INSERT DATA INTO: appointments
-- PURPOSE: Add fictional hospital appointment records

INSERT INTO appointments
(patient_id, doctor_id, appointment_date, appointment_time, appointment_status)
VALUES
(1, 1, '2026-02-01', '09:00:00', 'Completed'),
(2, 2, '2026-02-02', '10:00:00', 'Completed'),
(3, 3, '2026-02-03', '11:00:00', 'Pending'),
(4, 4, '2026-02-04', '09:30:00', 'Completed'),
(5, 5, '2026-02-05', '12:00:00', 'Cancelled'),
(6, 6, '2026-02-06', '10:30:00', 'Completed'),
(7, 7, '2026-02-07', '14:00:00', 'Pending'),
(8, 8, '2026-02-08', '15:00:00', 'Completed'),
(9, 9, '2026-02-09', '09:00:00', 'Completed'),
(10, 10, '2026-02-10', '11:30:00', 'Cancelled'),
(1, 2, '2026-02-11', '10:00:00', 'Completed'),
(2, 1, '2026-02-12', '12:30:00', 'Pending'),
(3, 4, '2026-02-13', '13:00:00', 'Completed'),
(4, 3, '2026-02-14', '09:30:00', 'Completed'),
(5, 5, '2026-02-15', '14:30:00', 'Pending'),
(6, 6, '2026-02-16', '10:00:00', 'Completed'),
(7, 7, '2026-02-17', '11:00:00', 'Cancelled'),
(8, 8, '2026-02-18', '15:30:00', 'Completed'),
(9, 9, '2026-02-19', '09:30:00', 'Pending'),
(10, 10, '2026-02-20', '12:00:00', 'Completed');

-- VIEW APPOINTMENT RECORDS
-- PURPOSE: Display all hospital appointments

SELECT * FROM appointments;

-- COUNT TOTAL APPOINTMENTS
-- PURPOSE: Find the total number of appointments

SELECT COUNT(*) AS total_appointments
FROM appointments;

-- APPOINTMENT STATUS ANALYSIS
-- PURPOSE: Count appointments by their status

SELECT appointment_status,
COUNT(*) AS total_appointments
FROM appointments
GROUP BY appointment_status;

-- TABLE: medical_records
-- PURPOSE: Stores patient diagnosis and treatment details

CREATE TABLE medical_records (
record_id INT PRIMARY KEY AUTO_INCREMENT,
patient_id INT NOT NULL,
doctor_id INT NOT NULL,
diagnosis VARCHAR(150),
treatment VARCHAR(225),
record_date DATE,

FOREIGN KEY (patient_id)
REFERENCES patients(patient_id),

FOREIGN KEY (doctor_id)
REFERENCES doctors(doctor_id)
);

-- INSERT DATA INTO: medical_records
-- PURPOSE: Add fictional patient diagnosis and treatment details

INSERT INTO medical_records
(patient_id, doctor_id, diagnosis, treatment, record_date)
VALUES
(1, 1, 'Heart Disease', 'Cardiac evaluation and medication', '2026-02-01'),
(2, 2, 'Migraine', 'Pain relief medication', '2026-02-02'),
(3, 3, 'Bone Fracture', 'X-ray and fracture treatment', '2026-02-03'),
(4, 4, 'Common Cold', 'Rest and prescribed medication', '2026-02-04'),
(5, 5, 'Skin Allergy', 'Antihistamine medication', '2026-02-05'),
(6, 6, 'PCOS', 'Lifestyle advice and medication', '2026-02-06'),
(7, 7, 'Fever', 'Fever medication and rest', '2026-02-07'),
(8, 8, 'Ear Infection', 'Ear drops and medication', '2026-02-08'),
(9, 9, 'High Blood Pressure', 'Blood pressure medication', '2026-02-09'),
(10, 10, 'Migraine', 'Neurological assessment', '2026-02-10'),
(1, 1, 'Chest Pain', 'ECG and cardiac evaluation', '2026-02-11'),
(2, 2, 'Headache', 'Medication and follow-up advice', '2026-02-12'),
(3, 3, 'Back Pain', 'Physiotherapy recommendation', '2026-02-13'),
(4, 4, 'Viral Fever', 'Medication and hydration', '2026-02-14'),
(5, 5, 'Acne', 'Skin care treatment', '2026-02-15');

-- VIEW MEDICAL RECORDS
-- PURPOSE: Display all patient medical records

SELECT * FROM medical_records;

-- COUNT TOTAL MEDICAL RECORDS
-- PURPOSE: Find the total number of medical records

SELECT COUNT(*) AS total_medical_records
FROM medical_records;

-- TABLE: prescriptions
-- PURPOSE: Stores patient prescription details

CREATE TABLE prescriptions (
prescription_id INT PRIMARY KEY AUTO_INCREMENT,
patient_id INT NOT NULL,
doctor_id INT NOT NULL,
medicine_name VARCHAR(100) NOT NULL,
dosage VARCHAR(100),
duration_days INT,
prescribed_date DATE,

FOREIGN KEY (patient_id)
REFERENCES patients(patient_id),

FOREIGN KEY (doctor_id)
REFERENCES doctors(doctor_id)
);

-- INSERT DATA INTO: prescriptions
-- PURPOSE: Add fictional patient prescription details

INSERT INTO prescriptions
(patient_id, doctor_id, medicine_name, dosage, duration_days, prescribed_date)
VALUES
(1, 1, 'Aspirin', '75 mg once daily', 30, '2026-02-01'),
(2, 2, 'Paracetamol', '500 mg twice daily', 5, '2026-02-02'),
(3, 3, 'Calcium Supplement', '500 mg once daily', 30, '2026-02-03'),
(4, 4, 'Cetirizine', '10 mg once daily', 5, '2026-02-04'),
(5, 5, 'Antihistamine', '10 mg once daily', 7, '2026-02-05'),
(6, 6, 'Metformin', '500 mg twice daily', 30, '2026-02-06'),
(7, 7, 'Paracetamol', '500 mg when required', 3, '2026-02-07'),
(8, 8, 'Ear Drops', '2 drops twice daily', 7, '2026-02-08'),
(9, 9, 'Amlodipine', '5 mg once daily', 30, '2026-02-09'),
(10, 10, 'Ibuprofen', '200 mg when required', 3, '2026-02-10'),
(1, 1, 'Atorvastatin', '10 mg once daily', 30, '2026-02-11'),
(2, 2, 'Vitamin B2', '100 mg once daily', 30, '2026-02-12'),
(3, 3, 'Pain Relief Gel', 'Apply twice daily', 7, '2026-02-13'),
(4, 4, 'Cough Syrup', '5 ml twice daily', 5, '2026-02-14'),
(5, 5, 'Topical Cream', 'Apply once daily', 10, '2026-02-15');

-- VIEW PRESCRIPTION RECORDS
-- PURPOSE: Display all patient prescriptions

SELECT * FROM prescriptions;

-- COUNT TOTAL PRESCRIPTIONS
-- PURPOSE: Find the total number of prescriptions

SELECT COUNT(*) AS total_prescriptions
FROM prescriptions;

-- TABLE: billing
-- PURPOSE: Stores hospital billing and payment details

CREATE TABLE billing (
bill_id INT PRIMARY KEY AUTO_INCREMENT,
patient_id INT,
appointment_id INT,
bill_date DATE,
total_amount DECIMAL(10,2) NOT NULL,
payment_status VARCHAR(20),
payment_method VARCHAR(30),

FOREIGN KEY (patient_id)
REFERENCES patients(patient_id),

FOREIGN KEY (appointment_id) 
REFERENCES appointments(appointment_id)
);

-- Insert billing records
-- PURPOSE: Add fictional hospital billing records

INSERT INTO billing
(patient_id, appointment_id, bill_date, total_amount, payment_status, payment_method)
VALUES
(1, 1, '2026-02-01', 1500.00, 'Paid', 'UPI'),
(2, 2, '2026-02-02', 2000.00, 'Paid', 'Card'),
(3, 3, '2026-02-03', 2500.00, 'Pending', 'Cash'),
(4, 4, '2026-02-04', 1200.00, 'Paid', 'UPI'),
(5, 5, '2026-02-05', 1800.00, 'Unpaid', 'Cash'),
(6, 6, '2026-02-06', 3000.00, 'Paid', 'Card'),
(7, 7, '2026-02-07', 1000.00, 'Pending', 'UPI'),
(8, 8, '2026-02-08', 1600.00, 'Paid', 'Cash'),
(9, 9, '2026-02-09', 2200.00, 'Paid', 'UPI'),
(10, 10, '2026-02-10', 2800.00, 'Unpaid', 'Card'),
(1, 11, '2026-02-11', 1700.00, 'Paid', 'UPI'),
(2, 12, '2026-02-12', 2100.00, 'Pending', 'Cash'),
(3, 13, '2026-02-13', 3500.00, 'Paid', 'Card'),
(4, 14, '2026-02-14', 1300.00, 'Paid', 'UPI'),
(5, 15, '2026-02-15', 1900.00, 'Pending', 'Cash'),
(6, 16, '2026-02-16', 3200.00, 'Paid', 'Card'),
(7, 17, '2026-02-17', 1100.00, 'Unpaid', 'UPI'),
(8, 18, '2026-02-18', 1650.00, 'Paid', 'Cash'),
(9, 19, '2026-02-19', 2300.00, 'Pending', 'Card'),
(10, 20, '2026-02-20', 2900.00, 'Paid', 'UPI');

-- VIEW BILLING RECORDS
-- PURPOSE: Display all hospital billing details

SELECT * FROM billing;

-- VIEW TOTAL BILLS

SELECT
COUNT(*) AS total_bills
FROM billing;

-- PAYMENT STATUS ANALYSIS
-- PURPOSE: Count bills by payment status

SELECT
payment_status,
COUNT(*) AS total_bills
FROM billing
GROUP BY payment_status;

-- RECORD COUNT ANALYSIS
-- PURPOSE: Find the total records in each table

SELECT 'departments' AS table_name, COUNT(*) AS total_records FROM departments
UNION ALL
SELECT 'doctors', COUNT(*) FROM doctors
UNION ALL
SELECT 'patients', COUNT(*) FROM patients
UNION ALL
SELECT 'appointments', COUNT(*) FROM appointments
UNION ALL
SELECT 'medical_records', COUNT(*) FROM medical_records
UNION ALL
SELECT 'prescriptions', COUNT(*) FROM prescriptions
UNION ALL
SELECT 'billing', COUNT(*) FROM billing;

-- QUERY: UNIQUE PATIENT CITIES
-- PURPOSE: Display each city only once

SELECT DISTINCT city
FROM patients;

-- QUERY: UNIQUE APPOINTMENT STATUSES
-- PURPOSE: Identify the different appointment statuses

SELECT DISTINCT appointment_status
FROM appointments;

-- QUERY: APPOINTMENT DATE RANGE
-- PURPOSE: Find the earliest and latest appointment dates

SELECT 
MIN(appointment_date) AS earliest_date,
MAX(appointment_date) AS latest_date
FROM appointments;

-- QUERY: PATIENT GENDER DISTRIBUTION
-- PURPOSE: Count male and female patients

SELECT
gender,
COUNT(*) AS total_patients
FROM patients
GROUP BY gender;

-- QUERY: PATIENTS BY CITY
-- PURPOSE: Count patients from each city

SELECT
city,
COUNT(*) AS total_patients
FROM patients
GROUP BY city
ORDER BY total_patients DESC;

-- QUERY: APPOINTMENTS BY DOCTOR
-- PURPOSE: Count appointments handled by each doctor

SELECT
d.doctor_name,
COUNT(a.appointment_id) AS total_appointments
FROM doctors AS d
INNER JOIN appointments AS a
ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.doctor_name;

-- APPOINTMENTS BY DEPARTMENT

SELECT dep.department_name,
COUNT(a.appointment_id) AS total_appointments
FROM departments AS dep
INNER JOIN doctors AS d
ON dep.department_id = d.department_id
INNER JOIN appointments AS a
ON d.doctor_id = a.doctor_id
GROUP BY dep.department_id, dep.department_name
ORDER BY total_appointments DESC;

-- QUERY: DOCTORS BY DEPARTMENT
-- PURPOSE: Count doctors in each department

SELECT dep.department_name,
COUNT(d.doctor_id) AS total_doctors
FROM departments AS dep
LEFT JOIN doctors AS d
ON dep.department_id = d.department_id
GROUP BY dep.department_id, dep.department_name
ORDER BY total_doctors DESC;

-- CHECK MISSING VALUES IN DEPARTMENTS

SELECT
COUNT(*) AS total_records,
SUM(department_name IS NULL) AS missing_names,
SUM(location IS NULL) AS missing_locations
FROM departments;

SELECT * FROM departments
WHERE location IS NULL;

-- QUERY: HANDLE MISSING VALUES IN DEPARTMENTS
-- PURPOSE: Display 'Not Available' instead of NULL values

UPDATE departments
SET location = 'Not Available'
WHERE department_id = 8
AND location Is NULL;

-- CHECK MISSING VALUES IN DOCTORS

SELECT
COUNT(*) AS total_records,
SUM(gender IS NULL) AS missing_genders,
SUM(specialization IS NULL) AS missing_specializations,
SUM(department_id IS NULL) AS missing_department_ids,
SUM(consultation_fee IS NULL) AS missing_fees
FROM doctors;

SELECT * FROM doctors
WHERE consultation_fee IS NULL;

-- QUERY: HANDLE MISSING VALUES DOCTORS
-- PURPOSE: Display 'Not Available' instead of NULL values

SELECT doctor_id, doctor_name,
COALESCE(CAST(consultation_fee AS CHAR), 'Not Available')
AS consultation_fee
FROM doctors;

-- QUERY: CHECK MISSING VALUES IN PATIENTS
-- PURPOSE: Identify NULL values in patient details

SELECT
COUNT(*) AS total_records,
SUM(gender IS NULL) AS missing_genders,
SUM(date_of_birth IS NULL) AS missing_dob,
SUM(phone IS NULL) AS missing_phones,
SUM(city IS NULL) AS missing_cities,
SUM(registration_date IS NULL) AS missing_registration_dates
FROM patients;

SELECT * FROM patients
WHERE city IS NULL;

-- QUERY: MANAGE MISSING VALUES IN PATIENTS
-- PURPOSE: Display 'Not Available' for missing city values

SELECT patient_id, patient_name,
COALESCE(city, 'Not Available') AS city
FROM patients;

-- QUERY: DISPLAY NOT AVAILABLE VALUES
-- PURPOSE: Display missing values from three tables

SELECT 'patients' AS table_name,
patient_id AS record_id,
'city' AS column_name,
COALESCE(city, 'Not Available') AS missing_value
FROM patients
WHERE city = 'Not Available'
UNION ALL
SELECT 'departments', department_id, 'location',
COALESCE(location, 'Not Available')
FROM departments
WHERE location = 'Not Available'
UNION ALL
SELECT 'doctors', doctor_id, 'consultation_fee',
COALESCE(CAST(consultation_fee AS CHAR), 'Not Available')
FROM doctors
WHERE consultation_fee IS NULL;

-- CHECK MISSING VALUES IN APPOINTMENTS

SELECT
COUNT(*) AS total_records,
SUM(appointment_time IS NULL) AS missing_times,
SUM(appointment_status IS NULL) AS missing_status
FROM appointments;

-- CHECK MISSING VALUES IN MEDICAL_RECORDS

SELECT 
COUNT(*) AS total_records,
SUM(doctor_id IS NULL) AS missing_doctors,
SUM(diagnosis IS NULL) AS missing_diagnoses,
SUM(treatment IS NULL) AS missing_treatments,
SUM(record_date IS NULL) AS missing_dates
FROM medical_records;

-- CHECK MISSING VALUES IN PRESCRIPTIONS

SELECT
COUNT(*) AS total_records,
SUM(dosage IS NULL) AS missing_dosage,
SUM(duration_days IS NULL) AS missing_duration,
SUM(prescribed_date IS NULL) AS missing_dates
FROM prescriptions;

-- CHECK MISSING VALUES IN BILLING

SELECT
COUNT(*) AS total_records,
SUM(bill_date IS NULL) AS missing_dates,
SUM(payment_status IS NULL) AS missing_status,
SUM(payment_method IS NULL) AS missing_methods
FROM billing;
 
-- QUERY: MISSING VALUE CHECK
-- PURPOSE: Count missing values in selected columns

SELECT 'departments' AS table_name,
'location' AS column_name,
COUNT(*) AS missing_values
FROM departments
WHERE location IS NULL
UNION ALL
SELECT 'doctors', 'consultation_fee',
COUNT(*) FROM doctors
WHERE consultation_fee IS NULL
UNION ALL
SELECT 'patients', 'city',
COUNT(*) FROM patients
WHERE city IS NULL;

-- QUERY: CHECK DUPLICATE DEPARTMENTS
-- PURPOSE: Identify duplicate department details

SELECT department_name, location,
COUNT(*) AS duplicate_count
FROM departments
GROUP BY department_name, location
HAVING COUNT(*) > 1;

-- QUERY: CHECK DUPLICATE PATIENT RECORDS
-- PURPOSE: Identify patients with duplicate details

SELECT patient_name, phone, 
date_of_birth,
COUNT(*) AS duplicate_count
FROM patients
GROUP BY patient_name, phone, date_of_birth
HAVING COUNT(*) > 1;

-- QUERY: CHECK DUPLICATE DOCTOR RECORDS
-- PURPOSE: Identify doctors with duplicate details

SELECT doctor_name, specialization, 
department_id,
COUNT(*) AS duplicate_count
FROM doctors
GROUP BY doctor_name, specialization, department_id
HAVING COUNT(*) > 1;

-- QUERY: CHECK DUPLICATE APPOINTMENTS
-- PURPOSE: Identify appointments with duplicate details

SELECT patient_id, doctor_id, 
appointment_date, appointment_time,
COUNT(*) AS duplicate_count
FROM appointments
GROUP BY patient_id, doctor_id, 
appointment_date, appointment_time
HAVING COUNT(*) > 1;

-- QUERY: CHECK DUPLICATE MEDICAL RECORDS
-- PURPOSE: Identify duplicate medical records

SELECT
patient_id, doctor_id, 
diagnosis, record_date,
COUNT(*) AS duplicate_count
FROM medical_records
GROUP BY patient_id, doctor_id,
diagnosis, record_date
HAVING COUNT(*) > 1;

-- QUERY: CHECK DUPLICATE PRESCRIPTIONS
-- PURPOSE: Identify prescriptions with duplicate details

SELECT patient_id, doctor_id, 
medicine_name, prescribed_date,
COUNT(*) AS duplicate_count
FROM prescriptions
GROUP BY patient_id, doctor_id, 
medicine_name, prescribed_date
HAVING COUNT(*) > 1;

-- QUERY: CHECK DUPLICATE BILLING RECORDS
-- PURPOSE: Identify duplicate billing details

SELECT patient_id, appointment_id, 
bill_date, total_amount,
COUNT(*) AS duplicate_count
FROM billing
GROUP BY patient_id, appointment_id, 
bill_date, total_amount
HAVING COUNT(*) > 1;

-- QUERY: DUPLICATE RECORDS VERIFICATION
-- PURPOSE: Verify duplicate records in all seven tables

SELECT 'departments' AS table_name, COUNT(*) AS duplicate_groups
FROM (
SELECT department_name, location
FROM departments
GROUP BY department_name, location
HAVING COUNT(*) > 1
) AS d
UNION ALL
SELECT 'doctors', COUNT(*)
FROM (
SELECT doctor_name, specialization, department_id
FROM doctors
GROUP BY doctor_name, specialization, department_id
HAVING COUNT(*) > 1
) AS d
UNION ALL
SELECT 'patients', COUNT(*)
FROM (
SELECT patient_name, gender, date_of_birth, phone
FROM patients
GROUP BY patient_name, gender, date_of_birth, phone
HAVING COUNT(*) > 1
) AS d
UNION ALL
SELECT 'appointments', COUNT(*)
FROM (
SELECT patient_id, doctor_id, appointment_date, appointment_time
FROM appointments
GROUP BY patient_id, doctor_id, appointment_date, appointment_time
HAVING COUNT(*) > 1
) AS d
UNION ALL
SELECT 'medical_records', COUNT(*)
FROM (
SELECT patient_id, doctor_id, diagnosis, record_date
FROM medical_records
GROUP BY patient_id, doctor_id, diagnosis, record_date
HAVING COUNT(*) > 1
) AS d
UNION ALL
SELECT 'prescriptions', COUNT(*)
FROM (
SELECT patient_id, doctor_id, medicine_name, prescribed_date
FROM prescriptions
GROUP BY patient_id, doctor_id, medicine_name, prescribed_date
HAVING COUNT(*) > 1
) AS d
UNION ALL
SELECT 'billing', COUNT(*)
FROM (
SELECT patient_id, appointment_id, bill_date, total_amount
FROM billing
GROUP BY patient_id, appointment_id, bill_date, total_amount
HAVING COUNT(*) > 1
) AS d;

-- QUERY: CHECK PAYMENT STATUS VALUES
-- PURPOSE: Identify unexpected payment statuses

SELECT DISTINCT payment_status
FROM billing;

-- QUERY: CHECK PAYMENT METHOD VALUES
-- PURPOSE: Identify unexpected payment methods

SELECT DISTINCT payment_method
FROM billing;

-- QUERY: CHECK GENDER VALUES
-- PURPOSE: Identify unexpected gender values

SELECT DISTINCT gender
FROM patients;

-- QUERY: CHECK PHONE NUMBER LENGTH
-- PURPOSE: Identify phone numbers that are not 10 digits

SELECT * FROM patients
WHERE LENGTH(phone) <> 10;

-- QUERY: CHECK INVALID DATE OF BIRTH
-- PURPOSE: Identify patients with future birth dates

SELECT * FROM patients
WHERE date_of_birth > CURDATE();

-- QUERY: CHECK INVALID CONSULTATION FEES
-- PURPOSE: Identify negative consultation fees

SELECT * FROM doctors
WHERE consultation_fee < 0;

SELECT COUNT(*) AS negative_fee_records
FROM doctors
WHERE consultation_fee < 0;

-- QUERY: CHECK INVALID APPOINTMENT DATES
-- PURPOSE: Identify appointments with dates before 2026

SELECT * FROM appointments
WHERE appointment_date < '2026-01-01';

-- QUERY: CHECK INVALID APPOINTMENT DATES
-- PURPOSE: Identify appointments with invalid dates

SELECT COUNT(*) AS invalid_date_records
FROM appointments
WHERE appointment_date IS NULL;

-- QUERY: CHECK FUTURE APPOINTMENT DATES
-- PURPOSE: Identify appointments scheduled after today's date

SELECT * FROM appointments
WHERE appointment_date > CURDATE();

-- QUERY: CHECK INVALID APPOINTMENT STATUS
-- PURPOSE: Identify unexpected status values

SELECT * FROM appointments
WHERE appointment_status NOT IN
('Completed', 'Pending', 'Cancelled');

-- QUERY: CHECK INVALID PRESCRIPTION DURATION
-- PURPOSE: Identify zero or negative durations

SELECT * FROM prescriptions
WHERE duration_days <= 0;

-- QUERY: CHECK INVALID REGISTRATION DATES
-- PURPOSE: Identify registration dates before the patient's date of birth

SELECT * FROM patients
WHERE registration_date < date_of_birth;

-- QUERY: PATIENT GENDER DISTRIBUTION
-- PURPOSE: Count male and female patients

SELECT gender, 
COUNT(*) AS total_patients
FROM patients
GROUP BY gender;

-- QUERY: REPEAT PATIENTS
-- PURPOSE: Find patients with more than one appointment

SELECT patient_id,
COUNT(*) AS total_appointments
FROM appointments
GROUP BY patient_id
HAVING COUNT(*) > 1;

-- QUERY: PATIENTS WITH MOST APPOINTMENTS
-- PURPOSE: Find all patients having the highest appointment count

SELECT
patient_id,
COUNT(*) AS total_appointments
FROM appointments
GROUP BY patient_id
HAVING COUNT(*) = (
SELECT MAX(appointment_count)
FROM (
SELECT COUNT(*) AS appointment_count
FROM appointments
GROUP BY patient_id
) AS patient_counts
);

-- PATIENTS WITHOUT APPOINTMENTS 

SELECT
p.patient_id,
p.patient_name
FROM patients p
LEFT JOIN appointments a
ON p.patient_id = a.patient_id
WHERE a.appointment_id IS NULL;

-- QUERY: UPDATE MISSING CITY
-- PURPOSE: Replace NULL with Not Available

UPDATE patients
SET city = 'Not Available'
WHERE patient_id = 15
AND city IS NULL;

SELECT * from patients 
WHERE city IS NULL;

-- QUERY: PATIENTS BY CITY
-- PURPOSE: Count patients from each city

SELECT city,
COUNT(*) AS total_patients
FROM patients
GROUP BY city;
-
-- QUERY: MONTHLY PATIENT REGISTRATIONS
-- PURPOSE: Count new patient registrations month by month

SELECT
MONTHNAME(registration_date) AS month_name,
COUNT(*) AS total_patients
FROM patients
GROUP BY MONTH(registration_date), MONTHNAME(registration_date)
ORDER BY MONTH(registration_date);

-- QUERY: APPOINTMENTS BY STATUS
-- PURPOSE: Count appointments by status

SELECT appointment_status,
COUNT(*) AS total_appointments
FROM appointments
GROUP BY appointment_status
ORDER BY total_appointments DESC;

-- QUERY: MONTHLY APPOINTMENT TRENDS
-- PURPOSE: Count appointments month by month

SELECT 
MONTHNAME(appointment_date) AS month_name,
COUNT(*) AS total_appointments
FROM appointments
GROUP BY MONTH(appointment_date), MONTHNAME(appointment_date)
ORDER BY MONTH(appointment_date);

-- QUERY: MOST COMMON DIAGNOSES
-- PURPOSE: Count patients for each diagnosis

SELECT diagnosis,
COUNT(*) AS total_cases
FROM medical_records
GROUP BY diagnosis
ORDER BY total_cases DESC;

-- QUERY: MOST PRESCRIBED MEDICINES
-- PURPOSE: Count prescriptions for each medicine

SELECT medicine_name,
COUNT(*) AS total_prescriptions
FROM prescriptions
GROUP BY medicine_name
ORDER BY total_prescriptions DESC;

-- QUERY: BASIC BILLING SUMMARY
-- PURPOSE: Calculate total, average, highest and lowest billing amounts

SELECT
SUM(total_amount) AS total_billing_amount,
AVG(total_amount) AS average_billing_amount,
MAX(total_amount) AS highest_billing_amount,
MIN(total_amount) AS lowest_billing_amount
FROM billing;

-- QUERY: UNPAID BILLS
-- PURPOSE: Find unpaid bills and their amount

SELECT 
COUNT(*) AS total_unpaid_bills,
SUM(total_amount) AS total_unpaid_amount
FROM billing
WHERE payment_status = 'Unpaid';

-- QUERY: TOP 5 PATIENTS BY BILLING
-- PURPOSE: Find patients with the highest total billing amount

SELECT p.patient_id, p.patient_name,
SUM(b.total_amount) AS total_billing
FROM patients p
JOIN billing b
ON p.patient_id = b.patient_id
GROUP BY p.patient_id, p.patient_name
ORDER BY total_billing DESC
LIMIT 5;

-- QUERY: DOCTORS WITH DEPARTMENT NAMES
-- PURPOSE: Display doctor details along with their department names

SELECT doc.doctor_id, doc.doctor_name, d.department_name,
doc.specialization, doc.consultation_fee
FROM doctors doc
INNER JOIN departments d
ON doc.department_id = d.department_id
ORDER BY doc.doctor_id;

-- QUERY: BILLING AMOUNT BY PAYMENT METHOD
-- PURPOSE: alculate billing amount for each payment method

SELECT payment_method,
SUM(total_amount) AS total_billing_amount
FROM billing
GROUP BY payment_method
ORDER BY total_billing_amount DESC;

-- QUERY: 	BILLING AMOUNT BY PAYMENT STATUS
-- PURPOSE: Group billing by payment status,
-- sort by billing amount and display the top 3 results

SELECT payment_status,
COUNT(*) AS total_bills,
SUM(total_amount) AS total_billing_amount
FROM billing
GROUP BY payment_status
ORDER BY total_billing_amount DESC
LIMIT 3;

-- QUERY: MONTHLY BILLING AMOUNT
-- PURPOSE: Calculate total billing amount month by month

SELECT
MONTHNAME(bill_date) AS month_name,
SUM(total_amount) AS monthly_billing_amount
FROM billing
GROUP BY MONTH(bill_date), MONTHNAME(bill_date)
ORDER BY MONTH(bill_date);

-- QUERY: DOCTOR APPOINTMENT SUMMARY
-- PURPOSE: Count appointments for every doctor including doctors with zero appointments

SELECT d.doctor_name,
COUNT(a.appointment_id) AS total_appointments
FROM doctors d
LEFT JOIN appointments a
ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id , d.doctor_name
ORDER BY total_appointments DESC;

-- QUERY: PATIENTS WITHOUT APPOINTMENTS
-- PURPOSE: Find patients who have never booked an appointment

SELECT p.patient_id, p.patient_name
FROM patients p
LEFT JOIN appointments a
ON p.patient_id = a.patient_id
WHERE a.appointment_id IS NULL;

-- QUERY: 	BILLING AMOUNT BY DEPARTMENT
-- PURPOSE: Calculate total billing amount for each department

SELECT
dep.department_name,
SUM(b.total_amount) AS total_billing_amount
FROM departments dep
JOIN doctors d
ON dep.department_id = d.department_id
JOIN appointments a
ON d.doctor_id = a.doctor_id
JOIN billing b
ON a.appointment_id = b.appointment_id
GROUP BY dep.department_id, dep.department_name
ORDER BY total_billing_amount DESC;

-- QUERY: PATIENTS WITH ABOVE-AVERAGE BILLING
-- PURPOSE: Find patients whose total billing exceeds the average individual bill amount

SELECT
p.patient_name,
SUM(b.total_amount) AS total_billing
FROM patients p
JOIN billing b
ON p.patient_id = b.patient_id
GROUP BY p.patient_id, p.patient_name
HAVING SUM(b.total_amount) > (
SELECT AVG(total_amount)
FROM billing
);

-- QUERY: DOCTOR WITH MAXIMUM APPOINTMENTS
-- PURPOSE: Find doctors having the highest appointment count

SELECT
d.doctor_name,
COUNT(a.appointment_id) AS total_appointments
FROM doctors d
JOIN appointments a
ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id , d.doctor_name
HAVING COUNT(a.appointment_id) = (
SELECT MAX(appointment_count)
FROM (
SELECT COUNT(*) AS appointment_count
FROM appointments
GROUP BY doctor_id
) AS doctor_counts
);

-- QUERY: PATIENT WITH HIGHEST TOTAL BILLING
-- PURPOSE: Find the patient with the highest combined billing amount

SELECT p.patient_name,
SUM(b.total_amount) AS total_billing
FROM patients p
JOIN billing b
ON p.patient_id = b.patient_id
GROUP BY p.patient_id, p.patient_name
HAVING SUM(b.total_amount) = (
SELECT MAX(patient_total)
FROM (
SELECT SUM(total_amount) AS patient_total
FROM billing
GROUP BY patient_id
) AS patient_billing 
);

-- QUERY: DEPARTMENT-WISE BILLING SUMMARY
-- PURPOSE: Group billing by department,
-- sort by billing amount and  display the top 5 departments

SELECT
d.department_name,
SUM(b.total_amount) AS total_billing_amount
FROM billing b
JOIN appointments a
ON b.appointment_id = a.appointment_id
JOIN doctors doc
ON a.doctor_id = doc.doctor_id
JOIN departments d
ON doc.department_id = d.department_id
GROUP BY d.department_name
ORDER BY total_billing_amount DESC
LIMIT 5;

-- QUERY: BILLING SUMMARY USING CTE
-- PURPOSE: Calculate total billing amount for each payment status

WITH billing_summary AS (
SELECT
payment_status,
SUM(total_amount) AS total_billing_amount
FROM billing
GROUP BY payment_status
)
SELECT
payment_status,
total_billing_amount
FROM billing_summary
ORDER BY total_billing_amount DESC;

-- QUERY: PATIENT BILLING SUMMARY USING CTE
-- PURPOSE: Calculate total billing amount for each patient

WITH patient_billing AS (
SELECT patient_id,
SUM(total_amount) AS total_billing_amount
FROM billing
GROUP BY patient_id
)
SELECT p.patient_name,
pb.total_billing_amount
FROM patient_billing pb
JOIN patients p
ON pb.patient_id = p.patient_id
ORDER BY pb.total_billing_amount DESC;

-- QUERY: MONTHLY BILLING AMOUNT USING CTE
-- PURPOSE: Calculate total billing amount for each month

WITH monthly_billing AS (
SELECT
MONTHNAME(bill_date) AS month_name,
SUM(total_amount) AS total_billing_amount
FROM billing
GROUP BY MONTH(bill_date), MONTHNAME(bill_date)
)
SELECT month_name, total_billing_amount
FROM monthly_billing;

-- QUERY: PATIENT BILLING USING CTE
-- PURPOSE: Find patients with billing above ₹3,000

WITH patient_billing AS (
SELECT
patient_id,
SUM(total_amount) AS total_billing
FROM billing
GROUP BY patient_id
)
SELECT *
FROM patient_billing
WHERE total_billing > 3000;

-- QUERY: NUMBER EACH APPOINTMENT
-- PURPOSE: Assign a row number to appointments

SELECT 
appointment_id, patient_id, appointment_date,
ROW_NUMBER() OVER(
ORDER BY appointment_date
) AS row_num
FROM appointments;

-- QUERY: NUMBER APPOINTMENTS BY PATIENT
-- PURPOSE: Assign row numbers separately for each patient

SELECT 
patient_id, appointment_id, appointment_date,
ROW_NUMBER() OVER(
PARTITION BY patient_id
ORDER BY appointment_date
) AS row_num
FROM appointments;

-- QUERY: RANK DOCTORS BY APPOINTMENTS
-- PURPOSE: Rank doctors based on appointment count

SELECT
doctor_id,
COUNT(*) AS total_appointments,
RANK() OVER(
ORDER BY COUNT(*) DESC
) AS doctor_rank
FROM appointments
GROUP BY doctor_id;

-- QUERY: RANK PATIENTS BY TOTAL BILLING
-- PURPOSE: Rank patients based on their total billing amount

SELECT p.patient_id, p.patient_name,
SUM(b.total_amount) AS total_billing_amount,
RANK() OVER (
ORDER BY SUM(b.total_amount) DESC
) AS billing_rank
FROM billing b
JOIN patients p
ON b.patient_id = p.patient_id
GROUP BY p.patient_id, p.patient_name
ORDER BY billing_rank;

-- QUERY: PREVIOUS APPOINTMENT DATE
-- PURPOSE: Compare current and previous appointment dates for each patient

SELECT 
patient_id,
appointment_date,
LAG(appointment_date) OVER(
PARTITION BY patient_id
ORDER BY appointment_date
) AS previous_date
FROM appointments;

-- QUERY: NEXT APPOINTMENT DATE
-- PURPOSE: Find the next appointment date for each patient

SELECT 
patient_id, appointment_date,
LEAD(appointment_date) OVER(
PARTITION BY patient_id
ORDER BY appointment_date
) AS next_date
FROM appointments;

SELECT 'departments' AS table_name, 
COUNT(*) AS total_records FROM departments
UNION ALL SELECT 'doctors', COUNT(*) FROM doctors
UNION ALL SELECT 'patients', COUNT(*) FROM patients
UNION ALL SELECT 'appointments', COUNT(*) FROM appointments
UNION ALL SELECT 'medical_records', COUNT(*) FROM medical_records
UNION ALL SELECT 'prescriptions', COUNT(*) FROM prescriptions
UNION ALL SELECT 'billing', COUNT(*) FROM billing;



