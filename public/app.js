const app = document.querySelector('#app'),
      nav = document.querySelector('#nav');

let role = null,
    userId = null;

const api = async (p, o) => {
  const r = await fetch(p, o);
  const d = await r.json();

  if (!r.ok) throw Error(d.error || 'Request failed');

  return d;
};

const val = v =>
  v == null ? '' : String(v)
    .replace('T00:00:00.000Z', '')
    .slice(0, 19);

function table(rows) {
  if (!rows?.length) {
    return '<p class="small">No records found.</p>';
  }

  const c = Object.keys(rows[0]);

  return `
    <div class="table-wrap">
      <table>
        <thead>
          <tr>
            ${c.map(x => `<th>${x.replaceAll('_', ' ')}</th>`).join('')}
          </tr>
        </thead>
        <tbody>
          ${rows.map(r => `
            <tr>
              ${c.map(x => `<td>${val(r[x])}</td>`).join('')}
            </tr>
          `).join('')}
        </tbody>
      </table>
    </div>
  `;
}

function setNav(items) {
  nav.innerHTML =
    items.map(([t, f], index) =>
      `<button class="${index === 0 ? 'active-tab' : ''}">${t}</button>`
    ).join('') +
    '<button>Logout</button>';

  [...nav.querySelectorAll('button')].forEach((b, i) => {
    b.onclick = () => {
      if (i === items.length) {
        home();
      } else {
        // Remove the highlight from all navigation tabs
        [...nav.querySelectorAll('button')].forEach(btn => {
          btn.classList.remove('active-tab');
        });

        // Highlight the currently selected tab
        b.classList.add('active-tab');

        // Open the selected page
        items[i][1]();
      }
    };
  });
}

function home() {
  role = null;
  userId = null;
  nav.innerHTML = '';

  app.innerHTML = `
    <div class="hero">
      <h2>Welcome to Pet Adoption & Animal Care Management</h2>

      <p>
        Manage the complete journey of an animal—from care and treatment
        to adoption.
      </p>

      <div class="grid">

        <div class="card role">
          <h3>👤 Customer</h3>
          <p>Browse animals, adopt and track your pet's care information.</p>
          <button class="primary" onclick="login('customer')">
            Customer Login
          </button>
          <button onclick="register('customer')">
            New Customer Registration
          </button>
        </div>

        <div class="card role">
          <h3>👨‍💼 Staff</h3>
          <p>Manage animals, food, feeding, grooming and appointments.</p>
          <button class="primary" onclick="login('staff')">
            Staff Login
          </button>
          <button onclick="register('staff')">
            New Staff Registration
          </button>
        </div>

        <div class="card role">
          <h3>🩺 Veterinarian</h3>
          <p>Handle appointments, treatment, vaccination and emergencies.</p>
          <button class="primary" onclick="login('vet')">
            Veterinarian Login
          </button>
          <button onclick="register('vet')">
            New Veterinarian Registration
          </button>
        </div>

      </div>

      <div class="panel">
        <h3>📞 Contact Us</h3>
        <p>
          For assistance, contact us at
          <strong>+91 9493078123</strong> or
          <strong>+91 9440307123</strong>.
        </p>
      </div>
    </div>
  `;
}


/* =========================
   REGISTRATION
========================= */

