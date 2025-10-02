create database Prescription
go
use Prescription
go
create table Doctor(
Docotr_id int identity primary key,
name varchar(50),
phone char(11),
email varchar(50),
ex_year int,
specialty varchar(15)
)
go
create table Patient(
UR_id int identity primary key,
name varchar(50),
age int,
address varchar(100),
phone char(11),
email varchar(50),
cardnumber int ,
D_id int references Doctor(Docotr_id)
)
go
create table Drug (
id int identity primary key,
trade_name varchar(50),
streght varchar(20)
)
go
create table Company(
id int identity primary key ,
name varchar(50),
address varchar(50),
Phone_number char(11)
)
go
Create Table Prescription(
id int identity primary key,
Quantity int,
date Datetime
)
go
Create Table Patient_Doctor(
P_id int references Patient (UR_id),
D_id int references Doctor (Docotr_id)
)
go
Create table Doctor_Prescription(
Doc_id int references Doctor (Docotr_id),
Prescription_id int references Prescription (id)
)
go 
create table Drug_Company (
Drug_id int references Drug (id),
Company_id int references Company (id)
)
go
Create table Patient_Doctor_Prescription
(
Doctor_id int references Doctor (Docotr_id),
Prescription_id int references Prescription (id),
Patient_id int references Patient (UR_id)
)
go 
Create table Patient_Doctor_Drug
(
Patient_id int references Patient (UR_id),
Drug_id int references Drug (id),
Doctor_id int references Doctor (Docotr_id)
)
------------------------------------------------------------------------------------------------
--===================================DML========================================================
SELECT * FROM Doctor;


SELECT * FROM Patient
ORDER BY age ASC;

SELECT * FROM Patient
ORDER BY UR_id
OFFSET 4 ROWS FETCH NEXT 10 ROWS ONLY;

SELECT TOP 5 * FROM Doctor;

SELECT DISTINCT address FROM Patient;

SELECT * FROM Patient
WHERE age = 25;

SELECT * FROM Patient
WHERE email IS NULL;

SELECT * FROM Doctor
WHERE ex_year > 5 AND specialty = 'Cardiology';

SELECT * FROM Doctor
WHERE specialty IN ('Dermatology', 'Oncology');


SELECT * FROM Patient
WHERE age BETWEEN 18 AND 30;

SELECT * FROM Doctor
WHERE name LIKE 'Dr.%';

SELECT D.name AS DoctorName, D.email AS DoctorEmail
FROM Doctor D;

SELECT P.id, Pa.name AS PatientName
FROM Prescription P
JOIN Patient_Doctor_Prescription PDP ON P.id = PDP.Prescription_id
JOIN Patient Pa ON PDP.Patient_id = Pa.UR_id;

SELECT address AS City, COUNT(*) AS PatientCount
FROM Patient
GROUP BY address;

SELECT address AS City, COUNT(*) AS PatientCount
FROM Patient
GROUP BY address
HAVING COUNT(*) > 3;


SELECT address, age, COUNT(*) AS PatientCount
FROM Patient
GROUP BY GROUPING SETS ((address), (age));


SELECT address, age, COUNT(*) AS PatientCount
FROM Patient
GROUP BY CUBE (address, age);

SELECT address, COUNT(*) AS PatientCount
FROM Patient
GROUP BY ROLLUP (address);

SELECT * FROM Patient Pa
WHERE EXISTS (
    SELECT 1 FROM Patient_Doctor_Prescription PDP
    WHERE PDP.Patient_id = Pa.UR_id
);

SELECT name FROM Doctor
UNION
SELECT name FROM Patient;

WITH PatientDoctor AS (
    SELECT Pa.name AS PatientName, D.name AS DoctorName
    FROM Patient_Doctor PD
    JOIN Patient Pa ON PD.P_id = Pa.UR_id
    JOIN Doctor D ON PD.D_id = D.Docotr_id
)
SELECT * FROM PatientDoctor;


INSERT INTO Doctor (name, phone, email, ex_year, specialty)
VALUES ('Dr. Ali Hassan', '01012345678', 'dr.ali@example.com', 10, 'Cardio');


INSERT INTO Patient (name, age, address, phone, email, cardnumber, D_id)
VALUES 
('Ahmed Mohamed', 30, 'Cairo', '01111111111', 'ahmed@example.com', 12345, 1),
('Sara Ali', 25, 'Alexandria', '01222222222', 'sara@example.com', 67890, 2),
('Omar Khaled', 28, 'Giza', '01033333333', NULL, 54321, 1);


UPDATE Doctor
SET phone = '01099999999'
WHERE Docotr_id = 1;


UPDATE P
SET P.address = 'Cairo'
FROM Patient P
JOIN Patient_Doctor_Prescription PDP ON P.UR_id = PDP.Patient_id
JOIN Doctor D ON PDP.Doctor_id = D.Docotr_id
WHERE D.name = 'Dr. Ali Hassan';


DELETE FROM Patient
WHERE UR_id = 1;


BEGIN TRANSACTION;

INSERT INTO Doctor (name, phone, email, ex_year, specialty)
VALUES ('Dr. Mona Youssef', '01044444444', 'mona@example.com', 8, 'Doctor');

INSERT INTO Patient (name, age, address, phone, email, cardnumber, D_id)
VALUES ('Youssef Tarek', 35, 'Mansoura', '01155555555', 'youssef@example.com', 98765);

IF @@ERROR <> 0
    ROLLBACK TRANSACTION;
ELSE
    COMMIT TRANSACTION;


CREATE VIEW PatientDoctorInfo AS
SELECT Pa.name AS PatientName, Pa.age, Pa.address, D.name AS DoctorName, D.specialty
FROM Patient Pa
JOIN Doctor D ON Pa.D_id = D.Docotr_id;


CREATE INDEX IX_Patient_Phone
ON Patient (phone);
