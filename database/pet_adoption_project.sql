CREATE TABLE VETERINARIAN (
    Vet_ID NUMBER PRIMARY KEY,
    First_Name VARCHAR2(50),
    Middle_Name VARCHAR2(50),
    Last_Name VARCHAR2(50),
    Specialization VARCHAR2(100),
    License_No VARCHAR2(30),
    Phone_No VARCHAR2(15),
    Email VARCHAR2(100),
    DOJ DATE
);
CREATE TABLE ANIMAL (
    Animal_ID NUMBER PRIMARY KEY,
    Name VARCHAR2(50),
    Species VARCHAR2(50),
    Breed VARCHAR2(50),
    Gender VARCHAR2(10),
    DOB DATE,
    Color VARCHAR2(30),
    Arrival_Date DATE,
    Status VARCHAR2(30)
);
CREATE TABLE APPOINTMENT (
    Appointment_ID NUMBER PRIMARY KEY,
    Appointment_Date DATE,
    Appointment_Time VARCHAR2(20),
    Reason VARCHAR2(200),
    Status VARCHAR2(30),
    Remarks VARCHAR2(500),
    Vet_Name VARCHAR2(100),
    Animal_ID NUMBER,
    Vet_ID NUMBER,
    
    CONSTRAINT fk_appointment_animal
        FOREIGN KEY (Animal_ID)
        REFERENCES ANIMAL(Animal_ID),
        
    CONSTRAINT fk_appointment_vet
        FOREIGN KEY (Vet_ID)
        REFERENCES VETERINARIAN(Vet_ID)
);
CREATE TABLE MEDICAL_RECORD (
    Record_ID NUMBER PRIMARY KEY,
    Diagnosis VARCHAR2(200),
    Symptoms VARCHAR2(500),
    Medical_Date DATE,
    Notes VARCHAR2(500),
    Health_Status VARCHAR2(50),
    Vet_ID NUMBER,
    Animal_ID NUMBER,
    Vet_Name VARCHAR2(100),

    CONSTRAINT fk_medicalrecord_vet
        FOREIGN KEY (Vet_ID)
        REFERENCES VETERINARIAN(Vet_ID),

    CONSTRAINT fk_medicalrecord_animal
        FOREIGN KEY (Animal_ID)
        REFERENCES ANIMAL(Animal_ID)
);
CREATE TABLE TREATMENT (
    Treatment_ID NUMBER PRIMARY KEY,
    Treatment_Date DATE,
    Description VARCHAR2(500),
    Result VARCHAR2(200),
    Appointment_ID NUMBER,
    Animal_ID NUMBER,
    Vet_ID NUMBER,

    CONSTRAINT fk_treatment_appointment
        FOREIGN KEY (Appointment_ID)
        REFERENCES APPOINTMENT(Appointment_ID),

    CONSTRAINT fk_treatment_animal
        FOREIGN KEY (Animal_ID)
        REFERENCES ANIMAL(Animal_ID),

    CONSTRAINT fk_treatment_vet
        FOREIGN KEY (Vet_ID)
        REFERENCES VETERINARIAN(Vet_ID)
);
CREATE TABLE VACCINATION (
    Vaccination_ID NUMBER PRIMARY KEY,
    Vaccine_Name VARCHAR2(100),
    Next_Due_Date DATE,
    Animal_ID NUMBER,
    Dose VARCHAR2(50),
    Remarks VARCHAR2(500),

    CONSTRAINT fk_vaccination_animal
        FOREIGN KEY (Animal_ID)
        REFERENCES ANIMAL(Animal_ID)
);
INSERT INTO ANIMAL (
    Animal_ID, Name, Species, Breed, Gender,
    DOB, Color, Arrival_Date, Status
) VALUES (
    101, 'Bruno', 'Dog', 'Labrador', 'Male',
    DATE '2022-05-15', 'Brown', DATE '2026-01-10', 'Available'
);

INSERT INTO ANIMAL (
    Animal_ID, Name, Species, Breed, Gender,
    DOB, Color, Arrival_Date, Status
) VALUES (
    102, 'Luna', 'Cat', 'Persian', 'Female',
    DATE '2023-03-20', 'White', DATE '2026-02-05', 'Available'
);

INSERT INTO ANIMAL (
    Animal_ID, Name, Species, Breed, Gender,
    DOB, Color, Arrival_Date, Status
) VALUES (
    103, 'Max', 'Dog', 'German Shepherd', 'Male',
    DATE '2021-08-10', 'Black and Brown', DATE '2025-12-15', 'Under Treatment'
);
SELECT * FROM ANIMAL;
INSERT INTO VETERINARIAN (
    Vet_ID, First_Name, Middle_Name, Last_Name,
    Specialization, License_No, Phone_No, Email, DOJ
) VALUES (
    201, 'Anita', NULL, 'Sharma',
    'Small Animal Care', 'VET1001', '9876543210',
    'anita.sharma@example.com', DATE '2024-06-15'
);

INSERT INTO VETERINARIAN (
    Vet_ID, First_Name, Middle_Name, Last_Name,
    Specialization, License_No, Phone_No, Email, DOJ
) VALUES (
    202, 'Rahul', 'Kumar', 'Verma',
    'Veterinary Surgery', 'VET1002', '9876501234',
    'rahul.verma@example.com', DATE '2023-01-10'
);

INSERT INTO VETERINARIAN (
    Vet_ID, First_Name, Middle_Name, Last_Name,
    Specialization, License_No, Phone_No, Email, DOJ
) VALUES (
    203, 'Priya', NULL, 'Reddy',
    'Animal Dermatology', 'VET1003', '9123456780',
    'priya.reddy@example.com', DATE '2025-03-20'
);
SELECT * FROM VETERINARIAN;
INSERT INTO APPOINTMENT (
    Appointment_ID, Appointment_Date, Appointment_Time,
    Reason, Status, Remarks, Vet_Name, Animal_ID, Vet_ID
) VALUES (
    301, DATE '2026-10-15', '10:00 AM',
    'Regular health checkup', 'Completed', 'Animal is healthy',
    'Anita Sharma', 101, 201
);

INSERT INTO APPOINTMENT (
    Appointment_ID, Appointment_Date, Appointment_Time,
    Reason, Status, Remarks, Vet_Name, Animal_ID, Vet_ID
) VALUES (
    302, DATE '2026-10-20', '11:30 AM',
    'Skin examination', 'Completed', 'Treatment recommended',
    'Priya Reddy', 102, 203
);

INSERT INTO APPOINTMENT (
    Appointment_ID, Appointment_Date, Appointment_Time,
    Reason, Status, Remarks, Vet_Name, Animal_ID, Vet_ID
) VALUES (
    303, DATE '2026-11-05', '02:00 PM',
    'General examination', 'Scheduled', 'Initial consultation',
    'Rahul Verma', 103, 202
);