window.register = r => {

  const configs = {

    customer: {
      title: 'New Customer Registration',
      endpoint: '/api/register/customer',
      fields: [
        ['first', 'text', 'First Name'],
        ['middle', 'text', 'Middle Name (optional)', true],
        ['last', 'text', 'Last Name'],
        ['phone', 'tel', 'Phone Number (10 digits)'],
        ['email', 'email', 'Email'],
        ['city', 'text', 'City', true],
        ['state', 'text', 'State', true],
        ['pin', 'text', 'PIN Code (6 digits)', true],
        ['aadhar', 'text', 'Aadhar ID (12 digits)', true]
      ]
    },

    staff: {
      title: 'New Staff Registration',
      endpoint: '/api/register/staff',
      fields: [
        ['roleName', 'text', 'Role'],
        ['first', 'text', 'First Name'],
        ['middle', 'text', 'Middle Name (optional)', true],
        ['last', 'text', 'Last Name'],
        ['email', 'email', 'Email'],
        ['phone', 'tel', 'Phone Number (10 digits)'],
        ['salary', 'number', 'Salary (optional)', true],
        ['aadhar', 'text', 'Aadhar ID (12 digits, optional)', true],
        ['doj', 'date', 'Date of Joining'],
        ['pin', 'text', 'PIN Code (6 digits, optional)', true],
        ['city', 'text', 'City (optional)', true],
        ['state', 'text', 'State (optional)', true]
      ]
    },

    vet: {
      title: 'New Veterinarian Registration',
      endpoint: '/api/register/vet',
      fields: [
        ['first', 'text', 'First Name'],
        ['middle', 'text', 'Middle Name (optional)', true],
        ['last', 'text', 'Last Name'],
        ['specialization', 'text', 'Specialization'],
        ['license', 'text', 'License Number'],
        ['phone', 'tel', 'Phone Number (10 digits)'],
        ['email', 'email', 'Email'],
        ['doj', 'date', 'Date of Joining']
      ]
    }
  };

  const c = configs[r];
  role = r;

  app.innerHTML = `
    <div class="panel">

      <h2>${c.title}</h2>

      <p class="small">
        A new unique ID will be generated automatically after successful registration.
      </p>

      <form id="registerForm">

        ${c.fields.map(x => {

          let extra = '';

          if (x[0] === 'phone') {
            extra = 'pattern="[0-9]{10}" maxlength="10" inputmode="numeric"';
          }

          else if (x[0] === 'aadhar') {
            extra = 'pattern="[0-9]{12}" maxlength="12" inputmode="numeric"';
          }

          else if (x[0] === 'pin') {
            extra = 'pattern="[0-9]{6}" maxlength="6" inputmode="numeric"';
          }

          return `
            <input
              name="${x[0]}"
              type="${x[1]}"
              placeholder="${x[2]}"
              ${extra}
              ${x[3] ? '' : 'required'}
            >
          `;

        }).join('')}

        <button class="primary" type="submit">
          Register
        </button>

        <button type="button" onclick="home()">
          Back
        </button>

      </form>

      <p id="registerMsg"></p>

    </div>
  `;


  /* Allow only numbers in phone, Aadhar and PIN */

  document.querySelectorAll(
    '[name="phone"], [name="aadhar"], [name="pin"]'
  ).forEach(input => {

    input.addEventListener('input', () => {

      input.value = input.value
        .replace(/[^0-9]/g, '')
        .slice(0, input.maxLength);

    });

  });


  document.querySelector('#registerForm').onsubmit = async e => {

    e.preventDefault();

    const msg = document.querySelector('#registerMsg');

    try {

      const data =
        Object.fromEntries(new FormData(e.target));

      const result = await api(c.endpoint, {
        method: 'POST',

        headers: {
          'Content-Type': 'application/json'
        },

        body: JSON.stringify(data)
      });

      msg.className = 'success';

      msg.innerHTML =
        `Registration successful! Your new Login ID is
        <strong>${result.id}</strong>.
        Please use this ID to log in.`;

      e.target.reset();

    } catch (err) {

      msg.className = 'error';
      msg.textContent = err.message;

    }

  };

};


/* =========================
   LOGIN
========================= */

window.login = r => {

  role = r;

  const label =
    r === 'vet'
      ? 'Veterinarian'
      : r[0].toUpperCase() + r.slice(1);

  const hint =
    r === 'customer'
      ? 'Owner ID (for example 301)'
      : r === 'staff'
        ? 'Staff ID (for example 401)'
        : 'Veterinarian ID (for example 201)';

  app.innerHTML = `
    <div class="panel">

      <h2>${label} Login</h2>

      <p class="small">
        Enter a valid ${hint}.
        Only IDs that exist in the database can enter the portal.
      </p>

      <form id="loginForm">
  <input
    name="id"
    type="number"
    placeholder="ID"
    required
  >

  <button class="primary" type="submit">
    Enter Portal
  </button>

  <button type="button" onclick="home()">
    Back
  </button>
</form>

      <p id="loginMsg"></p>

    </div>
  `;

  document.querySelector('#loginForm').onsubmit = async e => {

    e.preventDefault();

    const id = +new FormData(e.target).get('id');

    const msg = document.querySelector('#loginMsg');

    msg.textContent = 'Checking ID...';

    try {

      const result = await api('/api/login', {
        method: 'POST',

        headers: {
          'Content-Type': 'application/json'
        },

        body: JSON.stringify({
          role: r,
          id
        })
      });

      if (result.valid) {
        userId = id;
        portal();
      }

    } catch (err) {

      msg.textContent =
        'Invalid ID. Please enter a valid login ID.';

    }

  };

};


