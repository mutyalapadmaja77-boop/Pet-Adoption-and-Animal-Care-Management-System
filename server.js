require('dotenv').config();

const express = require('express');
const cors = require('cors');
const oracledb = require('oracledb');

const app = express();

app.use(cors());
app.use(express.json());
app.use(express.static('public'));

const db = {
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
  connectString: process.env.DB_CONNECT_STRING
};

// Database query function
async function q(sql, binds = {}) {
  let connection;

  try {
    connection = await oracledb.getConnection(db);

    return await connection.execute(sql, binds, {
      outFormat: oracledb.OUT_FORMAT_OBJECT,
      autoCommit: true
    });

  } finally {
    if (connection) {
      await connection.close();
    }
  }
}

// Safe table names for listing records
const safe = {
  animals: 'ANIMAL',
  customers: 'CUSTOMER',
  staff: 'STAFF',
  veterinarians: 'VETERINARIAN',
  food: 'FOOD',
  shelters: 'SHELTER',
  fosterHomes: 'FOSTER_HOME',
  appointments: 'APPOINTMENT',
  medical: 'MEDICAL_RECORD',
  treatments: 'TREATMENT',
  vaccinations: 'VACCINATION',
  emergencies: 'EMERGENCY_CASE',
  medicines: 'MEDICINE',
  payments: 'PAYMENT',
  feeding: 'FEEDING_SCHEDULE',
  grooming: 'GROOMING'
};


// ================= LOGIN =================

app.post('/api/login', async (req, res) => {
  try {
    const role = String(req.body.role || '').toLowerCase();
    const id = Number(req.body.id);

    if (!Number.isInteger(id) || id <= 0) {
      return res.status(400).json({
        valid: false,
        error: 'Invalid ID. Please enter a valid login ID.'
      });
    }

    let table;
    let preferred;

    if (role === 'customer') {
      table = 'CUSTOMER';
      preferred = ['OWNER_ID', 'CUSTOMER_ID', 'USER_ID'];
    } else if (role === 'staff') {
      table = 'STAFF';
      preferred = ['STAFF_ID', 'USER_ID'];
    } else if (role === 'vet') {
      table = 'VETERINARIAN';
      preferred = ['VET_ID', 'USER_ID'];
    } else {
      return res.status(400).json({
        valid: false,
        error: 'Invalid ID. Please enter a valid login ID.'
      });
    }

    const meta = await q(
      `SELECT COLUMN_NAME
       FROM USER_TAB_COLUMNS
       WHERE TABLE_NAME = :tableName`,
      { tableName: table }
    );

    const columns = meta.rows.map(r => r.COLUMN_NAME);

    const column = preferred.find(c => columns.includes(c));

    if (!column) {
      throw new Error('Login ID column not found for ' + table);
    }

    const result = await q(
      `SELECT 1 FROM ${table} WHERE ${column} = :loginId`,
      { loginId: id }
    );

    if (!result.rows.length) {
      return res.status(401).json({
        valid: false,
        error: 'Invalid ID. Please enter a valid login ID.'
      });
    }

    res.json({
      valid: true,
      id
    });

  } catch (e) {
    res.status(500).json({
      valid: false,
      error: e.message
    });
  }
});


// ================= NEXT ID =================

async function nextId(table, column) {
  const result = await q(
    `SELECT NVL(MAX(${column}), 0) + 1 AS NEXT_ID FROM ${table}`
  );

  return Number(result.rows[0].NEXT_ID);
}


// ================= CUSTOMER REGISTRATION =================

app.post('/api/register/customer', async (req, res) => {
  try {
    const a = req.body;

    const id = await nextId('CUSTOMER', 'OWNER_ID');

    await q(
      `INSERT INTO CUSTOMER
      (
        OWNER_ID,
        FIRST_NAME,
        MIDDLE_NAME,
        LAST_NAME,
        PHONE_NO,
        EMAIL,
        CITY,
        STATE,
        PIN_CODE,
        AADHAR_ID
      )
      VALUES
      (
        :ownerId,
        :firstName,
        :middleName,
        :lastName,
        :phoneNumber,
        :emailAddress,
        :cityName,
        :stateName,
        :pinCode,
        :aadharNumber
      )`,
      {
        ownerId: id,
        firstName: a.first,
        middleName: a.middle || null,
        lastName: a.last,
        phoneNumber: a.phone,
        emailAddress: a.email,
        cityName: a.city || null,
        stateName: a.state || null,
        pinCode: a.pin || null,
        aadharNumber: a.aadhar || null
      }
    );

    res.json({
      message: 'Registration successful',
      id
    });

  } catch (e) {
    res.status(400).json({
      error: e.message
    });
  }
});


