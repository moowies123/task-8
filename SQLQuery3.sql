CREATE DATABASE PrescriptionSystem
GO 
use PrescriptionSystem
go 

CREATE TABLE Doctor
(
DoctorID INT IDENTITY PRIMARY KEY,
Name VARCHAR(100),
Email VARCHAR(100),
Phone VARCHAR(20),
Specialty VARCHAR(100),
YearsExperience INT
)

CREATE TABLE PharmaceuticalCompany
(
CompanyID INT identity PRIMARY KEY,
Name VARCHAR(100),
Address VARCHAR(200),
Phone VARCHAR(20)
)

CREATE TABLE Drug
(
DrugID INT PRIMARY KEY,
TradeName VARCHAR(100),
Strength VARCHAR(50),
CompanyID INT,
CONSTRAINT FK_Drug_Company
FOREIGN KEY (CompanyID)
REFERENCES PharmaceuticalCompany(CompanyID)
ON DELETE CASCADE
)

CREATE TABLE Patient
(
URNumber INT PRIMARY KEY,
Name VARCHAR(100),
Address VARCHAR(200),
Age INT,
Email VARCHAR(100),
Phone VARCHAR(20),
MedicareCardNo VARCHAR(50),
DoctorID INT,
CONSTRAINT FK_Patient_Doctor
FOREIGN KEY (DoctorID)
REFERENCES Doctor(DoctorID)
)

CREATE TABLE Prescription
(
PrescriptionID INT PRIMARY KEY,
PrescriptionDate DATE,
Quantity INT,
PatientID INT,
DoctorID INT,
DrugID INT,
CONSTRAINT FK_Prescription_Patient
FOREIGN KEY (PatientID)
REFERENCES Patient(URNumber),
CONSTRAINT FK_Prescription_Doctor
FOREIGN KEY (DoctorID)
REFERENCES Doctor(DoctorID),
CONSTRAINT FK_Prescription_Drug
FOREIGN KEY (DrugID)
REFERENCES Drug(DrugID)
)
 --1-SELECT
select * from Doctor
--2-ORDER BY
select * from Patient 
order by age asc
--3- OFFSET FETCh
select * from Patient 
order by URNumber 
offset 4 rows 
fetch next 10 rows only
--4- TOP
SELECT TOP (5) *
FROM Doctor;
--5-DISTINCT
SELECT DISTINCT Address
FROM Patient;
--6- WHERE
SELECT *
FROM Patient
WHERE Age = 25;
--7- NULL
SELECT * FROM Patient
WHERE Email IS NULL;
--8--AND
SELECT *
FROM Doctor
WHERE YearsExperience > 5
AND Specialty = 'Cardiology';
--9- IN
SELECT *
FROM Doctor
WHERE Specialty IN ('Dermatology','Oncology');

--10-BETWEEN
SELECT *
FROM Patient
WHERE Age BETWEEN 18 AND 30;
--11- LIKE
SELECT *
FROM Doctor
WHERE Name LIKE 'Dr.%';
--12- Column & Table Alias
SELECT
Name AS DoctorName,
Email AS DoctorEmail
FROM Doctor;
--13-JOIN
SELECT
P.PrescriptionID,
Pa.Name,
P.PrescriptionDate,
P.Quantity
FROM Prescription P
INNER JOIN Patient Pa
ON P.PatientID = Pa.URNumber;
--14-GROUP BY
SELECT
Address,
COUNT(*) AS NumberOfPatients
FROM Patient
GROUP BY Address;
--15-HAVING
SELECT
Address,
COUNT(*) AS NumberOfPatients
FROM Patient
GROUP BY Address
HAVING COUNT(*) > 3;
--16-EXISTS
SELECT *
FROM Patient Pa
WHERE EXISTS
(
    SELECT *
    FROM Prescription Pr
    WHERE Pr.PatientID = Pa.URNumber
)
--17--UNION
SELECT Name
FROM Doctor

UNION

SELECT Name
FROM Patient;
--18-Insert 
INSERT INTO Doctor
(Name, Email, Phone, Specialty, YearsExperience)
VALUES
('Dr. Ahmed','ahmed@gmail.com','01012345678','Cardiology',10);
--19-Insert Multiple Patients
INSERT INTO Patient
VALUES
(1,'Ali','Cairo',25,'ali@gmail.com','01011111111','MC001',1),
(2,'Mohamed','Giza',30,'mohamed@gmail.com','01022222222','MC002',1),
(3,'Sara','Alex',24,'sara@gmail.com','01033333333','MC003',1)
 (4,'ahmed','doki',29,'ahmed@gmail.com','010444778980','MC003',2)
--20-Update
UPDATE Doctor
SET Phone='01155555555'
WHERE DoctorID=1
--21UPDATE JOIN
UPDATE Pa
SET Address='Cairo'
FROM Patient Pa
JOIN Prescription Pr
ON Pa.URNumber=Pr.URNumber
WHERE Pr.DoctorID=1
--22-DELETE
DELETE FROM Patient
WHERE URNumber=3
--23-Transaction
BEGIN TRANSACTION;

BEGIN TRY

INSERT INTO Doctor
VALUES
('Dr. Omar','omar@gmail.com','01099999999','Dermatology',9)

INSERT INTO Patient
VALUES
(5,'Khaled','Mansoura',27,'khaled@gmail.com','01077777777','MC005',1)

COMMIT TRANSACTION;

END TRY

BEGIN CATCH

ROLLBACK TRANSACTION;

PRINT 'Transaction Failed'

END CATCH