function portal() {

  if (role === 'customer') {
    customer();
  }

  else if (role === 'staff') {
    staff();
  }

  else {
    vet();
  }

}


/* =========================
   CUSTOMER PORTAL
========================= */

async function customer() {

  setNav([
    ['Dashboard', customer],
    ['Browse Animals', browse],
    ['My Animals', myAnimals],
    ['Adopt', adopt],
    ['Payments', () => list('payments', 'Payments')]
  ]);

  app.innerHTML = `
    <div class="hero">

      <h2>Customer Portal</h2>

      <p>
        Browse available animals, make an adoption and view your
        adopted animal's care information.
      </p>

      <div class="grid">

        <div class="card">
          <h3>🐾 Browse</h3>
          <p>Find available animals.</p>
        </div>

        <div class="card">
          <h3>❤️ Adopt</h3>
          <p>Record an adoption using your Owner ID: ${userId}</p>
        </div>

        <div class="card">
          <h3>🩺 Care History</h3>
          <p>
            View vaccination, medical, grooming, feeding
            and housing information.
          </p>
        </div>

      </div>

    </div>
  `;

}


async function browse() {

  const rows = await api('/api/available-animals');

  app.innerHTML = `
    <div class="toolbar">

      <h2>Available Animals</h2>

      <button class="primary" onclick="adopt()">
        Adopt an Animal
      </button>

    </div>

    <div class="grid">

      ${rows.map(a => `
        <div class="animal-card">

          <h3>${a.NAME}</h3>

          <p>
            ${a.SPECIES} • ${a.BREED || ''}
          </p>

          <p>
            Status: ${a.STATUS}
          </p>

          <p class="small">
            Animal ID: ${a.ANIMAL_ID}
          </p>

          <button onclick="care(${a.ANIMAL_ID})">
            View Care Information
          </button>

        </div>
      `).join('') || '<p>No available animals.</p>'}

    </div>
  `;

}


async function myAnimals() {

  const rows =
    await api(`/api/customer/${userId}/animals`);

  app.innerHTML = `
    <h2>My Adopted Animals</h2>

    ${rows.map(a => `
      <div class="panel">

        <h3>
          ${a.NAME}
          <span class="small">
            (Animal ID ${a.ANIMAL_ID})
          </span>
        </h3>

        <p>
          ${a.SPECIES} • ${a.BREED || ''}
          • Adopted: ${val(a.ADOPTION_DATE)}
        </p>

        <button
          class="primary"
          onclick="care(${a.ANIMAL_ID})"
        >
          View Complete Care History
        </button>

      </div>
    `).join('') ||
    '<div class="panel">No adopted animals found.</div>'}
  `;

}


window.care = async id => {

  const d =
    await api(`/api/customer/${userId}/care/${id}`);

  app.innerHTML = `
    <h2>Animal Care Information</h2>

    <div class="panel">
      <h3>💉 Vaccinations</h3>
      ${table(d.vaccinations)}
    </div>

    <div class="panel">
      <h3>🩺 Medical Records</h3>
      ${table(d.medical)}
    </div>

    <div class="panel">
      <h3>✂️ Grooming History</h3>
      ${table(d.grooming)}
    </div>

    <div class="panel">
      <h3>🍽️ Feeding Schedule</h3>
      ${table(d.feeding)}
    </div>

    <div class="panel">
      <h3>🏠 Shelter</h3>
      ${table(d.shelters)}
    </div>

    <div class="panel">
      <h3>🏡 Foster Home</h3>
      ${table(d.fosterHomes)}
    </div>
  `;

};


/* =========================
   GENERAL FORM
========================= */

function form(title, fields, endpoint, after) {

  app.innerHTML = `
    <div class="panel">

      <h2>${title}</h2>

      <form id="f">

        ${fields.map(x => `
          <input
            name="${x[0]}"
            type="${x[1] || 'text'}"
            placeholder="${x[2]}"
            ${x[3] ? '' : 'required'}
          >
        `).join('')}

        <button class="primary">
          Save
        </button>

      </form>

      <p id="msg"></p>

    </div>
  `;

  document.querySelector('#f').onsubmit = async e => {

    e.preventDefault();

    try {

      const d =
        Object.fromEntries(new FormData(e.target));

      await api(endpoint, {
        method: 'POST',

        headers: {
          'Content-Type': 'application/json'
        },

        body: JSON.stringify(d)
      });

      document.querySelector('#msg').className = 'success';

      document.querySelector('#msg').textContent =
        'Saved successfully.';

      setTimeout(after || portal, 600);

    } catch (err) {

      document.querySelector('#msg').className = 'error';

      document.querySelector('#msg').textContent =
        err.message;

    }

  };

}


