-- Departments table
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    name VARCHAR(100)
);

-- Doctors table
CREATE TABLE doctors (
    doctor_id INT PRIMARY KEY,
    name VARCHAR(100),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

-- Patients table
CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    name VARCHAR(100),
    dob DATE
);

-- Appointments table
CREATE TABLE appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    is_emergency BOOLEAN,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);
SELECT p.patient_id, p.name AS patient_name, a.appointment_date
FROM patients p
LEFT JOIN appointments a ON p.patient_id = a.patient_id;
SELECT *
FROM appointments
WHERE appointment_date BETWEEN '2025-01-01' AND '2025-06-30';
SELECT d.name AS department_name,
       COUNT(a.appointment_id) AS total_visits
FROM appointments a
JOIN doctors doc ON a.doctor_id = doc.doctor_id
JOIN departments d ON doc.department_id = d.department_id
GROUP BY d.name;
SELECT a.appointment_id, a.appointment_date, d.doctor_id, d.name AS doctor_name
FROM appointments a
FULL OUTER JOIN doctors d ON a.doctor_id = d.doctor_id;
SELECT a.appointment_id, a.appointment_date, d.doctor_id, d.name AS doctor_name
FROM appointments a
LEFT JOIN doctors d ON a.doctor_id = d.doctor_id

UNION

SELECT a.appointment_id, a.appointment_date, d.doctor_id, d.name AS doctor_name
FROM appointments a
RIGHT JOIN doctors d ON a.doctor_id = d.doctor_id;
SELECT daily_stats.appointment_date,
       daily_stats.total_appointments
FROM (
    SELECT appointment_date, COUNT(*) AS total_appointments
    FROM appointments
    GROUP BY appointment_date
) AS daily_stats;
SELECT a.appointment_id, p.name AS patient_name, a.appointment_date,
       CASE 
           WHEN a.is_emergency = TRUE THEN 'Emergency'
           ELSE 'Routine'
       END AS visit_type
FROM appointments a
JOIN patients p ON a.patient_id = p.patient_id;
-- Routine visits
SELECT p.name AS patient_name, a.appointment_date, 'Routine' AS visit_type
FROM appointments a
JOIN patients p ON a.patient_id = p.patient_id
WHERE a.is_emergency = FALSE

UNION

-- Emergency visits
SELECT p.name, a.appointment_date, 'Emergency'
FROM appointments a
JOIN patients p ON a.patient_id = p.patient_id
WHERE a.is_emergency = TRUE;
