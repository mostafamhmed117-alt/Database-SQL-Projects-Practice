
CREATE DATABASE CLINIC_DB;
GO

USE Clinic_DB;
GO

CREATE TABLE Persons
(
	PersonID INT NOT NULL,
	Name NVARCHAR(100) NOT NULL,
	DateOfBirth DATE NOT NULL,
	Gender NVARCHAR(1) NOT NULL,
	PhoneNumber NVARCHAR(20) NOT NULL,
	Email NVARCHAR(100),
	Address NVARCHAR(200),

	CONSTRAINT PK_Person PRIMARY KEY (PersonID)
);

CREATE TABLE Patients
(
	PatientID INT NOT NULL,
	PersonID INT NOT NULL,

	CONSTRAINT PK_Patient PRIMARY KEY (PatientID),
	CONSTRAINT FK_Patient_Person FOREIGN KEY (PersonID) REFERENCES Persons(PersonID)
);

CREATE TABLE Doctors
(
	DoctorID INT NOT NULL,
	PersonID INT NOT NULL,
	Specialization NVARCHAR(100) NOT NULL,
	
	CONSTRAINT PK_Doctor PRIMARY KEY (DoctorID),
	CONSTRAINT FK_Doctor_Person FOREIGN KEY (PersonID) REFERENCES Persons(PersonID)
);

CREATE TABLE Payments
(
	PaymentID INT NOT NULL,
	PaymentDate DATE NOT NULL,
	PaymentMethod NVARCHAR(50) NOT NULL,
	AmountPaid DECIMAL NOT NULL,
	AdditionalNote NVARCHAR(200) NOT NULL,

	CONSTRAINT PK_Payment PRIMARY KEY (PaymentID)
);

CREATE TABLE MedicalRecoreds
(
	MedicalRecordID INT NOT NULL,
	VisitDescription NVARCHAR(200) NOT NULL,
	Diagnosis NVARCHAR(200) NOT NULL,
	AdditionalNotes NVARCHAR(200) NOT NULL,
	PaymentID INT NOT NULL,

	CONSTRAINT PK_MedicalRecord PRIMARY KEY (MedicalRecordID),
	CONSTRAINT FK_MedicalRecord_Payments FOREIGN KEY (PaymentID) REFERENCES Payments(PaymentID)
	
);

CREATE TABLE Appointments
(
	AppointmentID INT NOT NULL,
	PatientID INT NOT NULL,
	DoctorID INT NOT NULL,
	AppointmentDateTime DATETIME NOT NULL,
	AppointmentStatus TINYINT NOT NULL,
	MedicalRecordID INT NULL,
	PaymentID INT NULL,

	CONSTRAINT PK_Appointment PRIMARY KEY (AppointmentID),
	CONSTRAINT FK_Appointment_Patient FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
	CONSTRAINT FK_Appointment_Doctor FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID),
	CONSTRAINT FK_Appointment_MedicalRecord FOREIGN KEY (MedicalRecordID) REFERENCES MedicalRecoreds(MedicalRecordID),
	CONSTRAINT FK_Appointment_Payment FOREIGN KEY (PaymentID) REFERENCES Payments(PaymentID)
);