// ================= STAFF REGISTRATION =================

app.post('/api/register/staff', async (req, res) => {
  try {
    const a = req.body;

    const id = await nextId('STAFF', 'STAFF_ID');

    await q(
      `INSERT INTO STAFF
      (
        STAFF_ID,
        ROLE,
        EMAIL,
        PHONE_NUMBER,
        SALARY,
        AADHAR_ID,
        DOJ,
        FIRST_NAME,
        MIDDLE_NAME,
        LAST_NAME,
        PIN_CODE,
        CITY,
        STATE
      )
      VALUES
      (
        :staffId,
        :staffRole,
        :emailAddress,
        :phoneNumber,
        :salaryAmount,
        :aadharNumber,
        TO_DATE(:joiningDate, 'YYYY-MM-DD'),
        :firstName,
        :middleName,
        :lastName,
        :pinCode,
        :cityName,
        :stateName
      )`,
      {
        staffId: id,
        staffRole: a.roleName,
        emailAddress: a.email,
        phoneNumber: a.phone,
        salaryAmount: a.salary ? +a.salary : null,
        aadharNumber: a.aadhar || null,
        joiningDate: a.doj,
        firstName: a.first,
        middleName: a.middle || null,
        lastName: a.last,
        pinCode: a.pin || null,
        cityName: a.city || null,
        stateName: a.state || null
      }
    );

    res.json({
      message: 'Registration successful',
      id
    });

  } catch (e) {
    res.status(400).json({
      error: e.message
    });
  }
});


// ================= VETERINARIAN REGISTRATION =================

app.post('/api/register/vet', async (req, res) => {
  try {
    const a = req.body;

    const id = await nextId('VETERINARIAN', 'VET_ID');

    await q(
      `INSERT INTO VETERINARIAN
      (
        VET_ID,
        FIRST_NAME,
        MIDDLE_NAME,
        LAST_NAME,
        SPECIALIZATION,
        LICENSE_NO,
        PHONE_NO,
        EMAIL,
        DOJ
      )
      VALUES
      (
        :vetId,
        :firstName,
        :middleName,
        :lastName,
        :specializationName,
        :licenseNumber,
        :phoneNumber,
        :emailAddress,
        TO_DATE(:joiningDate, 'YYYY-MM-DD')
      )`,
      {
        vetId: id,
        firstName: a.first,
        middleName: a.middle || null,
        lastName: a.last,
        specializationName: a.specialization,
        licenseNumber: a.license,
        phoneNumber: a.phone,
        emailAddress: a.email,
        joiningDate: a.doj
      }
    );

    res.json({
      message: 'Registration successful',
      id
    });

  } catch (e) {
    res.status(400).json({
      error: e.message
    });
  }
});


// ================= LIST DATA =================

app.get('/api/list/:name', async (req, res) => {
  try {
    const table = safe[req.params.name];

    if (!table) {
      throw new Error('Unknown resource');
    }

    const result = await q(
      `SELECT * FROM ${table} ORDER BY 1 DESC`
    );

    res.json(result.rows);

  } catch (e) {
    res.status(500).json({
      error: e.message
    });
  }
});


// ================= AVAILABLE ANIMALS =================

app.get('/api/available-animals', async (req, res) => {
  try {
    const result = await q(
      `SELECT *
       FROM ANIMAL
       WHERE UPPER(NVL(STATUS, 'AVAILABLE')) = 'AVAILABLE'
       ORDER BY ANIMAL_ID`
    );

    res.json(result.rows);

  } catch (e) {
    res.status(500).json({
      error: e.message
    });
  }
});


// ================= CUSTOMER ANIMALS =================

