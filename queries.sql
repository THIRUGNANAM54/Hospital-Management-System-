select * from patients;
select * from doctors;
select * from appointments;
select * from Medications;
select * from bills;
select * from Prescriptions;


-- Beginner Level Queries

-- 1. List all patients with their name, age, gender, and phone number.
SELECT  PatientID ,PatientName, Age, Gender, PhoneNumber,City,Address
FROM Patients;

-- 2. List all doctors with their name and specialization
SELECT DoctorName, Specialization
FROM Doctors;

-- 3. Show all appointments scheduled for today.
SELECT *
FROM Appointments
WHERE AppointmentDate = CURDATE();

-- 4. Find the total number of patients in the system
SELECT COUNT(*) AS TotalPatients
FROM Patients;

-- 5. Find the total number of doctors in the hospital
SELECT COUNT(*) AS TotalDoctors
FROM Doctors;

-- 6. List all bills with status 'Paid'
SELECT *
FROM Bills
WHERE Status = 'Paid';

-- 7. List all bills with status 'Unpaid'
SELECT *
FROM Bills
WHERE Status = 'Unpaid';

-- 8. Display all medications prescribed to patient named 'Amit'.
SELECT m.MedicationName
FROM Prescriptions p
JOIN Patients pt ON p.PatientID = pt.PatientID
JOIN Medications m ON p.MedicationID = m.MedicationID
WHERE pt.PatientName = 'Amit';

-- 9. Retrieve the details of doctors who specialize in 'Orthopedics'
SELECT *
FROM Doctors
WHERE Specialization = 'Orthopedics';

-- 10. List the names of patients older than 60
SELECT PatientName
FROM Patients
WHERE Age > 60;

-- 11. Show all appointments for doctor named 'Dr. Sharma'
SELECT a.*
FROM Appointments a
JOIN Doctors d ON a.DoctorID = d.DoctorID
WHERE d.DoctorName = 'Dr. Sharma';

-- 12. Show the phone numbers of patients who had appointments in the last 7 days.
SELECT DISTINCT p.PhoneNumber
FROM Patients p
JOIN Appointments a
ON p.PatientID = a.PatientID
WHERE a.AppointmentDate >= CURDATE() - INTERVAL 7 DAY;

-- 13. Find all appointments that were cancelled
SELECT *
FROM Appointments
WHERE Status = 'Cancelled';

-- 14. Show all unique specializations available in the hospital.
SELECT DISTINCT Specialization
FROM Doctors;

-- 15. List patients who live in a specific city (e.g., 'Mumbai').
SELECT *
FROM Patients
WHERE City = 'Mumbai';

-- Intermediate Level Queries

-- 16. Count the number of appointments each doctor has had
SELECT DoctorID, COUNT(*) AS AppointmentCount
FROM Appointments
GROUP BY DoctorID;

-- 17. Find the number of appointments made by each patient
SELECT PatientID, COUNT(*) AS AppointmentCount
FROM Appointments
GROUP BY PatientID;

-- 18. Calculate the total amount billed to each patient
SELECT PatientID, SUM(Amount) AS TotalBill
FROM Bills
GROUP BY PatientID;

-- 19. List all doctors who have more than 5 appointments.
SELECT DoctorID, COUNT(*) AS TotalAppointments
FROM Appointments
GROUP BY DoctorID
HAVING COUNT(*) > 5;

-- 20. Show the patients who have been prescribed more than 2 medications
SELECT PatientID, COUNT(*) AS MedicationCount
FROM Prescriptions
GROUP BY PatientID
HAVING COUNT(*) > 2;

-- 21. Retrieve the latest appointment for each patient
SELECT PatientID, MAX(AppointmentDate) AS LatestAppointment
FROM Appointments
GROUP BY PatientID;

-- 22. Display patients who have unpaid bills greater than Rs.10,000
SELECT *
FROM Bills
WHERE Status='Unpaid'
AND Amount>10000;

-- 23. List patients who have had appointments with more than one doctor
SELECT PatientID
FROM Appointments
GROUP BY PatientID
HAVING COUNT(DISTINCT DoctorID)>1;

-- 24. Show all patients who don't have any upcoming appointments.
SELECT *
FROM Patients
WHERE PatientID NOT IN (
SELECT PatientID
FROM Appointments
WHERE AppointmentDate>=CURDATE());

-- 25. Find the total revenue generated in the current month.
SELECT SUM(Amount) AS MonthlyRevenue
FROM Bills
WHERE MONTH(BillDate)=MONTH(CURDATE())
AND YEAR(BillDate)=YEAR(CURDATE());

