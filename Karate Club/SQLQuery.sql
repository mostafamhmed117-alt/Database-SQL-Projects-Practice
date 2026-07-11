CREATE DATABASE KARATECLUB_DB;
GO

USE KARATECLUB_DB;
GO

CREATE TABLE Persons (
    PersonID INT IDENTITY PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    Address NVARCHAR(100),
    ContactInfo NVARCHAR(100)
);

CREATE TABLE BeltRanks (
    RankID INT IDENTITY PRIMARY KEY,
    RankName NVARCHAR(50) NOT NULL,
    TestFees SMALLMONEY NOT NULL
);

CREATE TABLE Instructors (
    InstructorID INT IDENTITY PRIMARY KEY,
    PersonID INT NOT NULL,
    Qualification NVARCHAR(100),
    FOREIGN KEY (PersonID) REFERENCES Persons(PersonID)
);

CREATE TABLE Members (
    MemberID INT IDENTITY PRIMARY KEY,
    PersonID INT NOT NULL,
    EmergencyContactInfo NVARCHAR(100),
    LastBeltRank INT,
    IsActive BIT DEFAULT 1,
    FOREIGN KEY (PersonID) REFERENCES Persons(PersonID),
    FOREIGN KEY (LastBeltRank) REFERENCES BeltRanks(RankID)
);

CREATE TABLE MemberInstructors (
    MemberID INT NOT NULL,
    InstructorID INT NOT NULL,
    AssignDate DATETIME DEFAULT GETDATE(),
    PRIMARY KEY (MemberID, InstructorID),
    FOREIGN KEY (MemberID) REFERENCES Members(MemberID),
    FOREIGN KEY (InstructorID) REFERENCES Instructors(InstructorID)
);

CREATE TABLE Payments (
    PaymentID INT IDENTITY PRIMARY KEY,
    Amount DECIMAL(10,2) NOT NULL,
    PaymentDate DATETIME DEFAULT GETDATE(),
    MemberID INT NOT NULL,
    FOREIGN KEY (MemberID) REFERENCES Members(MemberID)
);

CREATE TABLE SubscriptionPeriods (
    PeriodID INT IDENTITY PRIMARY KEY,
    StartDate DATETIME NOT NULL,
    EndDate DATETIME NOT NULL,
    Fees SMALLMONEY NOT NULL,
    MemberID INT NOT NULL,
    PaymentID INT NULL, 
    FOREIGN KEY (MemberID) REFERENCES Members(MemberID),
    FOREIGN KEY (PaymentID) REFERENCES Payments(PaymentID)
);

CREATE TABLE BeltTests (
    TestID INT IDENTITY PRIMARY KEY,
    MemberID INT NOT NULL,
    RankID INT NOT NULL,
    Result BIT NOT NULL, 
    TestDate DATE DEFAULT GETDATE(), 
    TestedByInstructorID INT NOT NULL, 
    PaymentID INT NULL, 
    FOREIGN KEY (MemberID) REFERENCES Members(MemberID),
    FOREIGN KEY (RankID) REFERENCES BeltRanks(RankID),
    FOREIGN KEY (TestedByInstructorID) REFERENCES Instructors(InstructorID),
    FOREIGN KEY (PaymentID) REFERENCES Payments(PaymentID)
);