app.get('/api/customer/:id/animals', async (req, res) => {
  try {
    const result = await q(
      `SELECT
         AN.*,
         A.ADOPTION_ID,
         A.ADOPTION_DATE,
         A.ADOPTION_FEE
       FROM ADOPTION A
       JOIN ANIMAL AN
       ON AN.ANIMAL_ID = A.ANIMAL_ID
       WHERE A.OWNER_ID = :ownerId
       ORDER BY A.ADOPTION_DATE DESC`,
      {
        ownerId: +req.params.id
      }
    );

    res.json(result.rows);

  } catch (e) {
    res.status(500).json({
      error: e.message
    });
  }
});


// ================= CUSTOMER CARE HISTORY =================

app.get('/api/customer/:id/care/:animal', async (req, res) => {
  try {
    const animalId = +req.params.animal;

    const [v, m, g, f, h, fo] = await Promise.all([

      q(
        'SELECT * FROM VACCINATION WHERE ANIMAL_ID = :animalId',
        { animalId }
      ),

      q(
        'SELECT * FROM MEDICAL_RECORD WHERE ANIMAL_ID = :animalId',
        { animalId }
      ),

      q(
        'SELECT * FROM GROOMING WHERE ANIMAL_ID = :animalId',
        { animalId }
      ),

      q(
        'SELECT * FROM FEEDING_SCHEDULE WHERE ANIMAL_ID = :animalId',
        { animalId }
      ),

      q(
        `SELECT S.*
         FROM SHELTER S
         JOIN HOUSES H
         ON H.SHELTER_ID = S.SHELTER_ID
         WHERE H.ANIMAL_ID = :animalId`,
        { animalId }
      ),

      q(
        `SELECT F.*
         FROM FOSTER_HOME F
         JOIN FOSTERED_BY B
         ON B.FOSTER_ID = F.FOSTER_ID
         WHERE B.ANIMAL_ID = :animalId`,
        { animalId }
      )
    ]);

    res.json({
      vaccinations: v.rows,
      medical: m.rows,
      grooming: g.rows,
      feeding: f.rows,
      shelters: h.rows,
      fosterHomes: fo.rows
    });

  } catch (e) {
    res.status(500).json({
      error: e.message
    });
  }
});


// ================= GENERIC INSERT FUNCTION =================

function insert(path, sql, map) {
  app.post(path, async (req, res) => {
    try {
      const binds = map(req.body);

      await q(sql, binds);

      res.json({
        message: 'Record saved successfully'
      });

    } catch (e) {
      res.status(400).json({
        error: e.message
      });
    }
  });
}


// ================= ADOPTIONS =================

insert(
  '/api/adoptions',

  `INSERT INTO ADOPTION
  (
    ADOPTION_ID,
    ADOPTION_DATE,
    ADOPTION_FEE,
    REASON,
    ANIMAL_ID,
    OWNER_ID
  )
  VALUES
  (
    :adoptionId,
    TO_DATE(:adoptionDate, 'YYYY-MM-DD'),
    :adoptionFee,
    :adoptionReason,
    :animalId,
    :ownerId
  )`,

  a => ({
    adoptionId: +a.id,
    adoptionDate: a.date,
    adoptionFee: +a.fee,
    adoptionReason: a.reason,
    animalId: +a.animal,
    ownerId: +a.owner
  })
);


// ================= APPOINTMENTS =================
// ORA-01745 FIX:
// Changed :date and :time to safer bind variable names.

insert(
  '/api/appointments',

  `INSERT INTO APPOINTMENT
  (
    APPOINTMENT_ID,
    APPOINTMENT_DATE,
    APPOINTMENT_TIME,
    REASON,
    STATUS,
    REMARKS,
    VET_NAME,
    ANIMAL_ID,
    VET_ID
  )
  VALUES
  (
    :appointmentId,
    TO_DATE(:appointmentDate, 'YYYY-MM-DD'),
    :appointmentTime,
    :appointmentReason,
    :appointmentStatus,
    :appointmentRemarks,
    :veterinarianName,
    :animalId,
    :veterinarianId
  )`,

  a => ({
    appointmentId: +a.id,
    appointmentDate: a.date,
    appointmentTime: a.time,
    appointmentReason: a.reason,
    appointmentStatus: a.status,
    appointmentRemarks: a.remarks,
    veterinarianName: a.vetName,
    animalId: +a.animal,
    veterinarianId: +a.vet
  })
);