-- 26. Show the number of medications prescribed to each patient
SELECT PatientID, COUNT(*) AS MedicationCount
FROM Prescriptions
GROUP BY PatientID;

-- 27. List all patients who were treated by doctors specialized in 'Dermatology'
SELECT DISTINCT p.PatientName
FROM Patients p
JOIN Appointments a ON p.PatientID=a.PatientID
JOIN Doctors d ON a.DoctorID=d.DoctorID
WHERE d.Specialization='Dermatology';

-- 28. Show appointments grouped by their status (Scheduled, Completed, Cancelled)
SELECT Status, COUNT(*) AS Total
FROM Appointments
GROUP BY Status;

-- 29. Display the average bill amount for each patient
SELECT PatientID, AVG(Amount) AS AverageBill
FROM Bills
GROUP BY PatientID;

-- 30. Find doctors who have not had any appointments in the past 30 days.
SELECT d.*
FROM Doctors d
LEFT JOIN Appointments a
ON d.DoctorID=a.DoctorID
AND a.AppointmentDate>=CURDATE()-INTERVAL 30 DAY
WHERE a.DoctorID IS NULL;

 -- Advanced Level Queries

-- 31. Find the top 3 doctors with the most completed appointments
SELECT d.DoctorName, COUNT(*) AS CompletedAppointments
FROM Appointments a
JOIN Doctors d
ON a.DoctorID=d.DoctorID
WHERE a.Status='Completed'
GROUP BY d.DoctorID
ORDER BY CompletedAppointments DESC
LIMIT 3;

-- 32. List patients who have visited doctors of more than one specialization
SELECT p.PatientName
FROM Patients p
JOIN Appointments a ON p.PatientID=a.PatientID
JOIN Doctors d ON a.DoctorID=d.DoctorID
GROUP BY p.PatientID
HAVING COUNT(DISTINCT d.Specialization)>1;

-- 33. Generate a monthly report of total billed and paid amounts.
SELECT MONTH(BillDate) AS Month,
SUM(Amount) AS TotalBilled,
SUM(CASE WHEN Status='Paid' THEN Amount ELSE 0 END) AS TotalPaid
FROM Bills
GROUP BY MONTH(BillDate);

-- 34. Identify patients who have never had an appointment
SELECT *
FROM Patients
WHERE PatientID NOT IN
(SELECT PatientID FROM Appointments);

-- 35. Identify patients who have never been prescribed any medication.
SELECT *
FROM Patients
WHERE PatientID NOT IN
(SELECT PatientID FROM Prescriptions);

-- 36. Show patients with total unpaid bills exceeding Rs.50,000
SELECT PatientID,
SUM(Amount) AS TotalUnpaid
FROM Bills
WHERE Status='Unpaid'
GROUP BY PatientID
HAVING SUM(Amount)>50000;

-- 37. Display the doctor who has treated the most unique patients.
SELECT d.DoctorName,
COUNT(DISTINCT a.PatientID) AS UniquePatients
FROM Doctors d
JOIN Appointments a
ON d.DoctorID=a.DoctorID
GROUP BY d.DoctorID
ORDER BY UniquePatients DESC
LIMIT 1;

-- 38. List patients who had appointments on consecutive days
SELECT DISTINCT a1.PatientID
FROM Appointments a1
JOIN Appointments a2
ON a1.PatientID=a2.PatientID
AND DATEDIFF(a2.AppointmentDate,a1.AppointmentDate)=1;

-- 39. For each doctor, list their name and the number of unique patients they've treated.
SELECT d.DoctorName,
COUNT(DISTINCT a.PatientID) AS UniquePatients
FROM Doctors d
LEFT JOIN Appointments a
ON d.DoctorID=a.DoctorID
GROUP BY d.DoctorID;

-- 40. Display a report of patients, their total number of appointments, total bill amount, and number of medications prescribed

SELECT
p.PatientName,
COUNT(DISTINCT a.AppointmentID) AS TotalAppointments,
COALESCE(SUM(b.Amount),0) AS TotalBill,
COUNT(DISTINCT pr.PrescriptionID) AS TotalMedications
FROM Patients p
LEFT JOIN Appointments a
ON p.PatientID=a.PatientID
LEFT JOIN Bills b
ON p.PatientID=b.PatientID
LEFT JOIN Prescriptions pr
ON p.PatientID=pr.PatientID
GROUP BY p.PatientID, p.PatientName;