SELECT * FROM APPOINTMENT;
INSERT INTO MEDICAL_RECORD (
    Record_ID, Diagnosis, Symptoms, Medical_Date,
    Notes, Health_Status, Vet_ID, Animal_ID, Vet_Name
) VALUES (
    401, 'Healthy', 'No significant symptoms', DATE '2026-10-15',
    'Routine health check completed', 'Good', 201, 101,
    'Anita Sharma'
);

INSERT INTO MEDICAL_RECORD (
    Record_ID, Diagnosis, Symptoms, Medical_Date,
    Notes, Health_Status, Vet_ID, Animal_ID, Vet_Name
) VALUES (
    402, 'Skin Allergy', 'Itching and skin irritation', DATE '2026-10-20',
    'Medication prescribed for allergy', 'Under Treatment', 203, 102,
    'Priya Reddy'
);

INSERT INTO MEDICAL_RECORD (
    Record_ID, Diagnosis, Symptoms, Medical_Date,
    Notes, Health_Status, Vet_ID, Animal_ID, Vet_Name
) VALUES (
    403, 'General Checkup Required', 'Reduced activity', DATE '2026-11-05',
    'Further examination scheduled', 'Under Observation', 202, 103,
    'Rahul Verma'
);
SELECT * FROM MEDICAL_RECORD;
INSERT INTO TREATMENT (
    Treatment_ID, Treatment_Date, Description, Result,
    Appointment_ID, Animal_ID, Vet_ID
) VALUES (
    501, DATE '2026-10-15', 'Routine health examination',
    'Animal found healthy', 301, 101, 201
);

INSERT INTO TREATMENT (
    Treatment_ID, Treatment_Date, Description, Result,
    Appointment_ID, Animal_ID, Vet_ID
) VALUES (
    502, DATE '2026-10-20', 'Allergy medication and skin treatment',
    'Improvement expected', 302, 102, 203
);

INSERT INTO TREATMENT (
    Treatment_ID, Treatment_Date, Description, Result,
    Appointment_ID, Animal_ID, Vet_ID
) VALUES (
    503, DATE '2026-11-05', 'General physical examination',
    'Further observation required', 303, 103, 202
);
SELECT * FROM TREATMENT;
INSERT INTO VACCINATION (
    Vaccination_ID, Vaccine_Name, Next_Due_Date,
    Animal_ID, Dose, Remarks
) VALUES (
    601, 'Rabies', DATE '2027-10-15',
    101, '1 ml', 'Annual vaccination'
);

INSERT INTO VACCINATION (
    Vaccination_ID, Vaccine_Name, Next_Due_Date,
    Animal_ID, Dose, Remarks
) VALUES (
    602, 'Feline Distemper', DATE '2027-10-20',
    102, '1 ml', 'Booster dose due next year'
);

INSERT INTO VACCINATION (
    Vaccination_ID, Vaccine_Name, Next_Due_Date,
    Animal_ID, Dose, Remarks
) VALUES (
    603, 'DHPP', DATE '2027-11-05',
    103, '2 ml', 'Core vaccination for dogs'
);
SELECT * FROM VACCINATION;
SELECT 
    A.Appointment_ID,
    AN.Name AS Animal_Name,
    V.First_Name || ' ' || V.Last_Name AS Veterinarian_Name,
    A.Appointment_Date,
    A.Appointment_Time,
    A.Status
FROM APPOINTMENT A
JOIN ANIMAL AN ON A.Animal_ID = AN.Animal_ID
JOIN VETERINARIAN V ON A.Vet_ID = V.Vet_ID;

SELECT 
    AN.Name AS Animal_Name,
    M.Diagnosis,
    M.Symptoms,
    M.Medical_Date,
    M.Health_Status,
    V.First_Name || ' ' || V.Last_Name AS Veterinarian_Name
FROM MEDICAL_RECORD M
JOIN ANIMAL AN ON M.Animal_ID = AN.Animal_ID
JOIN VETERINARIAN V ON M.Vet_ID = V.Vet_ID;

SELECT 
    A.Appointment_ID,
    AN.Name AS Animal_Name,
    V.First_Name || ' ' || V.Last_Name AS Veterinarian_Name,
    A.Appointment_Date,
    A.Appointment_Time,
    A.Reason,
    A.Status
FROM APPOINTMENT A
JOIN ANIMAL AN 
    ON A.Animal_ID = AN.Animal_ID
JOIN VETERINARIAN V 
    ON A.Vet_ID = V.Vet_ID;
    
SELECT 
    AN.Name AS Animal_Name,
    M.Diagnosis,
    M.Symptoms,
    M.Medical_Date,
    M.Health_Status,
    V.First_Name || ' ' || V.Last_Name AS Veterinarian_Name
FROM MEDICAL_RECORD M
JOIN ANIMAL AN 
    ON M.Animal_ID = AN.Animal_ID
JOIN VETERINARIAN V 
    ON M.Vet_ID = V.Vet_ID;
    
SELECT 
    AN.Name AS Animal_Name,
    T.Treatment_Date,
    T.Description,
    T.Result,
    V.First_Name || ' ' || V.Last_Name AS Veterinarian_Name
FROM TREATMENT T
JOIN ANIMAL AN 
    ON T.Animal_ID = AN.Animal_ID
JOIN VETERINARIAN V 
    ON T.Vet_ID = V.Vet_ID;
    
SELECT 
    AN.Name AS Animal_Name,
    V.Vaccine_Name,
    V.Dose,
    V.Next_Due_Date,
    V.Remarks
FROM VACCINATION V
JOIN ANIMAL AN 
    ON V.Animal_ID = AN.Animal_ID;
    
SELECT 
    A.Appointment_ID,
    AN.Name AS Animal_Name,
    A.Appointment_Date,
    A.Appointment_Time,
    A.Reason,
    A.Status
FROM APPOINTMENT A
JOIN ANIMAL AN 
    ON A.Animal_ID = AN.Animal_ID
WHERE A.Status = 'Scheduled';

SELECT 
    AN.Name,
    M.Diagnosis,
    M.Health_Status,
    M.Medical_Date
FROM ANIMAL AN
JOIN MEDICAL_RECORD M 
    ON AN.Animal_ID = M.Animal_ID
WHERE M.Health_Status = 'Under Treatment';

SELECT 
    V.First_Name || ' ' || V.Last_Name AS Veterinarian_Name,
    COUNT(A.Appointment_ID) AS Total_Appointments
FROM VETERINARIAN V
LEFT JOIN APPOINTMENT A 
    ON V.Vet_ID = A.Vet_ID
