SCHEMA_DESCRIPTION = """

Database: Hospital Management System

Tables:

1. patients
- PatientID: Unique patient ID
- Name: Patient name
- Age: Patient age
- Gender: Patient gender

2. doctors
- DoctorID: Unique doctor ID
- Name: Doctor name
- Specialization: Doctor specialization

3. appointments
- AppointmentID: Unique appointment ID
- PatientID: Links to patients.PatientID
- DoctorID: Links to doctors.DoctorID
- AppointmentDate: Date of appointment
- Status: Appointment status

4. medicalrecords
- RecordID: Unique medical record ID
- PatientID: Links to patients.PatientID
- Diagnosis: Patient diagnosis
- Prescription: Prescribed medication

5. billing
- BillID: Unique billing ID
- PatientID: Links to patients.PatientID
- Amount: Billing amount
- PaymentStatus: Payment status

Relationships:

patients.PatientID → appointments.PatientID
doctors.DoctorID → appointments.DoctorID
patients.PatientID → medicalrecords.PatientID
patients.PatientID → billing.PatientID

"""