// ================= MEDICAL RECORDS =================

insert(
  '/api/medical',

  `INSERT INTO MEDICAL_RECORD
  (
    RECORD_ID,
    DIAGNOSIS,
    SYMPTOMS,
    MEDICAL_DATE,
    NOTES,
    HEALTH_STATUS,
    VET_ID,
    ANIMAL_ID,
    VET_NAME
  )
  VALUES
  (
    :recordId,
    :diagnosis,
    :symptoms,
    TO_DATE(:medicalDate, 'YYYY-MM-DD'),
    :notes,
    :healthStatus,
    :vetId,
    :animalId,
    :veterinarianName
  )`,

  a => ({
    recordId: +a.id,
    diagnosis: a.diagnosis,
    symptoms: a.symptoms,
    medicalDate: a.date,
    notes: a.notes,
    healthStatus: a.status,
    vetId: +a.vet,
    animalId: +a.animal,
    veterinarianName: a.vetName
  })
);


// ================= VACCINATIONS =================

insert(
  '/api/vaccinations',

  `INSERT INTO VACCINATION
  (
    VACCINATION_ID,
    VACCINE_NAME,
    NEXT_DUE_DATE,
    ANIMAL_ID,
    DOSE,
    REMARKS
  )
  VALUES
  (
    :vaccinationId,
    :vaccineName,
    TO_DATE(:dueDate, 'YYYY-MM-DD'),
    :animalId,
    :doseAmount,
    :vaccinationRemarks
  )`,

  a => ({
    vaccinationId: +a.id,
    vaccineName: a.name,
    dueDate: a.due,
    animalId: +a.animal,
    doseAmount: a.dose,
    vaccinationRemarks: a.remarks
  })
);


// ================= TREATMENTS =================

insert(
  '/api/treatments',

  `INSERT INTO TREATMENT
  (
    TREATMENT_ID,
    TREATMENT_DATE,
    DESCRIPTION,
    RESULT,
    APPOINTMENT_ID,
    ANIMAL_ID,
    VET_ID
  )
  VALUES
  (
    :treatmentId,
    TO_DATE(:treatmentDate, 'YYYY-MM-DD'),
    :treatmentDescription,
    :treatmentResult,
    :appointmentId,
    :animalId,
    :vetId
  )`,

  a => ({
    treatmentId: +a.id,
    treatmentDate: a.date,
    treatmentDescription: a.description,
    treatmentResult: a.result,
    appointmentId: +a.appointment,
    animalId: +a.animal,
    vetId: +a.vet
  })
);


// ================= EMERGENCY CASES =================

insert(
  '/api/emergencies',

  `INSERT INTO EMERGENCY_CASE
  (
    EMERGENCY_ID,
    EMERGENCY_DATE,
    EMERGENCY_TYPE,
    DESCRIPTION,
    ACTION_TAKEN,
    VET_ID,
    ANIMAL_ID,
    OUTCOME,
    SEVERITY
  )
  VALUES
  (
    :emergencyId,
    TO_DATE(:emergencyDate, 'YYYY-MM-DD'),
    :emergencyType,
    :emergencyDescription,
    :actionTaken,
    :vetId,
    :animalId,
    :outcome,
    :severity
  )`,

  a => ({
    emergencyId: +a.id,
    emergencyDate: a.date,
    emergencyType: a.type,
    emergencyDescription: a.description,
    actionTaken: a.action,
    vetId: +a.vet,
    animalId: +a.animal,
    outcome: a.outcome,
    severity: a.severity
  })
);


// ================= FEEDING SCHEDULE =================

insert(
  '/api/feeding',

  `INSERT INTO FEEDING_SCHEDULE
  (
    SCHEDULE_ID,
    FEEDING_TIME,
    QUANTITY,
    FREQUENCY,
    INSTRUCTIONS,
    ANIMAL_ID,
    FOOD_NAME
  )
  VALUES
  (
    :scheduleId,
    :feedingTime,
    :quantity,
    :feedingFrequency,
    :feedingInstructions,
    :animalId,
    :foodName
  )`,

  a => ({
    scheduleId: +a.id,
    feedingTime: a.time,
    quantity: +a.quantity,
    feedingFrequency: a.frequency,
    feedingInstructions: a.instructions,
    animalId: +a.animal,
    foodName: a.food
  })
);