/* =========================
   ADOPTION
========================= */

function adopt() {

  form(
    'Adopt an Animal',

    [
      ['id', 'number', 'Adoption ID'],
      ['date', 'date', 'Adoption Date'],
      ['fee', 'number', 'Adoption Fee'],
      ['reason', 'text', 'Reason'],
      ['animal', 'number', 'Animal ID'],
      ['owner', 'number', 'Owner ID (use your ID)']
    ],

    '/api/adoptions',
    myAnimals
  );

}


/* =========================
   STAFF PORTAL
========================= */

async function staff() {

  setNav([
    ['Dashboard', staff],
    ['Animals', () => list('animals', 'Animal Management')],
    ['Customers', () => list('customers', 'Customer Directory')],
    ['Veterinarians', () => list('veterinarians', 'Veterinarian Directory')],
    ['Add Animal', addAnimal],
    ['Food', () => list('food', 'Food Management')],
    ['Feeding', () => list('feeding', 'Feeding Schedules')],
    ['Grooming', () => list('grooming', 'Grooming Records')],
    ['Appointments', () => list('appointments', 'Appointments')],
    ['Add Feeding', addFeeding],
    ['Add Grooming', addGrooming],
    ['Add Appointment', addAppointment]
  ]);

  app.innerHTML = `
    <div class="hero">

      <h2>Staff Portal</h2>

      <p>
        Manage animal care, food, feeding schedules,
        grooming and appointments.
      </p>

      <p class="small">
        Logged in Staff ID: ${userId}
      </p>

    </div>
  `;

}


function addAnimal() {

  app.innerHTML = `
    <div class="panel">

      <h2>🐾 Add New Animal</h2>

      <form id="animalForm">

        <input
          name="id"
          type="number"
          placeholder="Animal ID"
          required
        >

        <input
          name="name"
          placeholder="Animal Name"
          required
        >

        <input
          name="species"
          placeholder="Species (Dog, Cat, etc.)"
          required
        >

        <input
          name="breed"
          placeholder="Breed"
        >

        <select name="gender" required>
          <option value="">Select Gender</option>
          <option value="Male">Male</option>
          <option value="Female">Female</option>
        </select>

        <label>Date of Birth</label>

        <input
          name="dob"
          type="date"
          required
        >

        <input
          name="color"
          placeholder="Color"
        >

        <label>Arrival Date</label>

        <input
          name="arrivalDate"
          type="date"
          required
        >

        <select name="status" required>
          <option value="">Select Status</option>
          <option value="Available">Available</option>
          <option value="Adopted">Adopted</option>
          <option value="Under Treatment">
            Under Treatment
          </option>
        </select>

        <button
          class="primary"
          type="submit"
        >
          Add Animal
        </button>

      </form>

      <div id="animalMsg"></div>

    </div>
  `;

  document.getElementById('animalForm').onsubmit =
    async e => {

      e.preventDefault();

      const data =
        Object.fromEntries(new FormData(e.target));

      const msg =
        document.getElementById('animalMsg');

      try {

        await api('/api/animals', {
          method: 'POST',

          headers: {
            'Content-Type': 'application/json'
          },

          body: JSON.stringify(data)
        });

        msg.className = 'message success';

        msg.textContent =
          'Animal added successfully!';

        e.target.reset();

      } catch (err) {

        msg.className = 'message error';

        msg.textContent =
          err.message;

      }

    };

}


function addFeeding() {

  form(
    'Add Feeding Schedule',

    [
      ['id', 'number', 'Schedule ID'],
      ['time', 'text', 'Feeding Time'],
      ['quantity', 'number', 'Quantity'],
      ['frequency', 'text', 'Frequency'],
      ['instructions', 'text', 'Instructions'],
      ['animal', 'number', 'Animal ID'],
      ['food', 'text', 'Food Name']
    ],

    '/api/feeding',
    staff
  );

}