GROUP BY V.Vet_ID, V.First_Name, V.Last_Name;

SELECT 
    AN.Name AS Animal_Name,
    COUNT(T.Treatment_ID) AS Total_Treatments
FROM ANIMAL AN
LEFT JOIN TREATMENT T 
    ON AN.Animal_ID = T.Animal_ID
GROUP BY AN.Animal_ID, AN.Name;

SELECT 
    AN.Name AS Animal_Name,
    V.Vaccine_Name,
    V.Next_Due_Date
FROM ANIMAL AN
JOIN VACCINATION V 
    ON AN.Animal_ID = V.Animal_ID
ORDER BY V.Next_Due_Date;

COMMIT;
SELECT table_name
FROM user_tables
ORDER BY table_name;

CREATE VIEW APPOINTMENT_DETAILS AS
SELECT 
    A.Appointment_ID,
    AN.Name AS Animal_Name,
    V.First_Name || ' ' || V.Last_Name AS Veterinarian_Name,
    A.Appointment_Date,
    A.Appointment_Time,
    A.Reason,
    A.Status
FROM APPOINTMENT A
JOIN ANIMAL AN ON A.Animal_ID = AN.Animal_ID
JOIN VETERINARIAN V ON A.Vet_ID = V.Vet_ID;

CREATE VIEW ANIMAL_MEDICAL_HISTORY AS
SELECT 
    AN.Animal_ID,
    AN.Name AS Animal_Name,
    M.Diagnosis,
    M.Symptoms,
    M.Medical_Date,
    M.Health_Status,
    V.First_Name || ' ' || V.Last_Name AS Veterinarian_Name
FROM MEDICAL_RECORD M
JOIN ANIMAL AN 
    ON M.Animal_ID = AN.Animal_ID
JOIN VETERINARIAN V 
    ON M.Vet_ID = V.Vet_ID;

SELECT * FROM ANIMAL_MEDICAL_HISTORY;

CREATE VIEW ANIMAL_VACCINATION_DETAILS AS
SELECT
    AN.Animal_ID,
    AN.Name AS Animal_Name,
    V.Vaccination_ID,
    V.Vaccine_Name,
    V.Dose,
    V.Next_Due_Date,
    V.Remarks
FROM ANIMAL AN
JOIN VACCINATION V
    ON AN.Animal_ID = V.Animal_ID;
SELECT * FROM ANIMAL_VACCINATION_DETAILS;

CREATE OR REPLACE PROCEDURE GET_ANIMAL_MEDICAL_HISTORY (
    p_animal_id IN NUMBER
) AS
BEGIN
    FOR rec IN (
        SELECT 
            AN.Name AS Animal_Name,
            M.Diagnosis,
            M.Medical_Date,
            M.Health_Status
        FROM MEDICAL_RECORD M
        JOIN ANIMAL AN 
            ON M.Animal_ID = AN.Animal_ID
        WHERE AN.Animal_ID = p_animal_id
    ) LOOP
        DBMS_OUTPUT.PUT_LINE(
            'Animal: ' || rec.Animal_Name ||
            ' | Diagnosis: ' || rec.Diagnosis ||
            ' | Date: ' || rec.Medical_Date ||
            ' | Status: ' || rec.Health_Status
        );
    END LOOP;
END;
/

BEGIN
    GET_ANIMAL_MEDICAL_HISTORY(101);
END;
/

CREATE OR REPLACE TRIGGER CHECK_VACCINATION_DATE
BEFORE INSERT OR UPDATE ON VACCINATION
FOR EACH ROW
BEGIN
    IF :NEW.Next_Due_Date < TRUNC(SYSDATE) THEN
        RAISE_APPLICATION_ERROR(
            -20001,
            'Next vaccination due date cannot be in the past.'
        );
    END IF;
END;
/

INSERT INTO VACCINATION (
    Vaccination_ID, Vaccine_Name, Next_Due_Date,
    Animal_ID, Dose, Remarks
) VALUES (
    604, 'Test Vaccine', DATE '2025-01-01',
    101, '1 ml', 'Testing trigger'
);

SELECT * FROM APPOINTMENT_DETAILS;
SELECT * FROM ANIMAL_MEDICAL_HISTORY;
SELECT * FROM ANIMAL_VACCINATION_DETAILS;

SELECT * FROM VETERINARIAN;

SELECT * FROM APPOINTMENT;

SELECT * FROM MEDICAL_RECORD;

SELECT * FROM TREATMENT;

SELECT * FROM VACCINATION;

CREATE OR REPLACE VIEW APPOINTMENT_DETAILS AS
SELECT 
    A.Appointment_ID,
    AN.Name AS Animal_Name,
    V.First_Name || ' ' || V.Last_Name AS Veterinarian_Name,
    A.Appointment_Date,
    A.Appointment_Time,
    A.Reason,
    A.Status
FROM APPOINTMENT A
JOIN ANIMAL AN ON A.Animal_ID = AN.Animal_ID
JOIN VETERINARIAN V ON A.Vet_ID = V.Vet_ID;
SELECT * FROM APPOINTMENT_DETAILS;
CREATE OR REPLACE VIEW ANIMAL_MEDICAL_HISTORY AS
SELECT 
    AN.Animal_ID,
    AN.Name AS Animal_Name,
    M.Diagnosis,
    M.Symptoms,
    M.Medical_Date,
    M.Health_Status,
    V.First_Name || ' ' || V.Last_Name AS Veterinarian_Name
FROM MEDICAL_RECORD M
JOIN ANIMAL AN 
    ON M.Animal_ID = AN.Animal_ID
JOIN VETERINARIAN V 
    ON M.Vet_ID = V.Vet_ID;
    SELECT * FROM ANIMAL_MEDICAL_HISTORY;
    
CREATE OR REPLACE VIEW ANIMAL_VACCINATION_DETAILS AS
SELECT
    AN.Animal_ID,
    AN.Name AS Animal_Name,
    V.Vaccination_ID,
    V.Vaccine_Name,
    V.Dose,
    V.Next_Due_Date,
    V.Remarks
FROM ANIMAL AN
JOIN VACCINATION V
    ON AN.Animal_ID = V.Animal_ID;
    SELECT * FROM ANIMAL_VACCINATION_DETAILS;
    
CREATE OR REPLACE PROCEDURE GET_ANIMAL_MEDICAL_HISTORY (
    p_animal_id IN NUMBER
) AS
BEGIN
    FOR rec IN (
        SELECT 
            AN.Name AS Animal_Name,
            M.Diagnosis,
            M.Medical_Date,
            M.Health_Status
        FROM MEDICAL_RECORD M
        JOIN ANIMAL AN 
            ON M.Animal_ID = AN.Animal_ID
        WHERE AN.Animal_ID = p_animal_id
    ) LOOP
        DBMS_OUTPUT.PUT_LINE(
            'Animal: ' || rec.Animal_Name ||
            ' | Diagnosis: ' || rec.Diagnosis ||
            ' | Date: ' || rec.Medical_Date ||
            ' | Status: ' || rec.Health_Status
        );
    END LOOP;
