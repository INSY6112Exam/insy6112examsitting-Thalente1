CREATE DATABASE IF NOT EXISTS Hospital;
USE Hospital;

-- Q3.1  Creating a Patient table

CREATE TABLE IF NOT EXISTS Patient (
    PatientID INT NOT NULL PRIMARY KEY,
    PatientName VARCHAR(50) NOT NULL,
    PatientSurname VARCHAR(50) NOT NULL,
    PatientDOB DATE
);

-- Q3.2 Creating a Doctor table
CREATE TABLE IF NOT EXISTS Doctor (
    DoctorID INT NOT NULL PRIMARY KEY,
    DoctorName VARCHAR(50) NOT NULL,
    DoctorSurname VARCHAR(50) NOT NULL

);

-- Q3.3 Creating a Appointments table
CREATE TABLE IF NOT EXISTS Appointment (
    AppointmentID INT NOT NULL PRIMARY KEY,
    AppointmentDate DATE NOT NULL,
    AppointmentTime TIME NOT NULL,
    AppointmentDuration INT NOT NULL,
    DoctorID INT NOT NULL,
    PatientID INT NOT NULL,
    FOREIGN KEY (PatientID) REFERENCES Patient(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctor(DoctorID)
    
);

-- Q3.4  Inserting Patients
INSERT INTO Patient (PatientID, PatientName, PatientSurname, PatientDOB)
VALUES
(1, 'Debbie', 'Theart', '1980-03-17'),
(2, 'Thomas ', 'Duncan', '1976-08-12');

INSERT INTO Doctor (DoctorID, DoctorName, DoctorSurname)
VALUES
(1, 'Zintle', 'Nukani'),
(2, 'Ravi', ' Maharaj');

INSERT INTO Appointment (
AppointmentID, PatientID,   DoctorID, AppointmentDate, AppointmentTime, AppointmentDuration) 
    VALUES
(1, '2025-01-15', '09:00:00', 15, 2, 1),
(2, '2025-01-18', '15:0:00', 30, 2, 2),
(3, '2025-01-20', '10:00:00', 15, 1, 1),
(4, '2025-01-21', '11:00:00', 15, 2, 1);

-- Q3.5   Displaying
SELECT
    A.AppointmentID,
    A.AppointmentDate,
    A.AppointmentTime,
    A.AppointmentDuration,
    P.PatientName,
    P.PatientSurname
FROM Appointment A
JOIN Doctor D ON A.DoctorID = D.DoctorID
JOIN Patient P ON A.PatientID = P.PatientID;

DELIMITER $$

CREATE PROCEDURE get_appointments(IN apptDate DATE)
BEGIN
    SELECT
        A.AppointmentTime,
        A.AppointmentDuration,
        D.DoctorName,
        D.DoctorSurname,
        P.PatientName,
        P.PatientSurname
    FROM Appointment A
    JOIN Doctor D ON A.DoctorID = D.DoctorID
    JOIN Patient P ON A.PatientID = P.PatientID
    WHERE A.AppointmentDate = apptDate
    ORDER BY A.AppointmentTime ASC;
END $$

DELIMITER ;

CALL get_appointments('2025-01-20');