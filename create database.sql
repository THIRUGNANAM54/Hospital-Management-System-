-- Create Database
CREATE DATABASE HospitalManagementSystem;

USE HospitalManagementSystem;


-- Patients Table
CREATE TABLE Patients (
    PatientID INT auto_increment PRIMARY KEY,
    PatientName VARCHAR(100) NOT NULL,
    Age INT,
    Gender VARCHAR(10),
    PhoneNumber VARCHAR(15),
    City VARCHAR(100),
    Address VARCHAR(255)
);

-- Doctors Table
CREATE TABLE Doctors (
    DoctorID INT auto_increment primary KEY,
    DoctorName VARCHAR(100) NOT NULL,
    Specialization VARCHAR(100),
    PhoneNumber VARCHAR(15)
);

-- Appointments Table
CREATE TABLE Appointments (
    AppointmentID INT auto_increment PRIMARY KEY,
    PatientID INT,
    DoctorID INT,
    AppointmentDate DATE,
    Status VARCHAR(20),
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID)
);

-- Bills Table
CREATE TABLE Bills (
    BillID INT auto_increment PRIMARY KEY,
    PatientID INT,
    AppointmentID INT,
    Amount DECIMAL(10,2),
    BillDate DATE,
    Status VARCHAR(20),
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
    FOREIGN KEY (AppointmentID) REFERENCES Appointments(AppointmentID)
);

-- Medications Master Table
CREATE TABLE Medications (
    MedicationID INT PRIMARY KEY,
    MedicationName VARCHAR(100) NOT NULL
);

-- Prescriptions Table
CREATE TABLE Prescriptions (
    PrescriptionID INT  auto_increment primary KEY,
    PatientID INT,
    DoctorID INT,
    MedicationID INT,
    PrescriptionDate DATE,

    FOREIGN KEY (PatientID)
    REFERENCES Patients(PatientID),

    FOREIGN KEY (DoctorID)
    REFERENCES Doctors(DoctorID),

    FOREIGN KEY (MedicationID)
    REFERENCES Medications(MedicationID)
);