END;
/
BEGIN
    GET_ANIMAL_MEDICAL_HISTORY(101);
END;
/
CREATE OR REPLACE TRIGGER CHECK_VACCINATION_DATE
BEFORE INSERT OR UPDATE ON VACCINATION
FOR EACH ROW
BEGIN
    IF :NEW.Next_Due_Date < TRUNC(SYSDATE) THEN
        RAISE_APPLICATION_ERROR(
            -20001,
            'Next vaccination due date cannot be in the past.'
        );
    END IF;
END;
/
INSERT INTO VACCINATION (
    Vaccination_ID, Vaccine_Name, Next_Due_Date,
    Animal_ID, Dose, Remarks
) VALUES (
    604, 'Test Vaccine', DATE '2025-01-01',
    101, '1 ml', 'Testing trigger'
);

SELECT table_name
FROM user_tables
ORDER BY table_name;
SELECT view_name
FROM user_views
ORDER BY view_name;
SELECT object_name, object_type, status
FROM user_objects
WHERE object_name = 'GET_ANIMAL_MEDICAL_HISTORY';
SELECT trigger_name, status
FROM user_triggers
WHERE trigger_name = 'CHECK_VACCINATION_DATE';

SELECT table_name
FROM user_tables
ORDER BY table_name;
SELECT table_name, column_name, data_type
FROM user_tab_columns
ORDER BY table_name, column_id;

SELECT 'ANIMAL' AS TABLE_NAME, COUNT(*) AS RECORD_COUNT FROM ANIMAL
UNION ALL
SELECT 'VETERINARIAN', COUNT(*) FROM VETERINARIAN
UNION ALL
SELECT 'APPOINTMENT', COUNT(*) FROM APPOINTMENT
UNION ALL
SELECT 'MEDICAL_RECORD', COUNT(*) FROM MEDICAL_RECORD
UNION ALL
SELECT 'TREATMENT', COUNT(*) FROM TREATMENT
UNION ALL
SELECT 'VACCINATION', COUNT(*) FROM VACCINATION;

SELECT
    table_name,
    constraint_name,
    constraint_type
FROM user_constraints
WHERE table_name IN (
    'ANIMAL',
    'VETERINARIAN',
    'APPOINTMENT',
    'MEDICAL_RECORD',
    'TREATMENT',
    'VACCINATION'
)
ORDER BY table_name, constraint_type;


-- ============================================
-- CUSTOMER TABLE
-- ============================================

CREATE TABLE CUSTOMER (
    Owner_ID NUMBER PRIMARY KEY,
    First_Name VARCHAR2(30) NOT NULL,
    Middle_Name VARCHAR2(30),
    Last_Name VARCHAR2(30) NOT NULL,
    Phone_No VARCHAR2(15),
    Email VARCHAR2(100),
    City VARCHAR2(50),
    State VARCHAR2(50),
    PIN_Code VARCHAR2(10),
    Aadhar_ID VARCHAR2(20) UNIQUE
);


-- ============================================
-- ADOPTION TABLE
-- ============================================

CREATE TABLE ADOPTION (
    Adoption_ID NUMBER PRIMARY KEY,
    Adoption_Date DATE,
    Adoption_Fee NUMBER(10,2),
    Reason VARCHAR2(200),
    Animal_ID NUMBER NOT NULL,
    Owner_ID NUMBER NOT NULL,

    CONSTRAINT FK_ADOPTION_ANIMAL
        FOREIGN KEY (Animal_ID)
        REFERENCES ANIMAL(Animal_ID),

    CONSTRAINT FK_ADOPTION_CUSTOMER
        FOREIGN KEY (Owner_ID)
        REFERENCES CUSTOMER(Owner_ID)
);

CREATE TABLE FOOD (
    Food_Name VARCHAR2(100) PRIMARY KEY,
    Food_Type VARCHAR2(50),
    Supplier_ID NUMBER,
    Expiry_Date DATE,
    Quantity NUMBER,
    Supplier_Name VARCHAR2(100),
    Unit VARCHAR2(30)
);
CREATE TABLE FEEDING_SCHEDULE (
    Schedule_ID NUMBER PRIMARY KEY,
    Feeding_Time VARCHAR2(20),
    Quantity NUMBER,
    Frequency VARCHAR2(50),
    Instructions VARCHAR2(200),
    Animal_ID NUMBER NOT NULL,
    Food_Name VARCHAR2(100) NOT NULL,

    CONSTRAINT FK_FEEDING_ANIMAL
        FOREIGN KEY (Animal_ID)
        REFERENCES ANIMAL(Animal_ID),

    CONSTRAINT FK_FEEDING_FOOD
        FOREIGN KEY (Food_Name)
        REFERENCES FOOD(Food_Name)
);
CREATE TABLE STAFF (
    Staff_ID NUMBER PRIMARY KEY,
    Role VARCHAR2(50),
    Email VARCHAR2(100),
    Phone_Number VARCHAR2(15),
    Salary NUMBER(10,2),
    Aadhar_ID VARCHAR2(20) UNIQUE,
    DOJ DATE,
    First_Name VARCHAR2(30) NOT NULL,
    Middle_Name VARCHAR2(30),
    Last_Name VARCHAR2(30) NOT NULL,
    PIN_Code VARCHAR2(10),
    City VARCHAR2(50),
    State VARCHAR2(50)
);
CREATE TABLE FOSTER_HOME (
    Foster_ID NUMBER PRIMARY KEY,
    Phone_Number VARCHAR2(15),
    Availability_Status VARCHAR2(30),
    Email VARCHAR2(100),
    Capacity NUMBER,
    PIN_Code VARCHAR2(10),
    State VARCHAR2(50),
    City VARCHAR2(50)
);
CREATE TABLE SHELTER (
    Shelter_ID NUMBER PRIMARY KEY,
    Shelter_Name VARCHAR2(100),
    Location VARCHAR2(150),
    Capacity NUMBER,
    Contact_Number VARCHAR2(15),
    PIN_Code VARCHAR2(10),
    State VARCHAR2(50),
    City VARCHAR2(50)
);
CREATE TABLE FOSTERED_BY (
    Animal_ID NUMBER,
    Foster_ID NUMBER,

    CONSTRAINT PK_FOSTERED_BY
        PRIMARY KEY (Animal_ID, Foster_ID),

    CONSTRAINT FK_FOSTEREDBY_ANIMAL
        FOREIGN KEY (Animal_ID)
        REFERENCES ANIMAL(Animal_ID),

    CONSTRAINT FK_FOSTEREDBY_FOSTER
        FOREIGN KEY (Foster_ID)
        REFERENCES FOSTER_HOME(Foster_ID)
);
CREATE TABLE CARES_FOR (
    Staff_ID NUMBER,
    Animal_ID NUMBER,

    CONSTRAINT PK_CARES_FOR
        PRIMARY KEY (Staff_ID, Animal_ID),

    CONSTRAINT FK_CARESFOR_STAFF
        FOREIGN KEY (Staff_ID)
        REFERENCES STAFF(Staff_ID),

    CONSTRAINT FK_CARESFOR_ANIMAL
        FOREIGN KEY (Animal_ID)
        REFERENCES ANIMAL(Animal_ID)
);
CREATE TABLE HOUSES (
    Animal_ID NUMBER,
    Shelter_ID NUMBER,

    CONSTRAINT PK_HOUSES
        PRIMARY KEY (Animal_ID, Shelter_ID),

    CONSTRAINT FK_HOUSES_ANIMAL
        FOREIGN KEY (Animal_ID)
        REFERENCES ANIMAL(Animal_ID),

    CONSTRAINT FK_HOUSES_SHELTER
        FOREIGN KEY (Shelter_ID)
        REFERENCES SHELTER(Shelter_ID)
);