function addGrooming() {

  form(
    'Record Grooming',

    [
      ['id', 'number', 'Grooming ID'],
      ['date', 'date', 'Grooming Date'],
      ['remarks', 'text', 'Remarks'],
      ['type', 'text', 'Grooming Type'],
      ['animal', 'number', 'Animal ID'],
      ['staff', 'number', 'Staff ID']
    ],

    '/api/grooming',
    staff
  );

}


function addAppointment() {

  form(
    'Create Appointment',

    [
      ['id', 'number', 'Appointment ID'],
      ['date', 'date', 'Appointment Date'],
      ['time', 'text', 'Appointment Time'],
      ['reason', 'text', 'Reason'],
      ['status', 'text', 'Status'],
      ['remarks', 'text', 'Remarks'],
      ['vetName', 'text', 'Veterinarian Name'],
      ['animal', 'number', 'Animal ID'],
      ['vet', 'number', 'Veterinarian ID']
    ],

    '/api/appointments',
    staff
  );

}


/* =========================
   VETERINARIAN PORTAL
========================= */

async function vet() {

  setNav([
    ['Dashboard', vet],
    ['Appointments', () => list('appointments', 'Appointments')],
    ['Medical Records', () => list('medical', 'Medical Records')],
    ['Treatments', () => list('treatments', 'Treatments')],
    ['Vaccinations', () => list('vaccinations', 'Vaccinations')],
    ['Emergency Cases', () => list('emergencies', 'Emergency Cases')],
    ['Add Medical', addMedical],
    ['Add Treatment', addTreatment],
    ['Add Vaccination', addVaccination],
    ['Handle Emergency', addEmergency]
  ]);

  app.innerHTML = `
    <div class="hero">

      <h2>Veterinarian Portal</h2>

      <p>
        View appointments and manage medical records,
        treatment, vaccination and emergency cases.
      </p>

      <p class="small">
        Veterinarian ID: ${userId}
      </p>

    </div>
  `;

}


function addMedical() {

  form(
    'Add Medical Record',

    [
      ['id', 'number', 'Record ID'],
      ['diagnosis', 'text', 'Diagnosis'],
      ['symptoms', 'text', 'Symptoms'],
      ['date', 'date', 'Medical Date'],
      ['notes', 'text', 'Notes'],
      ['status', 'text', 'Health Status'],
      ['vet', 'number', 'Veterinarian ID'],
      ['animal', 'number', 'Animal ID'],
      ['vetName', 'text', 'Veterinarian Name']
    ],

    '/api/medical',
    vet
  );

}


function addTreatment() {

  form(
    'Record Treatment',

    [
      ['id', 'number', 'Treatment ID'],
      ['date', 'date', 'Treatment Date'],
      ['description', 'text', 'Description'],
      ['result', 'text', 'Result'],
      ['appointment', 'number', 'Appointment ID'],
      ['animal', 'number', 'Animal ID'],
      ['vet', 'number', 'Veterinarian ID']
    ],

    '/api/treatments',
    vet
  );

}


function addVaccination() {

  form(
    'Record Vaccination',

    [
      ['id', 'number', 'Vaccination ID'],
      ['name', 'text', 'Vaccine Name'],
      ['due', 'date', 'Next Due Date'],
      ['animal', 'number', 'Animal ID'],
      ['dose', 'text', 'Dose'],
      ['remarks', 'text', 'Remarks']
    ],

    '/api/vaccinations',
    vet
  );

}


function addEmergency() {

  form(
    'Handle Emergency Case',

    [
      ['id', 'number', 'Emergency ID'],
      ['date', 'date', 'Emergency Date'],
      ['type', 'text', 'Emergency Type'],
      ['description', 'text', 'Description'],
      ['action', 'text', 'Action Taken'],
      ['vet', 'number', 'Veterinarian ID'],
      ['animal', 'number', 'Animal ID'],
      ['outcome', 'text', 'Outcome'],
      ['severity', 'text', 'Severity']
    ],

    '/api/emergencies',
    vet
  );

}


/* =========================
   LIST RECORDS
========================= */

async function list(name, title) {

  const r =
    await api('/api/list/' + name);

  app.innerHTML = `
    <h2>${title}</h2>

    <div class="panel">
      ${table(r)}
    </div>
  `;

}


/* =========================
   START APPLICATION
========================= */

window.adopt = adopt;
window.home = home;

home();