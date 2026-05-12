CREATE DATABASE ss10_b1;
USE ss10_b1;

CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Age INT,
    Room_Number INT,
    HIV_Status VARCHAR(50),
    Mental_Health_History VARCHAR(255)
);

INSERT INTO Patients (Patient_ID, Full_Name, Age, Room_Number, HIV_Status, Mental_Health_History)
VALUES
(1, 'Minh Vu', 30, 101, 'Negative', 'None'),
(2, 'Thanh Ha', 25, 102, 'Positive', 'Anxiety'),
(3, 'Cao Cuong', 19, 103, 'Negative', 'None');

CREATE VIEW Reception_Patient_View AS
SELECT Patient_ID, Full_Name, Age, Room_Number
FROM Patients
WHERE Age >= 0
WITH CHECK OPTION;

SELECT * FROM Reception_Patient_View;

UPDATE Reception_Patient_View
SET Age = 35
WHERE Patient_ID = 1;

UPDATE Reception_Patient_View
SET Age = -5
WHERE Patient_ID = 2;