CREATE TABLE EMERGENCY_CASE (
    Emergency_ID NUMBER PRIMARY KEY,
    Emergency_Date DATE,
    Emergency_Type VARCHAR2(100),
    Description VARCHAR2(300),
    Action_Taken VARCHAR2(300),
    Vet_ID NUMBER NOT NULL,
    Animal_ID NUMBER NOT NULL,
    Outcome VARCHAR2(200),
    Severity VARCHAR2(30),

    CONSTRAINT FK_EMERGENCY_VET
        FOREIGN KEY (Vet_ID)
        REFERENCES VETERINARIAN(Vet_ID),

    CONSTRAINT FK_EMERGENCY_ANIMAL
        FOREIGN KEY (Animal_ID)
        REFERENCES ANIMAL(Animal_ID)
);

CREATE TABLE MEDICINE (
    Medicine_ID NUMBER PRIMARY KEY,
    Medicine_Name VARCHAR2(100) NOT NULL,
    Quantity NUMBER,
    Unit_Cost NUMBER(10,2),
    Expiry_Date DATE,
    Appointment_ID NUMBER NOT NULL,
    Type VARCHAR2(50),
    Dosage VARCHAR2(100),

    CONSTRAINT FK_MEDICINE_APPOINTMENT
        FOREIGN KEY (Appointment_ID)
        REFERENCES APPOINTMENT(Appointment_ID)
);
CREATE TABLE PAYMENT (
    Payment_ID NUMBER PRIMARY KEY,
    Payment_Date DATE,
    Payment_Method VARCHAR2(50),
    Receipt_Number VARCHAR2(50) UNIQUE,
    Amount NUMBER(10,2),
    Payment_Status VARCHAR2(30),
    Transaction_ID VARCHAR2(100)
);

CREATE TABLE USES (
    Medicine_ID NUMBER,
    Treatment_ID NUMBER,

    CONSTRAINT PK_USES
        PRIMARY KEY (Medicine_ID, Treatment_ID),

    CONSTRAINT FK_USES_MEDICINE
        FOREIGN KEY (Medicine_ID)
        REFERENCES MEDICINE(Medicine_ID),

    CONSTRAINT FK_USES_TREATMENT
        FOREIGN KEY (Treatment_ID)
        REFERENCES TREATMENT(Treatment_ID)
);
CREATE TABLE MEDICINE_BILLS (
    Medicine_ID NUMBER,
    Payment_ID NUMBER,

    CONSTRAINT PK_MEDICINE_BILLS
        PRIMARY KEY (Medicine_ID, Payment_ID),

    CONSTRAINT FK_MEDICINEBILLS_MEDICINE
        FOREIGN KEY (Medicine_ID)
        REFERENCES MEDICINE(Medicine_ID),

    CONSTRAINT FK_MEDICINEBILLS_PAYMENT
        FOREIGN KEY (Payment_ID)
        REFERENCES PAYMENT(Payment_ID)
);
CREATE TABLE GROOMING (
    Grooming_ID NUMBER PRIMARY KEY,
    Grooming_Date DATE,
    Remarks VARCHAR2(200),
    Grooming_Type VARCHAR2(100),
    Animal_ID NUMBER NOT NULL,
    Staff_ID NUMBER NOT NULL,

    CONSTRAINT FK_GROOMING_ANIMAL
        FOREIGN KEY (Animal_ID)
        REFERENCES ANIMAL(Animal_ID),

    CONSTRAINT FK_GROOMING_STAFF
        FOREIGN KEY (Staff_ID)
        REFERENCES STAFF(Staff_ID)
);
SELECT table_name
FROM user_tables
WHERE table_name IN ('GROOMING', 'PAYMENT');
CREATE TABLE GROOMING_CHARGES (
    Grooming_ID NUMBER,
    Payment_ID NUMBER,

    CONSTRAINT PK_GROOMING_CHARGES
        PRIMARY KEY (Grooming_ID, Payment_ID),

    CONSTRAINT FK_GROOMINGCHARGES_GROOMING
        FOREIGN KEY (Grooming_ID)
        REFERENCES GROOMING(Grooming_ID),

    CONSTRAINT FK_GROOMINGCHARGES_PAYMENT
        FOREIGN KEY (Payment_ID)
        REFERENCES PAYMENT(Payment_ID)
);
CREATE TABLE HOME_PAGE (
    User_ID NUMBER PRIMARY KEY,
    Password VARCHAR2(100) NOT NULL,
    Login VARCHAR2(50),
    Contact_Us VARCHAR2(100)
);
CREATE TABLE CUSTOMER_LOGIN (
    Owner_ID NUMBER,
    User_ID NUMBER,

    CONSTRAINT PK_CUSTOMER_LOGIN
        PRIMARY KEY (Owner_ID, User_ID),

    CONSTRAINT FK_CUSTOMERLOGIN_CUSTOMER
        FOREIGN KEY (Owner_ID)
        REFERENCES CUSTOMER(Owner_ID),

    CONSTRAINT FK_CUSTOMERLOGIN_HOME
        FOREIGN KEY (User_ID)
        REFERENCES HOME_PAGE(User_ID)
);
CREATE TABLE STAFF_LOGIN (
    Staff_ID NUMBER,
    User_ID NUMBER,

    CONSTRAINT PK_STAFF_LOGIN
        PRIMARY KEY (Staff_ID, User_ID),

    CONSTRAINT FK_STAFFLOGIN_STAFF
        FOREIGN KEY (Staff_ID)
        REFERENCES STAFF(Staff_ID),

    CONSTRAINT FK_STAFFLOGIN_HOME
        FOREIGN KEY (User_ID)
        REFERENCES HOME_PAGE(User_ID)
);
SELECT table_name
FROM user_tables
ORDER BY table_name;

