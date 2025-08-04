-- Healthcare Data Analyzed by Prabhat Saini on 4th Aug 2025 
-- This file is GitHub-ready: Created and cleaned healthcare dataset with simple SQL analysis

Use Healthcare_data;

CREATE TABLE hospitals_data (name VARCHAR(100), age INT, gender VARCHAR(10), blood_type VARCHAR(5),
    medical_condition VARCHAR(100), date_of_admission VARCHAR(20), doctor VARCHAR(100), hospital VARCHAR(100),
    insurance VARCHAR(100), billing_amount DECIMAL(10,2), room_number INT, admission_type VARCHAR(50),
    discharge_date VARCHAR(20), medication VARCHAR(100),test_results VARCHAR(50));
SELECT COUNT(*) AS total_rows FROM hospitals_data;
Select* from hospitals_data;

-- Explore Structure: View first 20 rows
Select * from hospitals_data limit 20;

-- Describe column data types:
describe hospitals_data;

-- Check for NULLs per column
Select count(*) from hospitals_data Where name is null or age is Null;

-- Check for duplicates
Select Name, Age, count(*) from Hospitals_data group by Name, age having count(*) > 1;

-- Check distinct values of key columns like Gender, Blood_Type, Medical_Condition, Insurance
select distinct Insurance From hospitals_data;

-- Simple Analysis Total patient count, Gender distribution, Blood type counts, Medical condition frequency
Select Gender, count(*) as Total_Gender_count from hospitals_data group by gender; 
Select Blood_type, count(*) as Total_BloodType_count from hospitals_data group by Blood_type; 
Select Medical_condition, count(*) as MedicalCondition_count from hospitals_data group by medical_condition; 

-- Average age by gender
select gender, avg(age) as Average_age from hospitals_data  group by gender;

-- Checking Distinct value of key column like Gender, blood_type
SELECT DISTINCT gender FROM hospitals_data;
SELECT DISTINCT blood_type FROM hospitals_data;

-- Max/Min billing amount as per gender
select gender, max(billing_amount) as Max_amount from hospitals_data  group by gender;
select gender, Min(billing_amount) as Min_amount from hospitals_data  group by gender;

-- Most common insurance provider
SELECT Insurance, COUNT(*) AS count FROM hospitals_data GROUP BY Insurance ORDER BY count DESC;
-- Most common Doctors
SELECT doctor, COUNT(*) AS patient_count FROM hospitals_data GROUP BY doctor ORDER BY patient_count DESC LIMIT 5;

-- Most used Medications
SELECT medication, COUNT(*) AS times_used FROM hospitals_data GROUP BY medication ORDER BY times_used DESC LIMIT 10;

-- Patients with Highest Billing
Select name, hospital, billing_amount from hospitals_data order by billing_amount limit 10;

-- Create a new column with Age Group: Child, Adult, Senior
Select name, age, case when age <18 then 'Child' when age between 18 and 60 then 'Adult' else 'Senior' End as Age_Group from hospitals_data order by age asc;

-- Patients with Abnormal test results & high billing amount
SELECT * FROM hospitals_data WHERE test_results = 'Abnormal' AND billing_amount > 50000;

-- Final Summary Table

DROP TABLE IF EXISTS hospital_summary;
CREATE TABLE hospital_summary AS
SELECT 
    hospital, 
    COUNT(*) AS total_patients, 
    AVG(billing_amount) AS avg_bill, 
    MAX(billing_amount) AS max_bill
FROM hospitals_data
GROUP BY hospital;

select * from hospital_summary;


