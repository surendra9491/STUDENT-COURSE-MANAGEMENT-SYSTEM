<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Student Course Management App</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-slate-900 text-slate-100 min-h-screen flex flex-col items-center p-6">

  <h1 class="text-2xl font-bold text-cyan-400 mb-6">Student Course Management</h1>

  <!-- Input Form -->
  <div class="bg-slate-800 shadow-lg rounded-xl p-6 w-full max-w-lg">
    <h2 class="text-lg font-semibold mb-4">Enter Student Info</h2>
    
    <div class="space-y-3">
      <input id="firstName" type="text" placeholder="First Name" class="w-full p-2 rounded bg-slate-700 border border-slate-600 focus:outline-none focus:ring-2 focus:ring-cyan-400">
      <input id="lastName" type="text" placeholder="Last Name" class="w-full p-2 rounded bg-slate-700 border border-slate-600 focus:outline-none focus:ring-2 focus:ring-cyan-400">
      <input id="email" type="email" placeholder="Email" class="w-full p-2 rounded bg-slate-700 border border-slate-600 focus:outline-none focus:ring-2 focus:ring-cyan-400">
      <input id="dob" type="date" class="w-full p-2 rounded bg-slate-700 border border-slate-600 focus:outline-none focus:ring-2 focus:ring-cyan-400">
      <select id="gender" class="w-full p-2 rounded bg-slate-700 border border-slate-600 focus:outline-none focus:ring-2 focus:ring-cyan-400">
        <option value="">Select Gender</option>
        <option>Male</option>
        <option>Female</option>
        <option>Other</option>
      </select>
      <input id="course" type="text" placeholder="Course Name" class="w-full p-2 rounded bg-slate-700 border border-slate-600 focus:outline-none focus:ring-2 focus:ring-cyan-400">
    </div>

    <button onclick="addStudent()" class="mt-4 w-full bg-cyan-500 hover:bg-cyan-600 text-black font-semibold py-2 px-4 rounded-lg transition">
      Add Student
    </button>
  </div>

  <!-- Show Data Button -->
  <button onclick="showData()" class="mt-6 bg-emerald-500 hover:bg-emerald-600 text-black font-semibold py-2 px-6 rounded-lg transition">
    Show All Data
  </button>

  <!-- Table -->
  <div id="dataTable" class="mt-6 w-full max-w-4xl hidden">
    <h2 class="text-xl font-semibold mb-3">All Student Data</h2>
    <div class="overflow-x-auto">
      <table class="w-full text-sm text-left border border-slate-700">
        <thead class="bg-slate-700 text-cyan-300">
          <tr>
            <th class="px-4 py-2">First Name</th>
            <th class="px-4 py-2">Last Name</th>
            <th class="px-4 py-2">Email</th>
            <th class="px-4 py-2">DOB</th>
            <th class="px-4 py-2">Gender</th>
            <th class="px-4 py-2">Course</th>
          </tr>
        </thead>
        <tbody id="tableBody" class="divide-y divide-slate-700"></tbody>
      </table>
    </div>
  </div>

  <script>
    const students = [];

    function addStudent() {
      const firstName = document.getElementById('firstName').value;
      const lastName = document.getElementById('lastName').value;
      const email = document.getElementById('email').value;
      const dob = document.getElementById('dob').value;
      const gender = document.getElementById('gender').value;
      const course = document.getElementById('course').value;

      if (!firstName || !lastName || !email || !dob || !gender || !course) {
        alert("⚠️ Please fill in all fields!");
        return;
      }

      students.push({ firstName, lastName, email, dob, gender, course });

      // Reset form
      document.getElementById('firstName').value = "";
      document.getElementById('lastName').value = "";
      document.getElementById('email').value = "";
      document.getElementById('dob').value = "";
      document.getElementById('gender').value = "";
      document.getElementById('course').value = "";

      alert("✅ Student added successfully!");
    }

    function showData() {
      const tableBody = document.getElementById('tableBody');
      const dataTable = document.getElementById('dataTable');
      tableBody.innerHTML = "";

      students.forEach(s => {
        const row = `<tr class="hover:bg-slate-800">
          <td class="px-4 py-2">${s.firstName}</td>
          <td class="px-4 py-2">${s.lastName}</td>
          <td class="px-4 py-2">${s.email}</td>
          <td class="px-4 py-2">${s.dob}</td>
          <td class="px-4 py-2">${s.gender}</td>
          <td class="px-4 py-2">${s.course}</td>
        </tr>`;
        tableBody.innerHTML += row;
      });

      dataTable.classList.remove("hidden");
    }
  </script>
</body>
</html>