SELECT 'ANIMAL' AS TABLE_NAME, COUNT(*) AS RECORD_COUNT FROM ANIMAL
UNION ALL
SELECT 'CUSTOMER', COUNT(*) FROM CUSTOMER
UNION ALL
SELECT 'ADOPTION', COUNT(*) FROM ADOPTION
UNION ALL
SELECT 'VETERINARIAN', COUNT(*) FROM VETERINARIAN
UNION ALL
SELECT 'STAFF', COUNT(*) FROM STAFF
UNION ALL
SELECT 'FOOD', COUNT(*) FROM FOOD
UNION ALL
SELECT 'FOSTER_HOME', COUNT(*) FROM FOSTER_HOME
UNION ALL
SELECT 'SHELTER', COUNT(*) FROM SHELTER
UNION ALL
SELECT 'HOME_PAGE', COUNT(*) FROM HOME_PAGE
UNION ALL
SELECT 'PAYMENT', COUNT(*) FROM PAYMENT;
INSERT INTO CUSTOMER (
    Owner_ID, First_Name, Middle_Name, Last_Name,
    Phone_No, Email, City, State, PIN_Code, Aadhar_ID
) VALUES (
    301, 'Rahul', NULL, 'Sharma',
    '9876543210', 'rahul.sharma@email.com',
    'Bengaluru', 'Karnataka', '560001', '123456789012'
);
INSERT INTO CUSTOMER (
    Owner_ID, First_Name, Middle_Name, Last_Name,
    Phone_No, Email, City, State, PIN_Code, Aadhar_ID
) VALUES (
    302, 'Ananya', 'R', 'Reddy',
    '9876543211', 'ananya.reddy@email.com',
    'Mysuru', 'Karnataka', '570001', '234567890123'
);
INSERT INTO STAFF (
    Staff_ID, Role, Email, Phone_Number, Salary,
    Aadhar_ID, DOJ, First_Name, Middle_Name, Last_Name,
    PIN_Code, City, State
) VALUES (
    401, 'Animal Caretaker', 'ravi@petcare.com',
    '9123456780', 25000, '456789012345',
    DATE '2024-01-15', 'Ravi', NULL, 'Kumar',
    '560001', 'Bengaluru', 'Karnataka'
);
INSERT INTO STAFF (
    Staff_ID, Role, Email, Phone_Number, Salary,
    Aadhar_ID, DOJ, First_Name, Middle_Name, Last_Name,
    PIN_Code, City, State
) VALUES (
    402, 'Groomer', 'meena@petcare.com',
    '9123456781', 28000, '567890123456',
    DATE '2023-06-10', 'Meena', NULL, 'Sharma',
    '560001', 'Bengaluru', 'Karnataka'
);
INSERT INTO STAFF (
    Staff_ID, Role, Email, Phone_Number, Salary,
    Aadhar_ID, DOJ, First_Name, Middle_Name, Last_Name,
    PIN_Code, City, State
) VALUES (
    403, 'Shelter Manager', 'arjun@petcare.com',
    '9123456782', 35000, '678901234567',
    DATE '2022-03-20', 'Arjun', NULL, 'Reddy',
    '560001', 'Bengaluru', 'Karnataka'
);
INSERT INTO FOOD (
    Food_Name, Food_Type, Supplier_ID, Expiry_Date,
    Quantity, Supplier_Name, Unit
) VALUES (
    'Premium Dog Food', 'Dry Food', 501,
    DATE '2027-06-30', 50, 'Pet Supplies India', 'kg'
);
INSERT INTO FOOD (
    Food_Name, Food_Type, Supplier_ID, Expiry_Date,
    Quantity, Supplier_Name, Unit
) VALUES (
    'Cat Nutrition Mix', 'Dry Food', 502,
    DATE '2027-05-15', 30, 'Healthy Pets Ltd', 'kg'
);

INSERT INTO FOOD (
    Food_Name, Food_Type, Supplier_ID, Expiry_Date,
    Quantity, Supplier_Name, Unit
) VALUES (
    'Fresh Pet Food', 'Wet Food', 503,
    DATE '2027-01-20', 20, 'Fresh Paws Foods', 'kg'
);
INSERT INTO FOSTER_HOME (
    Foster_ID, Phone_Number, Availability_Status,
    Email, Capacity, PIN_Code, State, City
) VALUES (
    601, '9000000001', 'Available',
    'foster1@email.com', 3, '560001',
    'Karnataka', 'Bengaluru'
);

INSERT INTO FOSTER_HOME (
    Foster_ID, Phone_Number, Availability_Status,
    Email, Capacity, PIN_Code, State, City
) VALUES (
    602, '9000000002', 'Available',
    'foster2@email.com', 2, '570001',
    'Karnataka', 'Mysuru'
);


-- ============================================
-- SHELTER DATA
-- ============================================

INSERT INTO SHELTER (
    Shelter_ID, Shelter_Name, Location, Capacity,
    Contact_Number, PIN_Code, State, City
) VALUES (
    701, 'Happy Paws Shelter', 'Koramangala',
    50, '8000000001', '560034',
    'Karnataka', 'Bengaluru'
);

INSERT INTO SHELTER (
    Shelter_ID, Shelter_Name, Location, Capacity,
    Contact_Number, PIN_Code, State, City
) VALUES (
    702, 'Animal Care Center', 'Indiranagar',
    40, '8000000002', '560038',
    'Karnataka', 'Bengaluru'
);


-- ============================================
-- PAYMENT DATA
-- ============================================

INSERT INTO PAYMENT (
    Payment_ID, Payment_Date, Payment_Method,
    Receipt_Number, Amount, Payment_Status, Transaction_ID
) VALUES (
    801, DATE '2026-11-01', 'UPI',
    'REC001', 1500, 'Completed', 'TXN1001'
);

INSERT INTO PAYMENT (
    Payment_ID, Payment_Date, Payment_Method,
    Receipt_Number, Amount, Payment_Status, Transaction_ID
) VALUES (
    802, DATE '2026-11-02', 'Card',
    'REC002', 2000, 'Completed', 'TXN1002'
);


-- ============================================
-- HOME_PAGE DATA
-- ============================================

INSERT INTO HOME_PAGE (
    User_ID, Password, Login, Contact_Us
) VALUES (
    901, 'customer123', 'Customer',
    'support@petcare.com'
);