// ================= GROOMING =================

insert(
  '/api/grooming',

  `INSERT INTO GROOMING
  (
    GROOMING_ID,
    GROOMING_DATE,
    REMARKS,
    GROOMING_TYPE,
    ANIMAL_ID,
    STAFF_ID
  )
  VALUES
  (
    :groomingId,
    TO_DATE(:groomingDate, 'YYYY-MM-DD'),
    :groomingRemarks,
    :groomingType,
    :animalId,
    :staffId
  )`,

  a => ({
    groomingId: +a.id,
    groomingDate: a.date,
    groomingRemarks: a.remarks,
    groomingType: a.type,
    animalId: +a.animal,
    staffId: +a.staff
  })
);


// ================= PAYMENTS =================

insert(
  '/api/payments',

  `INSERT INTO PAYMENT
  (
    PAYMENT_ID,
    PAYMENT_DATE,
    PAYMENT_METHOD,
    RECEIPT_NUMBER,
    AMOUNT,
    PAYMENT_STATUS,
    TRANSACTION_ID
  )
  VALUES
  (
    :paymentId,
    TO_DATE(:paymentDate, 'YYYY-MM-DD'),
    :paymentMethod,
    :receiptNumber,
    :paymentAmount,
    :paymentStatus,
    :transactionId
  )`,

  a => ({
    paymentId: +a.id,
    paymentDate: a.date,
    paymentMethod: a.method,
    receiptNumber: a.receipt,
    paymentAmount: +a.amount,
    paymentStatus: a.status,
    transactionId: a.transaction
  })
);


// ================= ADD ANIMAL =================

app.post('/api/animals', async (req, res) => {
  try {
    const a = req.body;

    await q(
      `INSERT INTO ANIMAL
      (
        ANIMAL_ID,
        NAME,
        SPECIES,
        BREED,
        GENDER,
        DOB,
        COLOR,
        ARRIVAL_DATE,
        STATUS
      )
      VALUES
      (
        :animalId,
        :animalName,
        :speciesName,
        :breedName,
        :animalGender,
        TO_DATE(:birthDate, 'YYYY-MM-DD'),
        :animalColor,
        TO_DATE(:arrivalDate, 'YYYY-MM-DD'),
        :animalStatus
      )`,

      {
        animalId: +a.id,
        animalName: a.name,
        speciesName: a.species,
        breedName: a.breed,
        animalGender: a.gender,
        birthDate: a.dob,
        animalColor: a.color,
        arrivalDate: a.arrivalDate,
        animalStatus: a.status
      }
    );

    res.json({
      message: 'Animal added successfully'
    });

  } catch (e) {
    res.status(400).json({
      error: e.message
    });
  }
});


// ================= CUSTOMER LIST =================

app.get('/api/list/customers', async (req, res) => {
  try {
    const result = await q(
      `SELECT
        OWNER_ID,
        FIRST_NAME,
        MIDDLE_NAME,
        LAST_NAME,
        PHONE_NO,
        EMAIL,
        CITY,
        STATE,
        PIN_CODE,
        AADHAR_ID
       FROM CUSTOMER
       ORDER BY OWNER_ID`
    );

    res.json(result.rows);

  } catch (e) {
    res.status(500).json({
      error: e.message
    });
  }
});


// ================= VETERINARIAN LIST =================

app.get('/api/list/veterinarians', async (req, res) => {
  try {
    const result = await q(
      `SELECT
        VET_ID,
        FIRST_NAME,
        MIDDLE_NAME,
        LAST_NAME,
        SPECIALIZATION,
        LICENSE_NO,
        PHONE_NO,
        EMAIL,
        DOJ
       FROM VETERINARIAN
       ORDER BY VET_ID`
    );

    res.json(result.rows);

  } catch (e) {
    res.status(500).json({
      error: e.message
    });
  }
});


// ================= START SERVER =================

const PORT = process.env.PORT || 3000;

app.listen(PORT, () => {
  console.log('Running on http://localhost:' + PORT);
});