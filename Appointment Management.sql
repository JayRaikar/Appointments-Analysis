SELECT * FROM [dbo].[appointments$] 

--KPI's 
--Total Appointments
SELECT COUNT(*) AS Total_Appointments
FROM [dbo].[appointments$] 

--Scheduled Appointments 
SELECT status, COUNT(status) AS Scheduled_Appointments
FROM [dbo].[appointments$] 
GROUP BY status
ORDER BY Scheduled_Appointments

--Appointment per Doctor
SELECT doctor_id, COUNT(appointment_id) AS Appointments_per_doctor
FROM [dbo].[appointments$]
GROUP BY doctor_id

--Doctor Utilization Rate
SELECT status, doctor_id, COUNT(doctor_id) AS Doctor_Utilization
FROM [dbo].[appointments$]
GROUP BY doctor_id, status

--Frequent Patients
SELECT patient_id, COUNT(appointment_id) AS Frequent_patient
FROM [dbo].[appointments$]
GROUP BY patient_id

--Appointments by Month
SELECT status,
    YEAR(appointment_date) AS year,
    MONTH(appointment_date) AS month,
    COUNT(*) AS total_appointments
FROM [dbo].[appointments$]
GROUP BY YEAR(appointment_date), MONTH(appointment_date), status
ORDER BY status;


--Reason
SELECT reason_for_visit, COUNT(*) AS Reasons
FROM [dbo].[appointments$]
GROUP BY reason_for_visit

--Reason per doctor
SELECT doctor_id, reason_for_visit, COUNT(reason_for_visit) AS Reason_per_doctor
FROM [dbo].[appointments$]
GROUP BY doctor_id, reason_for_visit

--Reason per patient
SELECT patient_id, reason_for_visit, COUNT(reason_for_visit) AS Reason_per_patient
FROM [dbo].[appointments$]
--WHERE patient_id = 'P001'
GROUP BY patient_id, reason_for_visit

--Reason per year by patients
SELECT reason_for_visit, patient_id, status,
    YEAR(appointment_date) AS year,
    MONTH(appointment_date) AS month,
    COUNT(*) AS total_appointments
FROM [dbo].[appointments$]
GROUP BY YEAR(appointment_date), MONTH(appointment_date), reason_for_visit, patient_id, status
ORDER BY reason_for_visit;

--Reason per year by doctor
SELECT reason_for_visit, doctor_id, patient_id, status,
    YEAR(appointment_date) AS year,
    MONTH(appointment_date) AS month,
    COUNT(*) AS total_appointments
FROM [dbo].[appointments$]
GROUP BY YEAR(appointment_date), MONTH(appointment_date), reason_for_visit, doctor_id, patient_id, status
ORDER BY reason_for_visit;