INSERT INTO HOME_PAGE (
    User_ID, Password, Login, Contact_Us
) VALUES (
    902, 'staff123', 'Staff',
    'support@petcare.com'
);

COMMIT;

SELECT COUNT(*) FROM CUSTOMER;
SELECT COUNT(*) FROM STAFF;
SELECT COUNT(*) FROM FOOD;
SELECT COUNT(*) FROM FOSTER_HOME;
SELECT COUNT(*) FROM SHELTER;
SELECT COUNT(*) FROM PAYMENT;
SELECT COUNT(*) FROM HOME_PAGE;

SELECT Appointment_ID, Animal_ID, Vet_ID
FROM APPOINTMENT
ORDER BY Appointment_ID;
SELECT Vet_ID, First_Name, Last_Name
FROM VETERINARIAN
ORDER BY Vet_ID;

-- ============================================
-- ADOPTION DATA
-- ============================================

INSERT INTO ADOPTION VALUES
(1001, DATE '2026-10-15', 2500, 'Suitable home environment', 101, 301);

INSERT INTO ADOPTION VALUES
(1002, DATE '2026-10-20', 3000, 'Family adoption', 102, 302);


-- ============================================
-- FEEDING SCHEDULE DATA
-- ============================================

INSERT INTO FEEDING_SCHEDULE VALUES
(1101, '08:00 AM', 2, 'Twice Daily',
 'Serve with fresh water', 101, 'Premium Dog Food');

INSERT INTO FEEDING_SCHEDULE VALUES
(1102, '09:00 AM', 1, 'Twice Daily',
 'Keep food bowl clean', 102, 'Cat Nutrition Mix');

INSERT INTO FEEDING_SCHEDULE VALUES
(1103, '08:30 AM', 1, 'Once Daily',
 'Serve fresh food', 103, 'Fresh Pet Food');


-- ============================================
-- GROOMING DATA
-- ============================================

INSERT INTO GROOMING VALUES
(1201, DATE '2026-11-01', 'Regular grooming session',
 'Full Grooming', 101, 402);

INSERT INTO GROOMING VALUES
(1202, DATE '2026-11-03', 'Nail trimming completed',
 'Nail Care', 102, 402);


-- ============================================
-- EMERGENCY CASE DATA
-- ============================================

INSERT INTO EMERGENCY_CASE VALUES
(1301, DATE '2026-10-25', 'Injury',
 'Minor leg injury', 'First aid and examination',
 201, 101, 'Recovered', 'Low');

INSERT INTO EMERGENCY_CASE VALUES
(1302, DATE '2026-11-02', 'Illness',
 'Sudden loss of appetite', 'Medical examination',
 203, 102, 'Under Observation', 'Medium');


-- ============================================
-- MEDICINE DATA
-- ============================================

INSERT INTO MEDICINE VALUES
(1401, 'Antibiotic Tablets', 20, 15.50,
 DATE '2027-12-31', 301, 'Tablet', '1 tablet daily');

INSERT INTO MEDICINE VALUES
(1402, 'Vitamin Syrup', 10, 120.00,
 DATE '2027-10-31', 302, 'Syrup', '5 ml daily');


-- ============================================
-- FOSTERED_BY DATA
-- ============================================

INSERT INTO FOSTERED_BY VALUES (101, 601);
INSERT INTO FOSTERED_BY VALUES (102, 602);


-- ============================================
-- CARES_FOR DATA
-- ============================================

INSERT INTO CARES_FOR VALUES (401, 101);
INSERT INTO CARES_FOR VALUES (401, 102);
INSERT INTO CARES_FOR VALUES (402, 103);


-- ============================================
-- HOUSES DATA
-- ============================================

INSERT INTO HOUSES VALUES (101, 701);
INSERT INTO HOUSES VALUES (102, 701);
INSERT INTO HOUSES VALUES (103, 702);


-- ============================================
-- USES DATA
-- ============================================
-- Links existing treatments with the new medicines

INSERT INTO USES VALUES (1401, 401);
INSERT INTO USES VALUES (1402, 402);


-- ============================================
-- MEDICINE_BILLS DATA
-- ============================================

INSERT INTO MEDICINE_BILLS VALUES (1401, 801);
INSERT INTO MEDICINE_BILLS VALUES (1402, 802);


-- ============================================
-- GROOMING_CHARGES DATA
-- ============================================

INSERT INTO GROOMING_CHARGES VALUES (1201, 801);
INSERT INTO GROOMING_CHARGES VALUES (1202, 802);


-- ============================================
-- CUSTOMER_LOGIN DATA
-- ============================================

INSERT INTO CUSTOMER_LOGIN VALUES (301, 901);


-- ============================================
-- STAFF_LOGIN DATA
-- ============================================

INSERT INTO STAFF_LOGIN VALUES (401, 902);

COMMIT;

SELECT Treatment_ID, Appointment_ID
FROM TREATMENT
ORDER BY Treatment_ID;

-- ============================================
-- USES DATA
-- ============================================

INSERT INTO USES (Medicine_ID, Treatment_ID)
VALUES (1401, 501);

INSERT INTO USES (Medicine_ID, Treatment_ID)
VALUES (1402, 502);

COMMIT;
SELECT table_name, num_rows
FROM user_tables
WHERE table_name IN (
    'ADOPTION',
    'FEEDING_SCHEDULE',
    'GROOMING',
    'EMERGENCY_CASE',
    'MEDICINE',
    'FOSTERED_BY',
    'CARES_FOR',
    'HOUSES',
    'USES',
    'MEDICINE_BILLS',
    'GROOMING_CHARGES',
    'CUSTOMER_LOGIN',
    'STAFF_LOGIN'
)
ORDER BY table_name;

SELECT 'ADOPTION' AS TABLE_NAME, COUNT(*) AS RECORD_COUNT FROM ADOPTION
UNION ALL
SELECT 'CARES_FOR', COUNT(*) FROM CARES_FOR
UNION ALL
SELECT 'CUSTOMER_LOGIN', COUNT(*) FROM CUSTOMER_LOGIN
UNION ALL
SELECT 'EMERGENCY_CASE', COUNT(*) FROM EMERGENCY_CASE
UNION ALL
SELECT 'FEEDING_SCHEDULE', COUNT(*) FROM FEEDING_SCHEDULE
UNION ALL
SELECT 'FOSTERED_BY', COUNT(*) FROM FOSTERED_BY
UNION ALL
SELECT 'GROOMING', COUNT(*) FROM GROOMING
UNION ALL
SELECT 'GROOMING_CHARGES', COUNT(*) FROM GROOMING_CHARGES
UNION ALL
SELECT 'HOUSES', COUNT(*) FROM HOUSES
UNION ALL
SELECT 'MEDICINE', COUNT(*) FROM MEDICINE
UNION ALL
SELECT 'MEDICINE_BILLS', COUNT(*) FROM MEDICINE_BILLS
UNION ALL
SELECT 'STAFF_LOGIN', COUNT(*) FROM STAFF_LOGIN
UNION ALL
SELECT 'USES', COUNT(*) FROM USES;

