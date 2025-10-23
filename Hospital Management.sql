    CREATE SCHEMA Project;
    show schemas;
    -- Create Patients table to store patient details
CREATE TABLE Patients (
    patient_id INT PRIMARY KEY,
    name VARCHAR(100),
    gender CHAR(1),
    date_of_birth DATE,
    contact_number VARCHAR(15),
    address TEXT
);

-- Create Doctors table to store doctor details
CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY,
    name VARCHAR(100),
    specialization VARCHAR(100),
    contact_number VARCHAR(15)
);

-- Create Appointments table to manage patient-doctor scheduling
CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    appointment_time TIME,
    purpose TEXT,
    status VARCHAR(20), -- e.g., Scheduled, Completed, Cancelled
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

-- Create Medical Records table for diagnosis and prescriptions
CREATE TABLE MedicalRecords (
    record_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    diagnosis TEXT,
    prescription TEXT,
    visit_date DATE,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

-- Create Billing table to track payments
CREATE TABLE Billing (
    bill_id INT PRIMARY KEY,
    patient_id INT,
    total_amount DECIMAL(10,2),
    paid BOOLEAN,
    billing_date DATE,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);
-- Insert patients
INSERT INTO Patients VALUES (1, 'Alice Johnson', 'F', '1990-05-12', '9876543210', 'New Delhi');
INSERT INTO Patients VALUES (2, 'Robert Smith', 'M', '1985-11-23', '8765432109', 'Mumbai');

-- Insert doctors
INSERT INTO Doctors VALUES (101, 'Dr. Sharma', 'Cardiologist', '9123456780');
INSERT INTO Doctors VALUES (102, 'Dr. Mehta', 'Neurologist', '9234567891');

-- Insert appointments
INSERT INTO Appointments VALUES (1001, 1, 101, '2024-06-20', '10:30:00', 'Heart Checkup', 'Scheduled');
INSERT INTO Appointments VALUES (1002, 2, 102, '2024-06-21', '11:00:00', 'Headache Issue', 'Scheduled');

-- Insert medical records
INSERT INTO MedicalRecords VALUES (501, 1, 101, 'Mild Heart Issue', 'Aspirin 75mg', '2024-06-20');
INSERT INTO MedicalRecords VALUES (502, 2, 102, 'Migraine', 'Paracetamol 500mg', '2024-06-21');

-- Insert billing records
INSERT INTO Billing VALUES (901, 1, 2000.00, TRUE, '2024-06-20');
INSERT INTO Billing VALUES (902, 2, 1500.00, FALSE, '2024-06-21');

-- Show all patients with their details
SELECT * FROM Patients;

-- Show all doctors with their specialization
SELECT * FROM Doctors;

-- List all appointments with patient and doctor names
SELECT A.appointment_id, P.name AS patient_name, D.name AS doctor_name, A.appointment_date, A.status
FROM Appointments A
JOIN Patients P ON A.patient_id = P.patient_id
JOIN Doctors D ON A.doctor_id = D.doctor_id;

-- Retrieve medical history of a patient
SELECT P.name, M.diagnosis, M.prescription, M.visit_date
FROM MedicalRecords M
JOIN Patients P ON M.patient_id = P.patient_id
WHERE P.patient_id = 1;

-- Generate billing report for all patients
SELECT P.name, B.total_amount, B.paid, B.billing_date
FROM Billing B
JOIN Patients P ON B.patient_id = P.patient_id;

drop table doctors;
DROP TABLE medicalrecords; 

ALTER TABLE medicalrecords
DROP FOREIGN KEY medicalrecords_ibfk_1;

ALTER TABLE medicalrecords
DROP FOREIGN KEY medicalrecords_ibfk_2;

SELECT 
    a.appointment_id,
    p.name AS patient_name,
    d.name AS doctor_name,
    a.appointment_date,
    m.diagnosis   -- from MedicalRecords
FROM Appointments a
JOIN Patients p ON a.patient_id = p.patient_id
JOIN Doctors d ON a.doctor_id = d.doctor_id
LEFT JOIN MedicalRecords m ON a.patient_id = m.patient_id 
                           AND a.doctor_id = m.doctor_id;

-- Prevent Duplicate Appointment                           
ALTER TABLE Appointments
ADD CONSTRAINT unique_patient_appointment
UNIQUE (patient_id, appointment_date);

-- Ensure Billing Amount is Valid
ALTER TABLE Billing
ADD CONSTRAINT chk_billing_amount CHECK (billing_amount > 0);
                           
DESCRIBE Billing;
SHOW COLUMNS FROM Billing;

-- Show List of Column in Billing Table
SELECT COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Billing';

-- Automatically Insert Medical Record After Appointment
DELIMITER $$
CREATE TRIGGER after_appointment_insert
AFTER INSERT ON Appointments
FOR EACH ROW
BEGIN
    INSERT INTO MedicalRecords (patient_id, doctor_id, diagnosis, treatment, record_date)
    VALUES (NEW.patient_id, NEW.doctor_id, 'Pending', 'To be updated', CURDATE());
END$$
DELIMITER ;

-- Auto-Update Billing When a New Medical Record is Added
DELIMITER $$ 
CREATE TRIGGER after_medical_record_insert
AFTER INSERT ON MedicalRecords
FOR EACH ROW
BEGIN
   INSERT INTO Billing(patient_id, amount, billing_date, paid)
   VALUES (NEW.patient_id, 500, CURDATE(), FALSE); 
   -- Example: default charge 500 per treatment
END $$
DELIMITER ;

-- Enforce Referential Integrity
ALTER TABLE Appointments
ADD CONSTRAINT fk_patient FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
ADD CONSTRAINT fk_doctor FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id);


