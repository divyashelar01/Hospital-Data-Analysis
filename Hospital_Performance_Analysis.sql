CREATE DATABASE Hospital_Analysis;

USE Hospital_Analysis;

SHOW TABLES;
select * from patient;

-- Patient
#Find total number of patients.
SELECT COUNT(*) AS Total_Patients
FROM patient;

#Find patients whose age is greater than 50.
SELECT patient_id, name, age
FROM Patient
WHERE age > 50
ORDER BY age DESC;

#Find male and female patient count.
SELECT gender,
       COUNT(*) AS Total_Patients
FROM Patient
GROUP BY gender;

#Find patients by blood group.
SELECT blood_group,
       COUNT(*) AS Total_Patients
FROM Patient
GROUP BY blood_group
ORDER BY Total_Patients DESC;

#Find average patient age.
SELECT ROUND(AVG(age), 2) AS Average_Age
FROM Patient;

#Find discharged and admitted patients.
SELECT status,
       COUNT(*) AS Total_Patients
FROM Patient
GROUP BY status;

#Find admitted patients.
SELECT ï»¿patient_id, name, status
FROM Patient
WHERE status = 'Admitted';


-- Doctor
#Find total number of doctors.
SELECT COUNT(*) AS Total_Doctors
FROM Doctor;

#Find department-wise doctor count.
SELECT department,
       COUNT(*) AS Total_Doctors
FROM Doctor
GROUP BY department;


-- Appointment
#Find completed appointments.
SELECT *
FROM Appointment
WHERE status = 'Completed';

#Find appointment status-wise count.
SELECT status,
       COUNT(*) AS Total
FROM Appointment
GROUP BY status;

#Find completed and scheduled appointments.
SELECT status,
       COUNT(*) AS Total
FROM Appointment
GROUP BY status;

#Find total appointment fees from completed appointments.
SELECT SUM(CAST(fees AS DECIMAL(10,2)))
       AS Total_Fees
FROM Appointment
WHERE status = 'Completed';

#Find payment method-wise appointments.
SELECT payment_method,
       COUNT(*) AS Total_Appointments
FROM Appointment
WHERE status = 'Completed'
GROUP BY payment_method;


-- Patient_Tests
#Find completed and pending tests.
SELECT status,
       COUNT(*) AS Total_Tests
FROM Patient_Tests
GROUP BY status;

#Find abnormal test results.
SELECT ï»¿patient_test_id,
       patient_id,
       test_id,
       result,
       notes
FROM Patient_Tests
WHERE result = 'Abnormal';

#Find total medical test amount.
SELECT SUM(amount) AS Total_Test_Amount
FROM Patient_Tests;

#Find test-wise patient count.
SELECT test_id,
       COUNT(DISTINCT patient_id) AS Total_Patients
FROM Patient_Tests
GROUP BY test_id
ORDER BY Total_Patients DESC;

#Find total patient tests.
SELECT COUNT(*) AS Total_Tests
FROM Patient_Tests;


-- medicine_patient
#Find total quantity of medicines given to patients.
SELECT SUM(qty) AS Total_Medicine_Quantity
FROM medicine_patient;

#Find total medicine records.
SELECT COUNT(*) AS Total_Records
FROM medicine_patient;


-- Rooms
#Find available rooms.
SELECT ï»¿room_id, room_type, floor, daily_charge
FROM Rooms
WHERE status = 'Available';

#Find occupied rooms.
SELECT ï»¿room_id, room_type, floor
FROM Rooms
WHERE status = 'Occupied';

#Find total number of rooms.
SELECT COUNT(*) AS Total_Rooms
FROM Rooms;


-- Beds
#Find total number of beds.
SELECT COUNT(*) AS Total_Beds
FROM Beds;