INSERT INTO USES (Medicine_ID, Treatment_ID)
VALUES (1401, 501);

INSERT INTO USES (Medicine_ID, Treatment_ID)
VALUES (1402, 502);

COMMIT;
SELECT * FROM USES;

SELECT
    table_name,
    constraint_name,
    r_constraint_name
FROM user_constraints
WHERE constraint_type = 'R'
ORDER BY table_name;

SELECT view_name
FROM user_views
ORDER BY view_name;

CREATE OR REPLACE VIEW ADOPTION_DETAILS AS
SELECT
    A.Adoption_ID,
    A.Adoption_Date,
    A.Adoption_Fee,
    A.Reason,
    AN.Animal_ID,
    AN.Name AS Animal_Name,
    AN.Species,
    C.Owner_ID,
    C.First_Name || ' ' || C.Last_Name AS Owner_Name,
    C.Phone_No AS Owner_Phone
FROM ADOPTION A
JOIN ANIMAL AN
    ON A.Animal_ID = AN.Animal_ID
JOIN CUSTOMER C
    ON A.Owner_ID = C.Owner_ID;
    
CREATE OR REPLACE VIEW FEEDING_SCHEDULE_DETAILS AS
SELECT
    FS.Schedule_ID,
    AN.Name AS Animal_Name,
    AN.Species,
    F.Food_Name,
    F.Food_Type,
    FS.Feeding_Time,
    FS.Quantity,
    F.Unit,
    FS.Frequency,
    FS.Instructions
FROM FEEDING_SCHEDULE FS
JOIN ANIMAL AN
    ON FS.Animal_ID = AN.Animal_ID
JOIN FOOD F
    ON FS.Food_Name = F.Food_Name;
    
CREATE OR REPLACE VIEW GROOMING_DETAILS AS
SELECT
    G.Grooming_ID,
    G.Grooming_Date,
    G.Grooming_Type,
    G.Remarks,
    AN.Name AS Animal_Name,
    S.First_Name || ' ' || S.Last_Name AS Staff_Name,
    S.Role AS Staff_Role
FROM GROOMING G
JOIN ANIMAL AN
    ON G.Animal_ID = AN.Animal_ID
JOIN STAFF S
    ON G.Staff_ID = S.Staff_ID;
SELECT * FROM ADOPTION_DETAILS;
SELECT * FROM FEEDING_SCHEDULE_DETAILS;
SELECT * FROM GROOMING_DETAILS;
CREATE OR REPLACE PROCEDURE ADD_ADOPTION (
    p_adoption_id   IN NUMBER,
    p_adoption_date IN DATE,
    p_adoption_fee  IN NUMBER,
    p_reason        IN VARCHAR2,
    p_animal_id     IN NUMBER,
    p_owner_id      IN NUMBER
)
AS
BEGIN
    INSERT INTO ADOPTION (
        Adoption_ID,
        Adoption_Date,
        Adoption_Fee,
        Reason,
        Animal_ID,
        Owner_ID
    )
    VALUES (
        p_adoption_id,
        p_adoption_date,
        p_adoption_fee,
        p_reason,
        p_animal_id,
        p_owner_id
    );

    COMMIT;

    DBMS_OUTPUT.PUT_LINE('Adoption record added successfully.');
END;
/

SET SERVEROUTPUT ON;

BEGIN
    ADD_ADOPTION(
        1003,
        DATE '2026-11-09',
        2800,
        'Approved for adoption',
        103,
        303
    );
END;
/

SELECT * 
FROM ADOPTION
ORDER BY Adoption_ID;

CREATE OR REPLACE PROCEDURE ADD_GROOMING (
    p_grooming_id   IN NUMBER,
    p_grooming_date IN DATE,
    p_remarks       IN VARCHAR2,
    p_grooming_type IN VARCHAR2,
    p_animal_id     IN NUMBER,
    p_staff_id      IN NUMBER
)
AS
BEGIN
    INSERT INTO GROOMING (
        Grooming_ID,
        Grooming_Date,
        Remarks,
        Grooming_Type,
        Animal_ID,
        Staff_ID
    )
    VALUES (
        p_grooming_id,
        p_grooming_date,
        p_remarks,
        p_grooming_type,
        p_animal_id,
        p_staff_id
    );

    COMMIT;

    DBMS_OUTPUT.PUT_LINE('Grooming record added successfully.');
END;
/
SET SERVEROUTPUT ON;

BEGIN
    ADD_GROOMING(
        1203,
        DATE '2026-11-09',
        'Routine coat cleaning completed',
        'Basic Grooming',
        103,
        402
    );
END;
/
SELECT * 
FROM GROOMING
ORDER BY Grooming_ID;

CREATE OR REPLACE TRIGGER PREVENT_DUPLICATE_ADOPTION
BEFORE INSERT ON ADOPTION
FOR EACH ROW
DECLARE
    v_count NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO v_count
    FROM ADOPTION
    WHERE Animal_ID = :NEW.Animal_ID;

    IF v_count > 0 THEN
        RAISE_APPLICATION_ERROR(
            -20002,
            'This animal already has an adoption record.'
        );
    END IF;
END;
/

INSERT INTO ADOPTION (
    Adoption_ID,
    Adoption_Date,
    Adoption_Fee,
    Reason,
    Animal_ID,
    Owner_ID
)
VALUES (
    1004,
    DATE '2026-11-09',
    3000,
    'Testing duplicate adoption',
    101,
    302
);
SELECT *
FROM ADOPTION
ORDER BY Adoption_ID;

SELECT table_name, column_name, data_type
FROM user_tab_columns
WHERE table_name IN (
    'APPOINTMENT',
    'GROOMING',
    'FEEDING_SCHEDULE',
    'MEDICAL_RECORD'
)
ORDER BY table_name, column_id;

SELECT table_name, column_name
FROM user_tab_columns
WHERE table_name IN ('VETERINARIAN', 'STAFF')
ORDER BY table_name, column_id;


SELECT VET_ID, FIRST_NAME, LAST_NAME
FROM VETERINARIAN
ORDER BY VET_ID;

SELECT STAFF_ID, FIRST_NAME, LAST_NAME
FROM STAFF
ORDER BY STAFF_ID;

select * from APPOINTMENT

DELETE FROM STAFF
WHERE STAFF_ID = '404';
COMMIT